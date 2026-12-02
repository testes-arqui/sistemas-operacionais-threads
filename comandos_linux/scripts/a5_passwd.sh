source /mnt/c/Users/arqui/Downloads/pacote_SO_claude_code/trabalho_linux/comum.sh
r "ls -l /etc/passwd /etc/shadow"
r "cat /etc/shadow"
r "ls -l /usr/bin/passwd"
r "stat -c '%A %U %G %n' /usr/bin/passwd"
r "find /usr/bin -perm -4000 -ls 2>/dev/null | head"
