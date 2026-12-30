#!/bin/bash
# New Rust projects, each with one package that compiles C: built, cleaned by Hound eight days later, and built again without a network. Once where
# they were, once after somebody has moved them, and if CMake ran there, once after somebody moved them right after Hound. Only for a machine that
# gets thrown away, because it changes the clock:
#
#     natives.sh HOUND CARGO '[NAME=VALUE] PACKAGE [--features A,B]'...
hound=$(realpath "$1") cargo=+$2; shift 2
export CARGO_TERM_COLOR=never
top=${TOP:-$HOME}; made=$top/made logs=$top/logs
mkdir -p "$made" "$logs"

turn_clock() { [ -z "$GITHUB_ACTIONS" ] || sudo date --set "@$(($(date +%s) + $1 * 86400))" > /dev/null; }
build() { local at=$1 log=$2; shift 2; (cd "$at" && timeout 900 env "$@" cargo $cargo build > "$log" 2>&1); }
again() {
    local at=$1 log=$2; shift 2
    [ -n "$GITHUB_ACTIONS" ] || { (cd "$at" && env "$@" cargo $cargo build --offline > "$log" 2>&1); return; }
    (cd "$at" && sudo -E unshare --net setpriv --reuid $(id -u) --regid $(id -g) --init-groups env PATH="$PATH" HOME="$HOME" "$@" timeout 900 cargo $cargo build --offline > "$log" 2>&1)
}
size() { du -sk "$1/target" | cut -f1; }

names=() sets=()
for line in "$@"; do
    set=(X=x); words=($line)
    while [[ ${words[0]} == *=* ]]; do set+=("${words[0]}"); words=("${words[@]:1}"); done
    name=with-${words[0]}; [ -z "${words[2]}" ] || name=$name-${words[2]//[,\/]/-}
    [ ${#set[@]} = 1 ] || name=$name-set
    cargo $cargo new --quiet "$made/$name" && (cd "$made/$name" && cargo $cargo add --quiet "${words[@]}" && git add . && git -c user.name=a -c user.email=a@b commit --quiet --message one) > "$logs/$name-0.txt" 2>&1 || { echo "$name: there's no such package"; tail -3 "$logs/$name-0.txt"; rm -rf "${made:?}/$name"; continue; }
    s=$SECONDS
    if build "$made/$name" "$logs/$name-1.txt" "${set[@]}"; then names+=("$name"); sets+=("${set[*]}"); echo "$name: built in $((SECONDS - s)) s"
    else echo "$name: the first build failed"; grep -m3 -i "^error\|CMake Error\|not found\|No such" "$logs/$name-1.txt"; rm -rf "${made:?}/$name"; fi
done
[ ${#names[@]} -gt 0 ] || exit 1

cp -a "$made" "$top/moved"
before=(); for name in "${names[@]}"; do before+=($(size "$made/$name")); done
sudo -n timedatectl set-ntp false 2> /dev/null
turn_clock 8
for at in "$made" "$top/moved"; do echo "$ hound clean $at"; "$hound" clean "$at"; echo "(ended with $?)"; done
turn_clock -8
mkdir -p "$top/later"; for name in "${names[@]}"; do [ -z "$(find "$made/$name/target" -name CMakeCache.txt)" ] || cp -a "$made/$name" "$top/later"; done

# Tries it up to three times, because some only fail once.
tries() {
    local at=$1 name=$2 which=$3 n; shift 3
    for n in 1 2 3; do again "$at/$name" "$logs/$name-$which-$n.txt" "$@" && break; done
    if [ $? = 0 ]; then [ $n = 1 ] && echo yes || echo "at try $n"; else echo "**no**"; fi
}
rows=() bad=0
for i in "${!names[@]}"; do
    name=${names[$i]}; set=(${sets[$i]})
    after=$(size "$made/$name"); after2=$(size "$top/moved/$name")
    # Whoever takes nothing can't break anything either, so that proves nothing.
    [ $((before[i] - after)) -gt 1024 ] || { bad=1; echo "$name: less than 1 MB went, though it's where it was made"; }
    caches=$(find "$made/$name/target" -name CMakeCache.txt | wc -l)
    rows+=("| $name | $caches | $((${before[$i]} / 1024)) MB, $(((${before[$i]} - after) * 100 / ${before[$i]}))% went | $(tries "$made" "$name" here "${set[@]}") | $(((${before[$i]} - after2) * 100 / ${before[$i]}))% went")
done
# Nobody is at the old place any more.
mv "$made" "$top/gone"
printf '\n| Package | CMakeCache.txt | target | Builds again there | Moved | Builds again | Moved after Hound |\n|---|---|---|---|---|---|---|\n'
for i in "${!names[@]}"; do
    name=${names[$i]}; set=(${sets[$i]})
    row="${rows[$i]} | $(tries "$top/moved" "$name" moved "${set[@]}") |"
    [[ $row != *'no**'* && $row != *'at try'* ]] || bad=1
    [ ! -d "$top/later/$name" ] || row+=" $(tries "$top/later" "$name" later "${set[@]}") |"
    echo "$row"
done
echo
for f in "$logs"/*-here-*.txt "$logs"/*-moved-*.txt "$logs"/*-later-*.txt; do
    [ -f "$f" ] && grep -q "^error" "$f" || continue
    echo "== ${f##*/}"; grep -m6 -i "^error\|CMake Error\|different than\|Does not match\|No such file\|No rule\|cannot find\|could not find" "$f" | cut -c1-400
done
exit $bad
