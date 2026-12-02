source /mnt/c/Users/arqui/Downloads/pacote_SO_claude_code/trabalho_linux/comum.sh
rm -rf antes.txt depois.txt dir_antes dir_depois
r "umask; umask -S"
r "touch antes.txt; mkdir dir_antes"
r "ls -ld antes.txt dir_antes"
r "umask 077"
r "umask; umask -S"
r "touch depois.txt; mkdir dir_depois"
r "ls -ld antes.txt dir_antes depois.txt dir_depois"
