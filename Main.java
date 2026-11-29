import java.io.*;
import java.util.*;

public class Main {
    public static void main(String[] args) {
        String arquivo = args.length > 0 ? args[0] : "teste.txt";

        try (Reader reader = new FileReader(arquivo)) {
            Scanner scanner = new Scanner(reader);
            parser p = new parser(scanner);

            try {
                p.parse();
            } catch (Exception e) {
                // Erros sintáticos já registrados
            }

            System.out.println("=== ESTRUTURA SINTÁTICA RECONHECIDA ===");
            for (String no : p.arvoreSintatica) {
                System.out.println("  " + no);
            }

            System.out.println("\n=== TABELA DE SÍMBOLOS ===");
            for (Map.Entry<String, Double> entry : p.tabelaSimbolos.entrySet()) {
                System.out.printf("  %-15s : %.2f%n", entry.getKey(), entry.getValue());
            }

            System.out.println("\n=== RELATÓRIO DE ERROS ===");
            int total = scanner.errosLexicos.size() + p.errosSintaticos.size() + p.errosSemanticos.size();
            if (total == 0) {
                System.out.println("  Nenhum erro encontrado!");
            } else {
                scanner.errosLexicos.forEach(e -> System.out.println("  " + e));
                p.errosSintaticos.forEach(e -> System.out.println("  " + e));
                p.errosSemanticos.forEach(e -> System.out.println("  " + e));
            }

        } catch (IOException e) {
            System.err.println("Erro ao ler arquivo: " + e.getMessage());
        }
    }
}