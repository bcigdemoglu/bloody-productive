// mark CACHE: does with every file in a Go cache what "go build" does with one that it needs (cache.go: markUsed, GetFile), with four workers at once,
// and afterwards opens each one that it has found. One that's gone by then would have made a build fail.
package main

import (
	"fmt"
	"math/rand"
	"os"
	"path/filepath"
	"sync"
	"time"
)

func main() {
	files, _ := filepath.Glob(os.Args[1] + "/[0-9a-f][0-9a-f]/*-[ad]")
	rand.Shuffle(len(files), func(i, j int) { files[i], files[j] = files[j], files[i] })
	fmt.Println("ready")
	os.Stdin.Read(make([]byte, 1))
	found, next := make([]bool, len(files)), make(chan int, len(files))
	for i := range files {
		next <- i
	}
	close(next)
	var all sync.WaitGroup
	for w := 0; w < 4; w++ {
		all.Add(1)
		go func() {
			defer all.Done()
			for i := range next {
				info, err := os.Stat(files[i])
				if err == nil {
					if now := time.Now(); now.Sub(info.ModTime()) >= time.Hour {
						os.Chtimes(files[i], now, now)
					}
				}
				_, err = os.Stat(files[i])
				found[i] = err == nil
			}
		}()
	}
	all.Wait()
	time.Sleep(200 * time.Millisecond)
	n, lost, notes := 0, 0, 0
	for i, f := range files {
		if found[i] {
			n++
			if _, err := os.Stat(f); err != nil {
				if f[len(f)-1] == 'd' {
					lost++
				} else {
					notes++
				}
			}
		}
	}
	fmt.Println(len(files), n, lost, notes)
}
