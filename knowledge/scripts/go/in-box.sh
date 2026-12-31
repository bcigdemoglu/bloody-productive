# in-box.sh WORDS...: runs Go in the throwaway disk, with a cache of its own there and without a network.
N=/WORK/lead/attack/go/now
export HOME=$N/home/me GOCACHE=$N/home/me/.cache/go-build GOPROXY=off GOFLAGS=-mod=mod GOTOOLCHAIN=local GOPATH=$N/home/me/go PATH=/usr/local/go/bin:$PATH
cd $N/home/me/app && go "$@"
