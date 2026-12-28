#!/bin/sh
# Sets a machine up for this repo: any Linux with glibc, any Mac with an Apple chip, and GitHub's machines. What's
# there already stays as it is, so it can run again at any time. It's the only file here that isn't written in Blood,
# because without it there's no Blood yet. The version has to match `toolchain` in package.blood.
set -eu
version=0.0.22
# Everybody may read it, and only its owner may change it, even where a container starts without any umask.
umask 022

stop() {
  echo "$1" >&2
  exit 1
}

# Names the programs that aren't there.
lacks() {
  for program; do command -v "$program" >/dev/null || printf '%s, ' "$program"; done
}

# Every Clang with a number in its name, the newest first, and then the one without.
clangs() {
  echo "$PATH" | tr : '\n' | while read -r folder; do ls "$folder" 2>/dev/null; done |
    sed -n 's/^clang-\([0-9]*\)$/\1/p' | sort -rnu | sed 's/^/clang-/'
  command -v clang
}

system=$(uname -sm)
# In a shell that was built for Intel, a Mac says it's one from Intel. Its kernel knows better.
case "$(uname -sv)" in Darwin*ARM64*) system="Darwin arm64" ;; esac
case "$system" in
  "Linux x86_64") build=linux-x86_64 hash=f2189452575967f00d754e8a9c67dc6a915f9d8e8110b65514dcf52547e20b7b ;;
  "Linux aarch64") build=linux-arm64 hash=2a40114ff137097ea3910351f8859762712af567d5d4387ccf92ed15071da468 ;;
  "Darwin arm64") build=macos-arm64 hash=c25990eff1787df0a1be04a66173f5f46c32d0c9c90766ec3b28a70d6f17d5c4 ;;
  *) stop "There's no Blood for $system. It needs Linux on x86_64 or aarch64, a Mac with an Apple chip, or WSL on Windows." ;;
esac
if [ "$build" != macos-arm64 ] && ! ls /lib*/ld-linux-* >/dev/null 2>&1; then
  stop "Blood needs a Linux with glibc, such as Debian, Ubuntu or Fedora. Alpine has musl instead, so nothing here works on it."
fi

# Root sets it up for everybody on this machine, and others only for themselves.
if [ "$(id -u)" = 0 ]; then base=/usr/local sudo=; else base=$HOME/.local sudo="sudo "; fi

# What our tests and builds need from the system, and what gets all of it.
if [ "$build" = macos-arm64 ]; then
  # On a Mac, both are always there, and only ask for Apple's tools when somebody starts them.
  missing=$(xcode-select -p >/dev/null 2>&1 || printf 'clang, git, ')
  get="xcode-select --install"
else
  # With musl's static library, a file runs on every Linux. And with lld, it gets as small as GitHub's.
  musl=/usr/lib/$(uname -m)-linux-musl
  missing=$(
    [ -n "$(clangs)" ] || printf 'clang, '
    lacks curl fallocate git tar
    [ -e "$musl/libc.a" ] || printf 'musl, '
  )
  apt="${sudo}apt-get update && ${sudo}apt-get install -y --no-install-recommends ca-certificates curl git musl-dev"
  case "$(cat /etc/os-release 2>/dev/null)" in
    # Without a number, Clang is 14 on both, and Blood needs 16.
    *bookworm*) get="$apt clang-19 lld-19" ;;
    *jammy*) get="$apt
and clang-19 and lld-19 from https://apt.llvm.org, because this Ubuntu only has older ones." ;;
    *ID=fedora*) get="${sudo}dnf install -y clang git lld musl-libc-static tar util-linux && ${sudo}ln -sfn /usr/$(uname -m)-linux-musl/lib64 $musl" ;;
    *)
      get="$apt clang lld"
      command -v apt-get >/dev/null || get="your package manager. Clang has to be 16 or newer, and musl's static library has to be $musl/libc.a."
      ;;
  esac
fi

advise() {
  echo "Still missing: ${missing%, }. This gets all we need, and then please start this script again:
  $get"
}

is_there() {
  [ "$(blood --version 2>/dev/null | cut -d ' ' -f 2)" = "$version" ]
}

# Outside of the checkout, because Blood would compile its own example files along with ours.
place=$base/share/blood-$version
if ! is_there && ! [ -x "$place/blood" ]; then
  case "$missing" in *curl* | *tar*) stop "$(advise)" ;; esac
