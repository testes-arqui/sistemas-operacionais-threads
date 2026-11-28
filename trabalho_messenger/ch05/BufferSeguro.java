// Buffer circular sincronizado - versao segura do UnsynchronizedBuffer.
// So uma thread por vez entra em set/get (monitor do objeto) e,
// quando nao da pra continuar, a thread espera com wait().

public class BufferSeguro implements Buffer {

    private final int[] posicoes;
    private int ocupados = 0;
    private int indiceEscrita = 0;
    private int indiceLeitura = 0;

    public BufferSeguro(int tamanho) {
        posicoes = new int[tamanho];
    }

    public synchronized void set(int valor) {
        // buffer cheio: produtor espera o consumidor liberar espaco
        while (ocupados == posicoes.length) {
            System.err.println("Buffer cheio. " + Thread.currentThread().getName() + " espera.");
            esperar();
        }

        posicoes[indiceEscrita] = valor;
        indiceEscrita = (indiceEscrita + 1) % posicoes.length;
        ocupados++;

        System.err.println(Thread.currentThread().getName() + " writes " + valor + estado());
        notifyAll(); // acorda o consumidor se ele estiver esperando
    }

    public synchronized int get() {
        // buffer vazio: consumidor espera o produtor escrever
        while (ocupados == 0) {
            System.err.println("Buffer vazio. " + Thread.currentThread().getName() + " espera.");
            esperar();
        }

        int valor = posicoes[indiceLeitura];
        indiceLeitura = (indiceLeitura + 1) % posicoes.length;
        ocupados--;

        System.err.println(Thread.currentThread().getName() + " reads " + valor + estado());
        notifyAll(); // acorda o produtor se ele estiver esperando
        return valor;
    }

    private void esperar() {
        try {
            wait();
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
    }

    private String estado() {
        return "   [ocupados: " + ocupados + "/" + posicoes.length + "]";
    }
}
