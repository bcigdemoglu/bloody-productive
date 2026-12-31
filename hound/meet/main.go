// meet HOUND MINUTES: works with the real Go while Hound clears the very same cache, again and again, with every version of Go on this machine.
//
// Before each round, the clock goes back by three days, the cache gets put there anew, and the clock goes back to where it was. So whatever Go needs, it
// needs for the first time in days, right while Hound deletes. Only for machines that get thrown away: this turns the clock, and it needs root for that. Go and
// Hound run as the ordinary user who has typed sudo.
package main

import (
	"bytes"
	"crypto/sha256"
	"fmt"
	"io"
	"math/rand"
	"os"
	"os/exec"
	"path/filepath"
	"runtime"
	"sort"
	"strconv"
	"strings"
	"sync"
	"syscall"
	"time"
)

const goMod = "module app\n\ngo 1.21\n"
const mainGo = `package main

import (
	"encoding/json"
	"fmt"
)

func word() string {
	text, _ := json.Marshal("fine")
	return string(text)
}

func main() { fmt.Println(word()) }
`
const testGo = `package main

import "testing"

func TestWord(t *testing.T) {
	if word() != "\"fine\"" {
		t.Fatal(word())
	}
}
`

// badGo has a mistake that `go vet` finds. Whatever changes in it, vet says the same, so Go has that answer already, with an old date.
const badGo = "package bad\n\nimport \"fmt\"\n\nfunc Bad() { fmt.Printf(\"%d\\n\", \"x\") }\n"

var began = time.Now()

// right is the time that it really is, whatever the clock says.
func right() time.Time { return began.Round(0).Add(time.Since(began)) }

// turn sets the clock to so long ago.
func turn(ago time.Duration) {
	if os.Getenv("NO_CLOCK") != "" {
		return
	}
	t := syscall.NsecToTimeval(right().Add(-ago).UnixNano())
	must(syscall.Settimeofday(&t))
}

func must(err error) {
	if err != nil {
		turn(0)
		fmt.Println("meet:", err)
		os.Exit(2)
	}
}

// one is one version of Go, with a project, and a cache that has all it needs.
type one struct{ goes, version, home, app, was, cache string }

// tally is what came of one kind of round.
type tally struct {
	rounds, saved, red, twice, named, gone, old, quiet int
	// How many old files were needed in time, for each round and version.
	needed map[string][]int
}

// middle counts the rounds in which Hound was in the middle of it: some of what this kind needs was still there, and some was gone.
func (t tally) middle() int {
	n := 0
	for _, all := range t.needed {
		most := 0
		for _, one := range all {
			most = max(most, one)
		}
		for _, one := range all {
			if one > 0 && one < most*9/10 {
				n++
			}
		}
	}
	return n
}

// first waits until the first result is gone, or Hound has ended.
func first(before map[string]uint64, over <-chan bool) {
	names := []string{}
	for name := range before {
		if strings.HasSuffix(name, "-d") {
			names = append(names, name)
		}
	}
	sort.Strings(names)
	for {
		for _, name := range names[:8] {
			if _, err := os.Lstat(name); err != nil {
				return
			}
		}
		select {
		case <-over:
			return
		default:
		}
	}
}

func who() *syscall.SysProcAttr {
	uid, _ := strconv.Atoi(os.Getenv("SUDO_UID"))
	gid, _ := strconv.Atoi(os.Getenv("SUDO_GID"))
	if uid == 0 {
		return nil
	}
	return &syscall.SysProcAttr{Credential: &syscall.Credential{Uid: uint32(uid), Gid: uint32(gid)}}
}

func command(o one, dir string, name string, words ...string) *exec.Cmd {
	c := exec.Command(name, words...)
	c.Dir, c.SysProcAttr = dir, who()
	c.Env = []string{"HOME=" + o.home, "PATH=/usr/bin:/bin:/usr/sbin:/sbin", "GOPROXY=off", "GOTOOLCHAIN=local", "GOFLAGS=-mod=mod", "GOTELEMETRY=off"}
	return c
}

func (o one) run(words ...string) (string, error) {
	c := command(o, o.app, o.goes, words...)
	var out, said bytes.Buffer
	c.Stdout, c.Stderr = &out, &said
	if err := c.Run(); err != nil {
		return "", fmt.Errorf("go %s: %v\n%s%s", strings.Join(words, " "), err, said.String(), out.String())
	}
	return out.String(), nil
}

// kinds are the things to do with a project.
var kinds = []string{"build", "vet", "run", "test", "list", "mark", "again"}

