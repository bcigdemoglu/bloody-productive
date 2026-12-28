. /in.sh
ALL="old shop mono wp mcp nextapp nxw"
id; cat /proc/mounts | cut -c1-120; ls -la $P | head -4
me 'cd ~/projects/shop && git status --short | head -3; node -v; npm -v'
AT=/home/me hound /home/me/projects
hound clean
left $ALL
