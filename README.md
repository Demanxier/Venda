# VendasXier — Sistema de Vendas em Java + JDBC + PostgreSQL

![Java](https://img.shields.io/badge/Java-17+-007396?style=flat-square&logo=openjdk&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-4169E1?style=flat-square&logo=postgresql&logoColor=white)
![Maven](https://img.shields.io/badge/Maven-3.9+-C71A36?style=flat-square&logo=apachemaven&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-blue?style=flat-square)

Sistema de console para cadastro de clientes (comuns e VIP), listagem de produtos, processamento assíncrono de vendas com baixa de estoque e histórico de vendas usando **Java 17**, **JDBC puro** e **PostgreSQL**.

Projeto desenvolvido como laboratório prático inspirado no livro *Java: Como Programar (10ª Edição)*, aplicando herança (`Cliente` / `ClienteVIP`), Streams, lambdas e `ExecutorService` sem depender de ORM ou Spring.

## O que foi aplicado no código

- **JDBC direto com `PreparedStatement`:** repositórios para `produtos`, `clientes`, `vendas` e `itens_venda`.
- **Concorrência:** `VendaService` processa validação de estoque, cálculo do total, persistência e atualização de estoque em pool de threads (`Executors.newFixedThreadPool`).
- **Herança e regras de negócio:** diferenciação de comportamento para `ClienteVIP` e formas de pagamento (`FormaPagamento`).

## Como rodar localmente

### Pré-requisitos
- JDK 17+
- Maven 3.9+
- Docker (para subir o PostgreSQL já com o `schema.sql` e produtos iniciais)

```bash
git clone https://github.com/Demanxier/Venda.git
cd Venda

# 1. Subir o PostgreSQL com as tabelas e dados iniciais
docker compose up -d

# 2. Definir variáveis de conexão
export DB_URL="jdbc:postgresql://localhost:5432/vendasxier"
export DB_USER="postgres"
export DB_PASSWORD="postgres"

# 3. Compilar e rodar
mvn compile dependency:copy-dependencies
java -cp "target/classes:target/dependency/*" br.com.vendasxier.MainApp
```

## Licença

MIT — veja [LICENSE](LICENSE).
