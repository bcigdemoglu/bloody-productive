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
  for program; do command -v "$program" >/dev/null || printf ' %s' "$program"; done
}

works() {
  [ "$(blood --version 2>/dev/null | cut -d ' ' -f 2)" = "$version" ]
}

system=$(uname -sm)
# A shell that was built for Intel sees an Intel Mac, even on an Apple chip.
[ "$(sysctl -n hw.optional.arm64 2>/dev/null)" != 1 ] || system="Darwin arm64"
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

# What tests and builds need from the system, and what gets all of it.
musl=/usr/lib/$(uname -m)-linux-musl
if [ "$build" = macos-arm64 ]; then
  # On a Mac, these are always there, and only ask for Apple's tools when somebody starts them.
  missing=$(xcode-select -p >/dev/null 2>&1 || echo " clang git")
  get="xcode-select --install"
else
  missing=$(lacks clang curl git ld.lld tar; [ -e "$musl/libc.a" ] || echo " musl")
  if command -v apt-get >/dev/null; then
    get="${sudo}apt-get update && ${sudo}apt-get install -y ca-certificates clang curl git lld musl-dev"
  elif command -v dnf >/dev/null; then
    get="${sudo}dnf install -y clang git lld musl-libc-static tar && ${sudo}ln -sfn /usr/$(uname -m)-linux-musl/lib64 $musl"
  else
    get="your package manager, for: clang (16 or newer), curl, git, lld, tar, and musl with its static library in $musl"
  fi
fi
advice="Still missing:$missing. This gets all we need, and then please start this script again:
  $get"

# Outside of the checkout, because Blood would compile its own example files along with ours.
place=$base/share/blood-$version
if ! works && ! [ -x "$place/blood" ]; then
  case "$missing" in *curl* | *tar*) stop "$advice" ;; esac
  file=blood-$version-$build.tar.gz
  mkdir -p "$base/share"
  new=$(mktemp -d "$place.XXXXXX")
  trap 'rm -rf "$new"' EXIT
  trap 'exit 1' HUP INT TERM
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

# Many harnesses start each command in a new shell, which knows nothing of an earlier `export`. So Blood gets a link
# in a folder where shells look anyway. Somebody else's `blood` stays.
link() {
  mkdir -p "$1" 2>/dev/null && [ -w "$1" ] || return 1
  case "$(readlink "$1/blood" || ls "$1/blood" 2>/dev/null)" in
    "" | "$base"/share/blood-*) ln -sf "$place/blood" "$1/blood" ;;
    *) return 1 ;;
  esac
}
if ! works; then
  for folder in "$base/bin" "$HOME/bin" /opt/homebrew/bin /usr/local/bin; do
    case ":$PATH:" in *":$folder:"*) link "$folder" && break ;; esac
  done
  hash -r
fi
if works; then
  echo "Blood $version is ready: $(command -v blood)"
else
  # Debian's and Ubuntu's login shells look there as soon as it exists.
  link "$base/bin" || true
  PATH=$base/bin:$PATH
  if [ -n "${GITHUB_PATH:-}" ]; then
    echo "$base/bin" >>"$GITHUB_PATH"
  else
    echo "Blood $version is ready, but this shell doesn't look where it is. If the next one doesn't either, start each with:
  export PATH=\"$base/bin:\$PATH\""
  fi
fi

# With these, everything works without the internet, too, except for what asks others, such as npm.
case "$missing" in
  *git*) ;;
  *) (cd "$(dirname "$0")/../hound/eval" && blood pkg fetch) || echo "Only the tests in hound/eval need that." ;;
esac
[ -z "$missing" ] || echo "$advice"
