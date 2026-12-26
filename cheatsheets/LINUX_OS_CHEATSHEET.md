# Linux Terminal & OS Internals — Quick Cheat Sheet

| Area | Must-Know Commands |
| :--- | :--- |
| Navigation & Files | `pwd`, `cd -`, `ls -lah`, `mkdir -p`, `cp -a`, `mv`, `rm -i`, `stat`, `less`, `tail -f`, `find . -name "*.log"` |
| Permissions & Users | `chmod 600/644/755`, `chown user:group`, `umask 022`, `namei -l /path`, `id`, `sudo`, `usermod -aG grp user` |
| Streams & Text | `> file 2>&1`, `2>/dev/null`, `tee`, `xargs -0`, `grep -rnE`, `awk`, `sed -E`, `cut`, `sort \| uniq -c \| sort -nr` |
| Processes & Units | `ps aux`, `pgrep -af`, `top`/`htop`, `kill -15` (graceful) / `kill -9` (force), `nohup`/`tmux`, `systemctl`, `journalctl -u svc -f` |
| Networking & SSH | `ip a`, `ip r`, `ss -tulpn`, `dig +short`, `ping -c 4`, `curl -i`, `ssh-keygen -t ed25519`, `rsync -avz`, `ufw` |
| Storage & Cron | `df -h`, `df -i`, `du -sh * \| sort -h`, `lsblk -f`, `tar -czvf`/`-xzvf`, `apt`/`dnf`/`pacman`, `crontab -e` |
| Debugging & SRE | `vmstat 1`, `iostat -xz 1`, `free -h` (trust `available`), `lsof +L1`, `lsof -i :8080`, `strace -e openat -p PID`, `dmesg -T` |
