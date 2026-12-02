# funcoes usadas pelos scripts da pratica
D=/mnt/c/Users/arqui/Downloads/pacote_SO_claude_code/trabalho_linux
mkdir -p ~/pratica_linux; cd ~/pratica_linux
r() { printf '\033[1;32m%s@%s\033[0m:\033[1;34m%s\033[0m$ %s\n' "$(id -un)" "$(hostname)" "$(pwd | sed "s#^$HOME#~#")" "$*"; eval "$*"; }
