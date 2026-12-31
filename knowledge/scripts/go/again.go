// again CACHE: watches the notes in a Go cache. Whenever one is gone, it makes the same result again and stores it as Go does (cache.go: copyFile, then
// OutputFile): if the old one is still there, it's taken as it is, and only then gets a new date. Afterwards it looks for whatever it has taken.
package main

import (
	"crypto/sha256"
	"fmt"
	"io"
	"math/rand"
	"os"
	"path/filepath"
	"strings"
	"sync"
	"time"
)

func main() {
	notes, _ := filepath.Glob(os.Args[1] + "/[0-9a-f][0-9a-f]/*-a")
	rand.Shuffle(len(notes), func(i, j int) { notes[i], notes[j] = notes[j], notes[i] })
	results := make([]string, len(notes))
	for i, note := range notes {
		text, _ := os.ReadFile(note)
		if parts := strings.Fields(string(text)); len(parts) == 5 {
			results[i] = filepath.Join(os.Args[1], parts[2][:2], parts[2]+"-d")
		}
	}
	fmt.Println("ready")
	os.Stdin.Read(make([]byte, 1))
	end := time.Now().Add(400 * time.Millisecond)
	taken := make([]bool, len(notes))
	var all sync.WaitGroup
	const workers = 3
	for w := 0; w < workers; w++ {
		all.Add(1)
		go func() {
			defer all.Done()
			done := make([]bool, len(notes))
			for time.Now().Before(end) {
				for i := w; i < len(notes); i += workers {
					if done[i] || results[i] == "" {
						continue
					}
					if _, err := os.Stat(notes[i]); err == nil {
						continue
					}
					done[i] = true
					// Put
					if _, err := os.Stat(results[i]); err != nil {
						continue
					}
					f, err := os.Open(results[i])
					if err != nil {
						continue
					}
					io.Copy(sha256.New(), f)
					f.Close()
					// OutputFile
					if info, err := os.Stat(results[i]); err == nil {
						if now := time.Now(); now.Sub(info.ModTime()) >= time.Hour {
							os.Chtimes(results[i], now, now)
						}
					}
					taken[i] = true
				}
			}
		}()
	}
	all.Wait()
	time.Sleep(200 * time.Millisecond)
	n, lost := 0, 0
	for i, t := range taken {
		if t {
			n++
			if _, err := os.Stat(results[i]); err != nil {
				lost++
			}
		}
	}
	fmt.Println(len(notes), n, lost, 0)
}
