#!/bin/sh
# Sets a machine up for this repo: any Linux with glibc, any Mac with an Apple chip, and GitHub's machines. What's
# there already stays as it is, so it can run again at any time. It isn't written in Blood itself,
# because without it there's no Blood yet. The version has to match `toolchain` in package.blood.
set -eu
version=0.0.22
# Everybody may read it, and only its owner may change it, whatever this shell is used to.
umask 022

stop() {
  echo "$1" >&2
  exit 1
}

case "$(uname -sm)" in
  "Linux x86_64") build=linux-x86_64 hash=f2189452575967f00d754e8a9c67dc6a915f9d8e8110b65514dcf52547e20b7b ;;
  "Linux aarch64") build=linux-arm64 hash=2a40114ff137097ea3910351f8859762712af567d5d4387ccf92ed15071da468 ;;
  "Darwin arm64") build=macos-arm64 hash=c25990eff1787df0a1be04a66173f5f46c32d0c9c90766ec3b28a70d6f17d5c4 ;;
  Darwin*) stop "Blood needs a Mac with an Apple chip. If this is one, your shell was built for Intel, so type: arch -arm64 sh $0" ;;
  *) stop "There's no Blood for $(uname -sm). It needs Linux on x86_64 or aarch64, a Mac with an Apple chip, or WSL on Windows." ;;
esac
if [ "$build" != macos-arm64 ] && ! ls /lib*/ld-linux-* >/dev/null 2>&1; then
  stop "Blood needs a Linux with glibc, such as Debian, Ubuntu or Fedora. Alpine has musl instead, so nothing here works on it."
fi

# Root sets it up for everybody on this machine, and others only for themselves.
base=/usr/local sudo='' who="This gets all we need, and then please start this script again"
if [ "$(id -u)" != 0 ]; then
  base=$HOME/.local
  if command -v sudo >/dev/null; then
    sudo="sudo "
  else
    who="You're neither root nor is there \`sudo\` here. So this belongs into your harness's setup, before this script. Or ask whoever runs this machine"
  fi
fi

# What gets all that our tests and builds need. With musl's static library, a file runs on every Linux.
musl=/usr/lib/$(uname -m)-linux-musl
apt="${sudo}apt-get update && ${sudo}apt-get install -y --no-install-recommends ca-certificates curl git musl-dev"
case "$(cat /etc/os-release 2>/dev/null || uname)" in
  Darwin) get="xcode-select --install" ;;
  # On these two, `clang` is version 14, and Blood needs 16.
  *bookworm*) get="$apt clang-19 lld-19" ;;
  *jammy*) get="$apt
and clang-19 and lld-19 from https://apt.llvm.org, because this Ubuntu only has older ones." ;;
  *ID=fedora*) get="${sudo}dnf install -y clang git lld musl-libc-static tar util-linux && ${sudo}ln -sfn /usr/$(uname -m)-linux-musl/lib64 $musl" ;;
  *)
    get="$apt clang lld"
    command -v apt-get >/dev/null ||
      get="your package manager, with clang (16 or newer), curl, fallocate, git, lld, tar, and musl's static library as $musl/libc.a"
    ;;
esac
advise() {
  echo "Still missing: $1. $who:
  $get"
}
missing=$(for program in curl git tar; do command -v "$program" >/dev/null || printf '%s, ' "$program"; done)
[ -z "$missing" ] || stop "$(advise "${missing%, }")"

is_there() {
  [ "$(blood --version 2>/dev/null | cut -d ' ' -f 2)" = "$version" ]
}

# Outside of the checkout, because Blood would compile its own example files along with ours.
place=$base/share/blood-$version
mkdir -p "$base/share"
new=$(mktemp -d "$place.XXXXXX")
trap 'rm -rf "$new"' EXIT
trap 'exit 1' HUP INT TERM
if ! is_there && ! [ -x "$place/blood" ]; then
  file=blood-$version-$build.tar.gz
  echo "Downloading Blood $version, 130 MB."
  # By itself, curl doesn't try again if the connection breaks off.
  pause=5
  until curl -fsSL --connect-timeout 10 --retry 3 -o "$new/$file" \
    "https://github.com/anomalyco/blood/releases/download/v$version/$file"; do
    [ "$pause" -lt 20 ] || stop "That didn't work. Blood comes from github.com, which sends us on to release-assets.githubusercontent.com.
If your harness cuts off the internet once it's set up, then this script belongs into its setup."
    sleep "$pause"
    pause=$((pause * 2))
  done
  # Macs have the second one.
  sum=$( (sha256sum || shasum -a 256) <"$new/$file" 2>/dev/null | cut -d ' ' -f 1)
  [ "$sum" = "$hash" ] || stop "That isn't the Blood we know, so it stays packed. Its SHA-256 is $sum, and it should be $hash."
  mkdir "$new/blood"
  tar -xzf "$new/$file" -C "$new/blood"
  # If another agent was faster, theirs is just as good.
  mv "$new/blood" "$place" 2>/dev/null || [ -x "$place/blood" ]
fi

# Blood takes the Clang with the highest number, even if that one can't start, as in OpenAI's image for Codex. There,
# the one without a number works. So Blood has to build something, and something new, because it remembers the rest.
printf 'fn main() {}\n// %s\n' "$new" >"$new/hello.blood"
builds() {
  env "PATH=$place:$PATH" "BLOOD_CC=$1" blood run "$new/hello.blood" >"$new/said" 2>&1
}
clang='' works=yes
if ! builds "${BLOOD_CC:-}"; then
  if builds clang; then clang=clang; else works=''; fi
fi

# Many harnesses start each command in a new shell, which knows nothing of an earlier `export`. So a little script that
# starts Blood goes to a folder where shells look anyway. Somebody else's `blood` stays.
cat >"$new/start" <<END
#!/bin/sh
export BLOOD_CC="\${BLOOD_CC:-$clang}"
exec "$place/blood" "\$@"
END
chmod 755 "$new/start"
folder=$place
put() {
  mkdir -p "$1" 2>/dev/null && [ -w "$1" ] || return 1
  [ ! -e "$1/blood" ] || grep -qs "^exec \"$base/share/blood-" "$1/blood" || return 1
  mv -f "$new/start" "$1/blood"
  folder=$1
}
if [ -x "$place/blood" ]; then
  for there in "$base/bin" /usr/local/bin /opt/homebrew/bin; do
    case ":$PATH:" in *":$there:"*) put "$there" && break ;; esac
  done
  # Debian's and Ubuntu's login shells look there as soon as it exists.
  [ "$folder" != "$place" ] || put "$base/bin" || true
fi
if ! is_there; then
  echo "Blood $version is in $folder, but this shell doesn't look there first. So start each line with:
  export PATH=\"$folder:\$PATH\""
  [ -z "$sudo" ] || echo "or, if there's no other blood yet, type this once:
  sudo mkdir -p /usr/local/bin && sudo ln -s $folder/blood /usr/local/bin/"
  PATH=$folder:$PATH
fi

[ -n "$works" ] || stop "Blood can't build anything yet: $(head -n 1 "$new/said" | cut -d ';' -f 1)
$(advise "Clang 16 or newer")"
# With these, everything works without the internet, too, except for what asks others, such as npm.
(cd "$(dirname "$0")/../hound/eval" && blood pkg fetch >/dev/null) || echo "Only the tests in hound/eval need that."
# Everything else works without it.
[ "$build" = macos-arm64 ] || [ -e "$musl/libc.a" ] || advise "musl's static library"
echo "Blood $version is ready: $(command -v blood)"
