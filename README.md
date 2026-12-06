# Sistemas Operacionais: atividades práticas

IFSP Hortolândia, ADS, Sistemas Operacionais, prof. Carlos Eduardo Pagani.
Aluno: Arquimedes Monteiro de Sousa.

Atividades práticas da disciplina: threads e concorrência em Java (Deitel), Deitel Messenger, SOsim (memória virtual), JvOS, sockets/eBPF e comandos Linux.

## Estrutura

```
ead3/                  EaD3 - Threads e concorrência
  ch04/                Parte I   - ThreadTester
  ch05/                Parte II  - SharedBufferTest (sem sincronização)
  ch06/                Partes III e IV - SharedBufferTest2 e CircularBufferTest
  cap23/               TaskExecutor, SharedArrayTest (sem e com sync), BlockingBufferTest
  saidas/              saída de cada execução (3 por programa)
trabalho_messenger/    Trabalho prático - estudo de caso 2 e buffer seguro
  ch05/                classes do ch05 + BufferSeguro + TesteBufferSeguro
  saidas/              20 execuções do SharedBufferTest e 20 do TesteBufferSeguro
  DeitelMessenger/     projeto do Deitel Messenger (src e bin)
relatorios/            relatórios .docx da EaD3 e do trabalho do Messenger
ead2/                  EaD2 - SOsim, escalonamento e gerência do processador (PDF + prints)
ead4/                  EaD4 - SOsim, gerência de memória virtual (PDF + prints)
jvos/                  Trabalho prático - estudo de caso JvOS (src, saidas, prints, relatório)
dispositivos_sockets/  Atividade - Dispositivos de Rede, Sockets e eBPF (src, prints, relatório)
comandos_linux/        Atividade prática 5 - Comandos Linux (scripts, saidas, prints, relatório)
atividades_estudo/     Atividades de estudo: Conceitos de SO (Aulas 1 e 2) e Elementos HW/SW (Aulas 3 e 4)
prints/                prints das execuções
```

## Como rodar

Precisa do JDK (testado com o 21). Os programas escrevem em `System.err`, então para salvar a saída use `2>&1`.

```
cd ead3/ch05
javac *.java
java SharedBufferTest > saida.txt 2>&1
```

Buffer seguro:

```
cd trabalho_messenger/ch05
javac *.java
java TesteBufferSeguro
```

Deitel Messenger (servidor em um terminal, cada cliente em outro):

```
cd trabalho_messenger/DeitelMessenger
java -cp bin com.deitel.messenger.sockets.server.DeitelMessengerServerTest
java -cp bin com.deitel.messenger.sockets.client.DeitelMessenger
```

## EaD4: SOsim, memória virtual

Laboratório do capítulo 10 do Machado/Maia no simulador SOsim 2.0, feito em trio (Arquimedes Monteiro de Sousa, José Kaleb Joaquim Teixeira da Silva e Vinicius Marques da Silva). O relatório está em `ead4/EaD4_SOsim_Memoria_Virtual.pdf` e os prints em `ead4/prints/`. Cobre paginação antecipada e sob demanda, espaço de endereçamento, limite de frames com FIFO e buffer de páginas, e swapping.

## JvOS

```
cd jvos
javac -encoding cp1252 -d bin $(find src -name "*.java")
java -cp bin jvos.Main
```

Comandos do shell: `help`, `fs-test`, `sync-test`, `exit`.

## Dispositivos de Rede e Sockets

Servidor e cliente em terminais separados (UDP na porta 19876, TCP na 16000, WebServer na 15000 e WebServerMultiThread na 15001):

```
cd dispositivos_sockets
javac -d bin src/*.java
java -cp bin UDPServer      java -cp bin UDPClient
java -cp bin TCPServer      java -cp bin TCPClient
java -cp bin WebServer      (navegador: http://127.0.0.1:15000/teste.html)
```

## Comandos Linux

Feito no Ubuntu 26.04 do WSL 2. Os scripts de cada atividade estão em `comandos_linux/scripts` e as saídas em `comandos_linux/saidas`.

## Resultado principal

Em 20 execuções, o `SharedBufferTest` (sem sincronização) deu total 10 só uma vez e leu -1 em 12. O `TesteBufferSeguro`, que usa o `BufferSeguro` (buffer circular de 3 posições com `synchronized`, `wait` e `notifyAll`), deu 10 nas 20.

## Referências

- DEITEL, H. M.; DEITEL, P. J.; CHOFFNES, D. R. Sistemas Operacionais. 3. ed. Pearson, 2005.
- DEITEL, P. J.; DEITEL, H. M. Java: como programar. 10. ed. Pearson, 2017.
- MACHADO, F. B.; MAIA, L. P. Arquitetura de Sistemas Operacionais. 4. ed. LTC, 2007.
- MAZIERO, C. A. Sistemas Operacionais: Conceitos e Mecanismos. DINF/UFPR, 2019.
