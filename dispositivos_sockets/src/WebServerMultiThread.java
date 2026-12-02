import java.io.*;
import java.net.*;
import java.util.*;

// Versao do WebServer que atende varias requisicoes.
// O laco principal so aceita conexoes; cada conexao e tratada por uma thread do pool.
// Tambem corrige o cabecalho: no original falta \r\n depois do Content-Type.
public class WebServerMultiThread {

    public static void main(String argv[]) throws Exception {
        ServerSocket listenSocket = new ServerSocket(15001);
        java.util.concurrent.ExecutorService pool = java.util.concurrent.Executors.newCachedThreadPool();
        System.out.println("Servidor ouvindo na porta 15001...");
        while (true) {
            Socket connectionSocket = listenSocket.accept();
            pool.execute(() -> atender(connectionSocket));
        }
    }

    static void atender(Socket connectionSocket) {
        try {
            BufferedReader inFromClient = new BufferedReader(new InputStreamReader(connectionSocket.getInputStream()));
            DataOutputStream outToClient = new DataOutputStream(connectionSocket.getOutputStream());
            String requestMessageLine = inFromClient.readLine();
            System.out.println(Thread.currentThread().getName() + " atendendo: " + requestMessageLine);
            StringTokenizer tokenizedLine = new StringTokenizer(requestMessageLine);
            if (tokenizedLine.nextToken().equals("GET")) {
                String fileName = tokenizedLine.nextToken();
                if (fileName.startsWith("/")) fileName = fileName.substring(1);
                File file = new File(fileName);
                if (!file.exists()) {
                    outToClient.writeBytes("HTTP/1.0 404 Not Found\r\n\r\n");
                } else {
                    byte[] fileInBytes = java.nio.file.Files.readAllBytes(file.toPath());
                    outToClient.writeBytes("HTTP/1.0 200 Document Follows\r\n");
                    outToClient.writeBytes("Content-Type: text/html\r\n");
                    outToClient.writeBytes("Content-Length: " + fileInBytes.length + "\r\n");
                    outToClient.writeBytes("\r\n");
                    outToClient.write(fileInBytes, 0, fileInBytes.length);
                }
            } else {
                System.out.println("Bad Request Message");
            }
            connectionSocket.close();
        } catch (IOException e) {
            System.out.println("Erro: " + e.getMessage());
        }
    }
}
