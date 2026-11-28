# Sistemas Operacionais: threads, concorrência e Deitel Messenger

IFSP Hortolândia, ADS, Sistemas Operacionais, prof. Carlos Eduardo Pagani.
Aluno: Arquimedes Monteiro de Sousa.

Atividades práticas em Java usando os códigos do livro de SO do Deitel (estudos de caso Java Multithreading) e do capítulo 23 do Java Como Programar.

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
relatorios/            relatórios .docx das duas atividades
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

## Resultado principal

Em 20 execuções, o `SharedBufferTest` (sem sincronização) deu total 10 só uma vez e leu -1 em 12. O `TesteBufferSeguro`, que usa o `BufferSeguro` (buffer circular de 3 posições com `synchronized`, `wait` e `notifyAll`), deu 10 nas 20.

## Referências

- DEITEL, H. M.; DEITEL, P. J.; CHOFFNES, D. R. Sistemas Operacionais. 3. ed. Pearson, 2005.
- DEITEL, P. J.; DEITEL, H. M. Java: como programar. 10. ed. Pearson, 2017.
- MAZIERO, C. A. Sistemas Operacionais: Conceitos e Mecanismos. DINF/UFPR, 2019.