fi
mkdir -p "$base/share"
new=$(mktemp -d "$place.XXXXXX")
trap 'rm -rf "$new"' EXIT
trap 'exit 1' HUP INT TERM
if ! is_there && ! [ -x "$place/blood" ]; then
  file=blood-$version-$build.tar.gz
  echo "Downloading Blood $version, 130 MB."
  curl -fsSL --connect-timeout 10 --retry 3 -o "$new/$file" \
    "https://github.com/anomalyco/blood/releases/download/v$version/$file" ||
    stop "That didn't work. Blood comes from github.com, which sends us on to release-assets.githubusercontent.com.
If your harness cuts off the internet once it's set up, then this script belongs into its setup."
  sum=$(if command -v sha256sum >/dev/null; then sha256sum; else shasum -a 256; fi <"$new/$file" | cut -d ' ' -f 1)
  [ "$sum" = "$hash" ] || stop "That isn't the Blood we know, so it stays packed. Its SHA-256 is $sum, and it should be $hash."
  mkdir "$new/blood"
  tar -xzf "$new/$file" -C "$new/blood"
  "$new/blood/blood" --version >/dev/null || stop "Blood doesn't start here. It needs glibc 2.27 and a processor from 2013, or newer ones."
  # If another agent was faster, theirs is just as good.
  mv "$new/blood" "$place" 2>/dev/null || [ -x "$place/blood" ]
fi

# Blood takes the Clang with the highest number, even if that one can't start, as in OpenAI's image for Codex. So we
# let it build something, with one after the other. Something new each time, because it remembers what it has built.
blood=blood clang=
if [ -x "$place/blood" ]; then blood=$place/blood; fi
printf 'fn main() {}\n// %s\n' "$new" >"$new/hello.blood"
builds() {
  BLOOD_CC=$1 "$blood" run "$new/hello.blood" >"$new/said" 2>&1
}
if [ "${missing#clang}" = "$missing" ] && ! builds "${BLOOD_CC:-}"; then
  for clang in $(clangs) none; do
    [ "$clang" = none ] || ! builds "$clang" || break
  done
fi
if [ "$clang" = none ]; then
  clang='' missing="a Clang that works, $missing"
  echo "Blood can't build anything here yet: $(sed -n 's/^error: //p' "$new/said" | head -n 1 | cut -c 1-300)"
fi

# So whatever starts Blood starts this link, or a script that tells it which Clang to take.
if [ "$blood" != blood ]; then
  mkdir -p "$place/bin"
  if [ -z "$clang" ]; then
    ln -s ../blood "$new/start"
  else
    cat >"$new/start" <<END
#!/bin/sh
export BLOOD_CC="\${BLOOD_CC:-$clang}"
exec "$blood" "\$@"
END
    chmod 755 "$new/start"
  fi
  mv -f "$new/start" "$place/bin/blood"
fi

# Many harnesses start each command in a new shell, which knows nothing of an earlier `export`. So Blood gets a link
# in a folder where shells look anyway. Somebody else's `blood` stays.
link() {
  mkdir -p "$1" 2>/dev/null && [ -w "$1" ] || return 1
  case "$(readlink "$1/blood" || ls "$1/blood" 2>/dev/null)" in
    "" | "$base"/share/blood-*) ln -sf "$place/bin/blood" "$1/blood" ;;
    *) return 1 ;;
  esac
}
if ! is_there; then
  for folder in "$base/bin" "$HOME/bin" /opt/homebrew/bin /usr/local/bin; do
    case ":$PATH:" in *":$folder:"*) link "$folder" && break ;; esac
  done
  hash -r
fi
if ! is_there; then
  other=$(blood --version 2>/dev/null | cut -d ' ' -f 2)
  if [ -z "$other" ]; then why="doesn't look there"; else why="starts $other, and our repo needs $version"; fi
  # Debian's and Ubuntu's login shells look there as soon as it exists.
  folder=$base/bin
  link "$folder" || folder=$place/bin
  PATH=$folder:$PATH
  if [ -n "${GITHUB_PATH:-}" ]; then
    echo "$folder" >>"$GITHUB_PATH"
  else
    echo "Blood $version is in $folder, but this shell $why. If the next one isn't better, start each with:
  export PATH=\"$folder:\$PATH\""
    if [ -z "$other" ] && [ -n "$sudo" ] && command -v sudo >/dev/null; then
      echo "or type this once:
  sudo mkdir -p /usr/local/bin && sudo ln -sf $place/bin/blood /usr/local/bin/"
    fi
  fi
fi

# With these, everything works without the internet, too, except for what asks others, such as npm.
case "$missing" in
  *git*) ;;
  *) (cd "$(dirname "$0")/../hound/eval" && blood pkg fetch >/dev/null) || echo "Only the tests in hound/eval need that." ;;
esac
if [ -n "$missing" ]; then
  advise
  # Everything else works without musl.
  [ "$missing" = "musl, " ] || exit 1
fi
echo "Blood $version is ready: $(command -v blood)"