// do does one of them, and also answers which files it has named for others.
func (o one) do(kind string) ([]string, error) {
	switch kind {
	case "build":
		if _, err := o.run("build", "-o", "app", "."); err != nil {
			return nil, err
		}
		out, err := command(o, o.app, "./app").Output()
		if err == nil && string(out) != "\"fine\"\n" {
			err = fmt.Errorf("the program says %q", out)
		}
		return nil, err
	case "vet":
		if _, err := o.run("vet", "."); err != nil {
			return nil, err
		}
		return nil, o.finds()
	case "run":
		out, err := o.run("run", ".")
		if err == nil && out != "\"fine\"\n" {
			err = fmt.Errorf("go run says %q", out)
		}
		return nil, err
	case "test":
		_, err := o.run("test", ".")
		return nil, err
	case "list":
		out, err := o.run("list", "-export", "-deps", "-f", "{{if .Export}}{{.Export}}{{end}}", ".")
		files := strings.Fields(out)
		if err == nil && len(files) < 20 {
			err = fmt.Errorf("go list names only %d files", len(files))
		}
		return files, err
	}
	return nil, fmt.Errorf("what's %s?", kind)
}

func files(cache string) map[string]uint64 {
	all := map[string]uint64{}
	for _, end := range []string{"a", "d"} {
		names, _ := filepath.Glob(cache + "/[0-9a-f][0-9a-f]/*-" + end)
		for _, name := range names {
			if info, err := os.Lstat(name); err == nil {
				all[name] = info.Sys().(*syscall.Stat_t).Ino
			}
		}
	}
	return all
}

// mark does with every file in the cache what Go does with one that it needs (cache.go: markUsed, GetFile). Answers those that it has found.
func mark(names []string, begin <-chan bool) []string {
	<-begin
	return shared(names, func(name string) bool {
		info, err := os.Stat(name)
		if err == nil {
			if now := time.Now(); now.Sub(info.ModTime()) >= time.Hour {
				os.Chtimes(name, now, now)
			}
		}
		_, err = os.Stat(name)
		return err == nil && strings.HasSuffix(name, "-d")
	})
}

// again makes a result again as soon as its note is gone, and stores it as Go does (cache.go: copyFile, OutputFile). Answers those that it has taken as they were.
func again(cache string, notes map[string]string, begin <-chan bool, end <-chan bool) []string {
	names := []string{}
	for note := range notes {
		names = append(names, note)
	}
	<-begin
	var all []string
	done := map[string]bool{}
	for last := false; ; {
		waiting := []string{}
		for _, name := range names {
			if !done[name] {
				if _, err := os.Stat(name); err != nil {
					done[name] = true
					waiting = append(waiting, notes[name])
				}
			}
		}
		all = append(all, shared(waiting, func(result string) bool {
			info, err := os.Stat(result)
			if err != nil || info.IsDir() {
				return false
			}
			f, err := os.Open(result)
			if err != nil {
				return false
			}
			io.Copy(sha256.New(), f)
			f.Close()
			if info, err := os.Stat(result); err == nil {
				if now := time.Now(); now.Sub(info.ModTime()) >= time.Hour {
					os.Chtimes(result, now, now)
				}
			}
			return true
		})...)
		if last {
			return all
		}
		select {
		case <-end:
			last = true
		default:
		}
	}
}

// shared does something with all of them, four at once. Answers those for which it said yes.
func shared(names []string, do func(string) bool) []string {
	var lock sync.Mutex
	var all sync.WaitGroup
	next, yes := make(chan string, len(names)), []string{}
	for _, name := range names {
		next <- name
	}
	close(next)
	for i := 0; i < 4; i++ {
		all.Add(1)
		go func() {
			defer all.Done()
			for name := range next {
				if do(name) {
					lock.Lock()
					yes = append(yes, name)
					lock.Unlock()
				}
			}
		}()
	}
	all.Wait()
	return yes
}

func missing(names []string) int {
	n := 0
	for _, name := range names {
		f, err := os.Open(name)
		if err != nil {
			n++
			continue
		}
		f.Close()
	}
	return n
}

func (o one) restore() {
	must(os.RemoveAll(o.cache))
	turn(72 * time.Hour)
	// On a Mac, no clones (-c): deleting those frees nothing, so Hound rightly leaves them alone.
	out, err := command(o, o.home, "cp", "-R", o.was, o.cache).CombinedOutput()
	turn(0)
	if err != nil {
		must(fmt.Errorf("cp: %v %s", err, out))
	}
}

