source /mnt/c/Users/arqui/Downloads/pacote_SO_claude_code/trabalho_linux/comum.sh
r "free -o 2>&1 | head -3"
rm -f free-amostras.txt grande.bin
amostra(){ echo "### t=$1s $2" >> free-amostras.txt; free -m >> free-amostras.txt; }
amostra 0 "sistema parado"
python3 -c "import time; a=bytearray(400*1024*1024); time.sleep(8)" & P1=$!
sleep 2; amostra 2 "python alocando 400 MB"
python3 -c "import time; a=bytearray(400*1024*1024); time.sleep(6)" & P2=$!
sleep 2; amostra 4 "dois pythons (800 MB)"
dd if=/dev/zero of=grande.bin bs=1M count=600 status=none
amostra 6 "depois de gravar arquivo de 600 MB (cache)"
sleep 2; amostra 8 "segundo python ainda rodando"
wait $P1 $P2
amostra 10 "pythons encerrados"
cat grande.bin > /dev/null; amostra 12 "depois de ler o arquivo de 600 MB"
rm -f grande.bin; sleep 1; amostra 14 "arquivo apagado"
r "cat free-amostras.txt"
