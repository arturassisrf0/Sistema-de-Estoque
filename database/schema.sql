-- 1. Usuários (centraliza dados comuns de Clientes, Vendedores e Fornecedores)
CREATE TABLE usuarios (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    email VARCHAR(120) UNIQUE,
    documento VARCHAR(18) UNIQUE, -- CPF ou CNPJ
    telefone VARCHAR(20),
    senha_hash VARCHAR(255), -- Necessário apenas se o usuário fizer login (ex: vendedor)
    eh_cliente BOOLEAN NOT NULL DEFAULT FALSE,
    eh_vendedor BOOLEAN NOT NULL DEFAULT FALSE,
    eh_fornecedor BOOLEAN NOT NULL DEFAULT FALSE,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- Garante que o usuário tenha pelo menos um papel definido
    CONSTRAINT chk_papel_usuario CHECK (eh_cliente OR eh_vendedor OR eh_fornecedor)
);

-- 2. Categorias (Faltava para organizar o catálogo)
CREATE TABLE categorias (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL UNIQUE
);

-- 3. Produtos
CREATE TABLE produtos (
    id SERIAL PRIMARY KEY,
    categoria_id INT REFERENCES categorias(id) ON DELETE SET NULL,
    fornecedor_padrao_id INT REFERENCES usuarios(id) ON DELETE SET NULL,
    sku VARCHAR(50) NOT NULL UNIQUE,
    nome VARCHAR(150) NOT NULL,
    preco_custo NUMERIC(12, 2) NOT NULL DEFAULT 0.00 CHECK (preco_custo >= 0),
    preco_venda NUMERIC(12, 2) NOT NULL DEFAULT 0.00 CHECK (preco_venda >= 0),
    estoque_atual NUMERIC(12, 3) NOT NULL DEFAULT 0.000 CHECK (estoque_atual >= 0),
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 4. Vendas (Cabeçalho do pedido)
CREATE TABLE vendas (
    id SERIAL PRIMARY KEY,
    cliente_id INT NOT NULL REFERENCES usuarios(id) ON DELETE RESTRICT,
    vendedor_id INT NOT NULL REFERENCES usuarios(id) ON DELETE RESTRICT,
    data_venda TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL DEFAULT 'CONCLUIDA' CHECK (status IN ('ABERTA', 'CONCLUIDA', 'CANCELADA')),
    valor_total NUMERIC(12, 2) NOT NULL DEFAULT 0.00
);

-- 5. Itens da Venda (Faltava: liga Vendas <-> Produtos)
CREATE TABLE itens_venda (
    id SERIAL PRIMARY KEY,
    venda_id INT NOT NULL REFERENCES vendas(id) ON DELETE CASCADE,
    produto_id INT NOT NULL REFERENCES produtos(id) ON DELETE RESTRICT,
    quantidade NUMERIC(12, 3) NOT NULL CHECK (quantidade > 0),
    preco_unitario NUMERIC(12, 2) NOT NULL CHECK (preco_unitario >= 0),
    subtotal NUMERIC(12, 2) GENERATED ALWAYS AS (quantidade * preco_unitario) STORED
);

-- 6. Entradas / Compras de Fornecedores (Faltava: alimenta o estoque)
CREATE TABLE entradas_estoque (
    id SERIAL PRIMARY KEY,
    fornecedor_id INT NOT NULL REFERENCES usuarios(id) ON DELETE RESTRICT,
    produto_id INT NOT NULL REFERENCES produtos(id) ON DELETE RESTRICT,
    quantidade NUMERIC(12, 3) NOT NULL CHECK (quantidade > 0),
    custo_unitario NUMERIC(12, 2) NOT NULL CHECK (custo_unitario >= 0),
    data_entrada TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Índices para melhorar performance das consultas
CREATE INDEX idx_vendas_cliente ON vendas(cliente_id);
CREATE INDEX idx_vendas_vendedor ON vendas(vendedor_id);
CREATE INDEX idx_itens_venda_venda ON itens_venda(venda_id);
CREATE INDEX idx_entradas_fornecedor ON entradas_estoque(fornecedor_id);
