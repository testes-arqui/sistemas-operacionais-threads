source /mnt/c/Users/arqui/Downloads/pacote_SO_claude_code/trabalho_linux/comum.sh
cd /root
r "mkdir -p /root/relatorios"
r "ps aux --sort=-%mem > /root/relatorios/processos.txt"
r "vmstat 1 5 > /root/relatorios/memoria_virtual.txt"
r "free -m >> /root/relatorios/memoria_virtual.txt"
r "df -h > /root/relatorios/sistema_de_arquivos.txt; df -i >> /root/relatorios/sistema_de_arquivos.txt"
r "ps -eo user | sort | uniq -c | sort -rn > /root/relatorios/processos_por_usuario.txt"
r "ls -l /root/relatorios"
r "head -8 /root/relatorios/processos.txt; cat /root/relatorios/memoria_virtual.txt; cat /root/relatorios/processos_por_usuario.txt"
