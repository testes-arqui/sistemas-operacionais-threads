source /mnt/c/Users/arqui/Downloads/pacote_SO_claude_code/trabalho_linux/comum.sh
rm -f pequeno.txt
r "df"
r "df ."
r "df -i ."
r "echo 'oi SO' > pequeno.txt"
r "ls -l pequeno.txt; stat -c 'inode=%i blocos=%b tamanho=%s' pequeno.txt"
r "df .; df -i ."
r "python3 -c \"print('A'*6000)\" >> pequeno.txt"
r "ls -l pequeno.txt; stat -c 'inode=%i blocos=%b tamanho=%s' pequeno.txt"
r "df .; df -i ."
r "sudo -n tune2fs -l \$(df . | tail -1 | cut -d' ' -f1) 2>/dev/null | grep -i -E 'Reserved block count|Block count|Block size' || echo '(tune2fs precisa de root)'"
