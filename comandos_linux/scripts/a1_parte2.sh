source /mnt/c/Users/arqui/Downloads/pacote_SO_claude_code/trabalho_linux/comum.sh
r "uptime"
r "ps -ef | awk '\$1==\"root\"' > root-processos-2"
r "ps -ef | awk -v u=\$(id -un) '\$1==u' > meus-processos-2"
r "wc -l root-processos-1 root-processos-2 meus-processos-1 meus-processos-2"
r "diff <(awk '{print \$8}' root-processos-1 | sort) <(awk '{print \$8}' root-processos-2 | sort)"
r "diff <(awk '{print \$2, \$5, \$8}' root-processos-1) <(awk '{print \$2, \$5, \$8}' root-processos-2) | head -30"
r "diff meus-processos-1 meus-processos-2"
