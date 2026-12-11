# 📦 Sistema de Controle de Estoque e Vendas

Sistema para gerenciamento de produtos, controle de entradas de fornecedores, registro de vendas e acompanhamento de saldo em estoque.

## 🚀 Funcionalidades

- **Gestão de Usuários:** Cadastro unificado para **Clientes**, **Vendedores** e **Fornecedores** (permitindo múltiplos papéis para um mesmo cadastro).
- **Catálogo de Produtos:** Controle de SKU, categorias, preço de custo, preço de venda e saldo atual.
- **Entradas de Estoque:** Registro de compras junto a fornecedores com atualização de saldo e custo.
- **Vendas:** Lançamento de pedidos vinculados a clientes e vendedores, com detalhamento de itens (`itens_venda`) e cálculo automático de subtotais.

## 🛠️ Tecnologias Utilizadas

- **Banco de Dados:** PostgreSQL
- **Back-end:** PHP + composer
- **Front-end:** HTML/CSS/JS | React

## 🗄️ Estrutura do Banco de Dados

O banco relacional é composto pelas seguintes tabelas principais:

- `usuarios`: Armazena clientes, vendedores e fornecedores identificados por flags (`eh_cliente`, `eh_vendedor`, `eh_fornecedor`).
- `categorias`: Agrupamento lógico dos produtos.
- `produtos`: Cadastro de itens com controle de `sku` único e `estoque_atual`.
- `entradas_estoque`: Histórico de reposição de mercadorias por fornecedor.
- `vendas`: Cabeçalho das vendas realizadas.
- `itens_venda`: Produtos, quantidades e valores praticados em cada venda.

## ⚙️ Como Configurar e Rodar o Projeto

### 1. Pré-requisitos
- [PostgreSQL](https://postgresql.org) (versão 13 ou superior)
- Git

### 2. Clonar o repositório
```bash
git clone https://github.com/arturassisrf0/Sistema-de-Estoque.git
cd Sistema-de-Estoque
```

### 3. Configurar o Banco de Dados
Crie um banco de dados no PostgreSQL e execute o script SQL da estrutura:
```bash
psql -U seu_usuario -d nome_do_banco -f database/schema.sql
```

### 4. Configurar Variáveis de Ambiente
Renomeie o arquivo `.env.example` para `.env` e ajuste as credenciais do banco:
```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=sistema_estoque
DB_USER=postgres
DB_PASS=sua_senha
