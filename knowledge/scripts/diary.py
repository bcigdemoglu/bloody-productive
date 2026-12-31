# Adds one entry to the diary, with the time from the clock. Call: python3 -I diary.py FILE "text"
import sys, datetime
p, text = sys.argv[1], sys.argv[2]
now = datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%d %H:%M")
s = open(p, encoding="utf-8").read().rstrip("\n")
open(p, "w", encoding="utf-8").write(s + "\n- **" + now + "** · " + text + "\n")
print(now)