// finds says whether `go vet` finds the mistake.
func (o one) finds() error {
	if _, err := o.run("vet", "./bad"); err == nil || !strings.Contains(err.Error(), "Printf") {
		return fmt.Errorf("go vet doesn't find the mistake: %v", err)
	}
	return nil
}

func main() {
	hound, _ := filepath.Abs(os.Args[1])
	minutes, err := strconv.ParseFloat(os.Args[2], 64)
	must(err)
	if runtime.GOOS == "darwin" {
		exec.Command("systemsetup", "-setusingnetworktime", "off").Run()
	} else {
		exec.Command("timedatectl", "set-ntp", "false").Run()
	}
	home, _ := os.Getwd()
	top, err := os.MkdirTemp(home, "meet")
	must(err)
	uid, _ := strconv.Atoi(os.Getenv("SUDO_UID"))
	gid, _ := strconv.Atoi(os.Getenv("SUDO_GID"))
	var gos []string
	for _, place := range []string{"/opt/hostedtoolcache/go/*/*/bin/go", "/Users/runner/hostedtoolcache/go/*/*/bin/go", "/usr/local/go/bin/go"} {
		found, _ := filepath.Glob(place)
		gos = append(gos, found...)
	}
	var all []one
	for i, goes := range gos {
		h := fmt.Sprintf("%s/%d", top, i)
		o := one{goes: goes, home: h, app: h + "/app", was: h + "/was", cache: h + "/.cache/go-build"}
		if runtime.GOOS == "darwin" {
			o.cache = h + "/Library/Caches/go-build"
		}
		must(os.MkdirAll(o.app, 0o755))
		must(os.MkdirAll(filepath.Dir(o.cache), 0o755))
		must(os.MkdirAll(o.app+"/bad", 0o755))
		for name, text := range map[string]string{"go.mod": goMod, "main.go": mainGo, "main_test.go": testGo, "bad/bad.go": badGo} {
			must(os.WriteFile(o.app+"/"+name, []byte(text), 0o644))
		}
		must(filepath.Walk(top, func(path string, _ os.FileInfo, err error) error {
			if err == nil {
				err = os.Chown(path, uid, gid)
			}
			return err
		}))
		o.version, err = o.run("env", "GOVERSION")
		must(err)
		o.version = strings.TrimSpace(o.version)
		for _, kind := range kinds[:5] {
			_, err := o.do(kind)
			must(err)
		}
		must(os.Rename(o.cache, o.was))
		// Files of somebody's own tests. They exist nowhere else.
		must(os.MkdirAll(o.was+"/fuzz/app/FuzzWord", 0o755))
		must(os.WriteFile(o.was+"/fuzz/app/FuzzWord/1", []byte("mine"), 0o644))
		fmt.Printf("%s: %d files in the cache\n", o.version, len(files(o.was)))
		all = append(all, o)
	}
	if len(all) == 0 {
		must(fmt.Errorf("there's no Go here"))
	}
	clean := func(o one) (string, error) {
		out, err := command(o, "/", hound, "clean", o.cache).CombinedOutput()
		return string(out), err
	}
	// How long Hound takes, so that both meet.
	var took time.Duration
	for i := 0; i < 3; i++ {
		all[0].restore()
		start := time.Now()
		page, err := clean(all[0])
		took = time.Since(start)
		if i == 2 {
			fmt.Printf("hound took %v, and left %d files\n%s\n", took, len(files(all[0].cache)), page)
		}
		must(err)
	}
	tallies, bad, told := map[string]*tally{}, 0, 0
	for _, kind := range kinds {
		tallies[kind] = &tally{needed: map[string][]int{}}
	}
	say := func(format string, a ...any) {
		if told++; told <= 30 {
			fmt.Printf(format, a...)
		}
	}
	end := time.Now().Add(time.Duration(minutes * float64(time.Minute)))
	for n := 0; time.Now().Before(end); n++ {
		o, kind := all[n%len(all)], kinds[rand.Intn(len(kinds))]
		t := tallies[kind]
		o.restore()
		before := files(o.cache)
		for _, name := range []string{"/main.go", "/bad/bad.go"} {
			f, err := os.OpenFile(o.app+name, os.O_APPEND|os.O_WRONLY, 0)
			must(err)
			fmt.Fprintf(f, "// %d\n", n)
			f.Close()
		}
		var err error
		notes := map[string]string{}
		if kind == "again" {
			for name := range before {
				if text, err := os.ReadFile(name); err == nil && strings.HasSuffix(name, "-a") {
					if parts := strings.Fields(string(text)); len(parts) == 5 {
						notes[name] = filepath.Join(o.cache, parts[2][:2], parts[2]+"-d")
					}
				}
			}
		}
		// Now and then, Go is there first.
		late := time.Duration(rand.Int63n(int64(took) * 5 / 4))
		if rand.Intn(5) == 0 {
			late = -time.Duration(rand.Int63n(int64(60 * time.Millisecond)))
		}
		var both sync.WaitGroup
		both.Add(1)
		begin, over := make(chan bool), make(chan bool)
		start := time.Now()
		go func() {
			defer both.Done()
			time.Sleep(-late)
			page, err := clean(o)
			close(over)
			if err != nil {
				bad++
				say("round %d, %s, %s: hound ended with %v\n%s\n", n, o.version, kind, err, page)
			}
		}()
		var named []string
		switch kind {
		case "mark", "again":
			go func() {
				if kind == "mark" {
					first(before, over)
					time.Sleep(time.Duration(rand.Int63n(int64(took) * 3 / 4)))
				}
				close(begin)
			}()
			if kind == "mark" {
				names := []string{}
				for name := range before {
					names = append(names, name)
				}
				rand.Shuffle(len(names), func(i, j int) { names[i], names[j] = names[j], names[i] })
				named = mark(names, begin)
			} else {
				named = again(o.cache, notes, begin, over)
			}
		default:
			time.Sleep(late - time.Since(start))
			named, err = o.do(kind)
			if err != nil {
				t.red++
				say("round %d, %s, %s, %v after hound: %v\n", n, o.version, kind, late, err)
				if _, err := o.do(kind); err != nil {
					t.twice++
					say("and once more: %v\n", err)
				}
			}
		}
		// What Go names has to be there right away, and also later.
		gone := missing(named)
		both.Wait()
		if later := missing(named); later > gone {
			gone = later
		}
		// What vet has just found, it has to find again.
		if kind == "vet" {
			if err := o.finds(); err != nil {
				t.quiet++
				say("round %d, %s, %v after hound: afterwards, %v\n", n, o.version, late, err)
			}
		}
		if gone > 0 {
			t.gone++
			say("round %d, %s, %s, %v after hound: %d of %d files are gone\n", n, o.version, kind, late, gone, len(named))
		}
		t.rounds++
		t.named += len(named)
		saved, old := 0, 0
		// What a new note names stays, although its own date is old.
		keeps := map[string]bool{}
		for name := range files(o.cache) {
			if info, err := os.Lstat(name); err == nil && strings.HasSuffix(name, "-a") && right().Sub(info.ModTime()) < 24*time.Hour {
				text, _ := os.ReadFile(name)
				if parts := strings.Fields(string(text)); len(parts) == 5 {
					keeps[filepath.Join(o.cache, parts[2][:2], parts[2]+"-d")] = true
				}
			}
		}
		for name, ino := range before {
			if info, err := os.Lstat(name); err == nil {
				s := info.Sys().(*syscall.Stat_t)
				if s.Ino == ino {
					saved++
				}
				if right().Sub(info.ModTime()) > 24*time.Hour && os.Getenv("NO_CLOCK") == "" && !keeps[name] {
					old++
				}
			}
		}
		t.needed[o.version] = append(t.needed[o.version], saved)
		t.saved += saved
		if old > 0 {
			t.old++
			say("round %d, %s, %s: %d old files are still there\n", n, o.version, kind, old)
		}
		if text, err := os.ReadFile(o.cache + "/fuzz/app/FuzzWord/1"); err != nil || string(text) != "mine" {
			bad++
			say("round %d, %s, %s: somebody's own test is gone\n", n, o.version, kind)
		}
	}
	fmt.Printf("\n%-6s %7s %18s %11s %7s %11s %12s %10s %10s %10s\n", "", "rounds", "in the middle", "files saved", "failed", "and again", "files named", "some gone", "old left", "vet quiet")
	names := append([]string{}, kinds...)
	sort.Strings(names)
	for _, kind := range names {
		t := tallies[kind]
		bad += t.red + t.twice + t.gone + t.old + t.quiet
		fmt.Printf("%-6s %7d %18d %11d %7d %11d %12d %10d %10d %10d\n", kind, t.rounds, t.middle(), t.saved, t.red, t.twice, t.named, t.gone, t.old, t.quiet)
	}
	if bad > 0 {
		os.Exit(1)
	}
}
