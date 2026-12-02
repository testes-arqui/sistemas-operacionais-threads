source /mnt/c/Users/arqui/Downloads/pacote_SO_claude_code/trabalho_linux/comum.sh
r "ls -l"
r "pwd"
r "ls -l /bin | head -15"
r "ls -l /bin/*.* > listaarq.txt"
r "wc -l listaarq.txt; head -5 listaarq.txt"
r "cp listaarq.txt /etc/listaarq.txt"
r "cp listaarq.txt /bin/listaarq2.txt"
r "sudo -n true 2>/dev/null || echo '(sem sudo sem senha: os passos de /etc, /bin e /home foram repetidos como root no script seguinte)'"
