. /case-docker.sh > /dev/null 2>&1; docker rm -f shop-web-1 > /dev/null 2>&1; cd /
J='const f=require("fs"),r=p=>f.readFileSync(p,"utf8").trim();console.log("   uid_map:",r("/proc/self/uid_map").replace(/ +/g," ").replace(/\n/g,"; "),"  /proc/1/comm:",r("/proc/1/comm"))'
for o in ""; do echo "Docker, root, docker run $o"; docker run --rm --network=none $o node:22 node -e "$J"; done
# Podman without root
echo /opt/extra/lib/x86_64-linux-gnu > /etc/ld.so.conf.d/x.conf; ldconfig 2>/dev/null; chown 0:0 /opt/extra/bin/new?idmap; chmod 4755 /opt/extra/bin/new?idmap; echo me:100000:65536 > /etc/subuid; echo me:100000:65536 > /etc/subgid
mkdir -p /etc/containers /run/user/1000 /home/me/rootfs; chown 1000:1000 /run/user/1000; echo '{"default":[{"type":"insecureAcceptAnything"}]}' > /etc/containers/policy.json; echo 'unqualified-search-registries=[]' > /etc/containers/registries.conf
printf '[engine]\ncgroup_manager="cgroupfs"\nevents_logger="file"\nruntime="crun"\nconmon_path=["/opt/extra/bin/conmon"]\nhelper_binaries_dir=["/opt/extra/bin","/opt/extra/lib/podman"]\n[engine.runtimes]\ncrun=["/opt/extra/bin/crun"]\n[containers]\ncgroups="disabled"\ndefault_sysctls=[]\n' > /etc/containers/containers.conf; printf '[storage]\ndriver="vfs"\n' > /etc/containers/storage.conf
docker export $(docker create node:22 sh) | tar -x -C /home/me/rootfs; chown -R 1000:1000 /home/me/rootfs; chmod 755 /home/me/rootfs
echo 'root:x:0:0::/:/bin/sh' > /home/me/rootfs/etc/passwd; echo 'root:x:0:' > /home/me/rootfs/etc/group
cat > /home/me/pod.sh <<'E'
export XDG_RUNTIME_DIR=/run/user/1000 PATH=/opt/extra/bin:$PATH; cd ~
podman --version
for o in "--userns=keep-id" "--user 1000:1000"; do echo "Podman without root, podman run $o"; timeout 25 podman run --rm --passwd=false --network=none $o --rootfs /home/me/rootfs node -e "$J" 2>&1 | tail -2 | cut -c1-300; done
E
J="$J" setpriv --reuid 1000 --regid 1000 --clear-groups env HOME=/home/me J="$J" PATH=$PATH bash /home/me/pod.sh
echo "Podman without root, and no list of further users (/etc/subuid) for that user"; rm -f /etc/subuid /etc/subgid; setpriv --reuid 1000 --regid 1000 --clear-groups env HOME=/home/me J="$J" XDG_RUNTIME_DIR=/run/user/1000 PATH=/opt/extra/bin:$PATH bash -c 'cd ~; podman system migrate 2>&1 | tail -1 | cut -c1-200; timeout 25 podman run --rm --network=none --rootfs /home/me/rootfs node -e "$J" 2>&1 | tail -2 | cut -c1-300'
