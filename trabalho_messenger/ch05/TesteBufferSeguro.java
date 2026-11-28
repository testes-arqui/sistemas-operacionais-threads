// Mesmo teste do SharedBufferTest, trocando so o buffer.
// Producer e Consumer sao as classes originais do ch05, sem mudanca.

public class TesteBufferSeguro {

    public static void main(String[] args) {
        Buffer buffer = new BufferSeguro(3);

        Producer produtor = new Producer(buffer);
        Consumer consumidor = new Consumer(buffer);

        produtor.start();
        consumidor.start();
    }
}
