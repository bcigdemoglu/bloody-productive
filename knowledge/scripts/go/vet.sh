# vet.sh HOUND: does `go vet` still say after a cleaning what it has just said? Works on a disk image of its own, in mounts of its own.
set -e
H=$1; D=/WORK/lead/vet; mount -t tmpfs vet $D; cd $D
truncate -s 900M disk.img; mkfs.ext4 -q -O ^has_journal disk.img; mkdir now; mount -o loop disk.img now
mkdir -p now/home/app now/tmp; export HOME=$D/now/home TMPDIR=$D/now/tmp GOPROXY=off GOTOOLCHAIN=local GOFLAGS=-mod=mod GOTELEMETRY=off
go() { /usr/local/go/bin/go "$@"; }
cd now/home/app; printf 'module app\n\ngo 1.24\n' > go.mod
printf 'package main\n\nimport "fmt"\n\nfunc main() { fmt.Printf("%%d\\n", "x"); other() }\n' > main.go
printf 'package main\n\nfunc other() {}\n' > other.go
vet() { set +e; said=$(go vet ./... 2>&1); code=$?; set -e; echo "$1: exit $code, $(echo "$said" | grep -c Printf) lines about Printf"; }
vet "in the morning"
mkdir ../old; cd ../old; printf 'module old\n\ngo 1.24\n' > go.mod; printf 'package main\n\nimport "text/template"\n\nfunc main() { template.New("x") }\n' > main.go; go build -o old .; cd ../app
cd $D; find now -xdev -exec touch -h -d '10 hours ago' {} +
find now -xdev -printf "set_inode_field <%i> ctime $(date -u -d '10 hours ago' +%Y%m%d%H%M%S)\n" > dates; umount now; debugfs -w -f dates disk.img &> /dev/null; mount -o loop disk.img now
cd now/home/app; printf 'package main\n\nimport "os"\n\nfunc other() { _ = os.Args }\n' > other.go
vet "ten hours later"
cd /; env -i HOME=$HOME PATH=/usr/bin:/bin $H clean $HOME/.cache/go-build | grep "MB  \|deleted\|go-build" || true
cd $HOME/app; vet "after hound"; vet "once more"; echo "files left: $(find $HOME/.cache/go-build -name '*-[ad]' | wc -l)"
