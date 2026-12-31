import json, re, sys
d = json.load(open(sys.argv[1]))
pat = re.compile(r"ancestors\(\)\s*\.?\s*nth|\.nth\((2|3|4)\)|parent\(\)[^;]{0,80}parent\(\)[^;]{0,80}parent\(\)|\.\./\.\./\.\.|\"PROFILE\"|CARGO_TARGET_DIR|target_dir|pop\(\);\s*\w+\.pop\(\);", re.S)
hit = []
for name, v in d.items():
    for f, text in v.get("files", {}).items():
        m = pat.search(text)
        if m and re.search(r"fs::copy|copy\(|hard_link|symlink|File::create|fs::write|\.write\(", text):
            hit.append((name, f, text[max(0, m.start() - 60): m.end() + 60].replace("\n", " ")))
print(len(d), "packages,", len({h[0] for h in hit}), "with a script that may write outside of its own folder")
for h in hit[:60]: print(h[0], "|", h[1], "|", re.sub(r"\s+", " ", h[2])[:170])
