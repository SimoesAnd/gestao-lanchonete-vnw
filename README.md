#  Sistema de Gestão de Lanchonete - Banco de Dados Relacional

Este projeto apresenta uma solução robusta para a modernização de uma lanchonete fictícia criada para a base de aprendizado do módulo BackEnd do curso VaiNaWeb, realizando a transição do registro de pedidos em papel para um banco de dados centralizado e organizado utilizando **PostgreSQL**.

## 📌 Contexto do Caso
Com o aumento da popularidade e do volume de pedidos, a lanchonete enfrentava desafios de organização e falta de centralização das informações. O registro manual em cadernos tornava impossível o controle eficiente de estoque, histórico de clientes e acompanhamento de produção.

## 🚀 Solução Técnica
A solução foi estruturada para garantir a integridade dos dados e facilitar a operação diária, focando em:
- **Centralização de Clientes:** Cadastro para fidelização e contato.
- **Controle de Cardápio:** Gestão de produtos e preços de forma padronizada.
- **Fluxo de Pedidos:** Acompanhamento de status (Pendente, Preparo, Finalizado).
- **Histórico de Vendas:** Armazenamento detalhado de cada item vendido.

## 🛠️ Tecnologias Utilizadas
- **SGBD:** PostgreSQL
- **Ferramenta de Gestão:** pgAdmin 4
- **Modelagem Visual:** [dbdiagram.io](https://dbdiagram.io)

## 📐 Modelo de Entidade-Relacionamento (DER)
Abaixo, a representação visual de como as tabelas se conectam para sustentar o negócio:

![Diagrama do Banco de Dados](./lanchonete-vnw.png)

## 📁 Estrutura do Repositório
- `lanchonete_vnw.sql`: Script completo contendo a criação das tabelas (DDL), inserção de dados de teste (DML) e consultas de relatório (DQL).
- `lanchonete-vnw.png`: Imagem do diagrama de modelagem de dados.

## 🔧 Como Executar
1. Certifique-se de ter o **PostgreSQL** instalado.
2. No **pgAdmin 4**, crie um novo banco de dados chamado `lanchonete_db`.
3. Abra a **Query Tool** no banco criado.
4. Copie e cole o conteúdo do arquivo `lanchonete_vnw.sql`.
5. Execute o script (F5).
6. Verifique os resultados na aba *Data Output* para validar as consultas de exemplo.

---
Desenvolvido por **Andrews Simões** 🚀 
*Estudante de Análise e Desenvolvimento de Sistemas no Centro Universitário Celso Lisboa e estudante do curso FullStack na instituição VaiNaWeb*