. /in.sh
X=/opt/cdx/node_modules/@openai/codex-linux-x64/vendor/x86_64-unknown-linux-musl/bin/codex
for m in workspace-write read-only; do echo "=== codex sandbox, $m: hound clean . in ~/projects/shop"; me "cd ~/projects/shop && $X sandbox -c 'sandbox_mode=\"$m\"' -- timeout 20 /hound clean . 2>&1 | grep -v '^$' | cut -c1-230 | head -9; touch /dev/null; $X sandbox -c 'sandbox_mode=\"$m\"' -- bash -c 'touch x.txt && echo can write here; touch .git/x && echo can write into .git' 2>&1 | head -3"; left shop; done
