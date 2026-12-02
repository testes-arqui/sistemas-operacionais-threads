source /mnt/c/Users/arqui/Downloads/pacote_SO_claude_code/trabalho_linux/comum.sh
r "uptime"
r "ps -ef | head -25"
r "ps aux --sort=-%cpu | head -12"
r "ps -eo pid,user,lstart,%cpu,%mem,comm --sort=start_time | head -20"
r "ps -ef | awk '\$1==\"root\"' > root-processos-1"
r "ps -ef | awk -v u=\$(id -un) '\$1==u' > meus-processos-1"
r "wc -l root-processos-1 meus-processos-1"
r "cat meus-processos-1"
