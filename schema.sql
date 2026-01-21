-- =====================================================
-- E-commerce Database Schema
-- =====================================================
-- Este script cria a estrutura do banco de dados de E-commerce
-- com tabelas para Clientes, Produtos, Vendas e Devoluções

-- Tabela de Clientes
CREATE TABLE Clientes (
    cliente_id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    estado VARCHAR(2) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    data_cadastro DATE NOT NULL
);

-- Tabela de Produtos
CREATE TABLE Produtos (
    produto_id INT PRIMARY KEY AUTO_INCREMENT,
    nome_produto VARCHAR(200) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL,
    estoque INT NOT NULL DEFAULT 0
);

-- Tabela de Vendas
CREATE TABLE Vendas (
    venda_id INT PRIMARY KEY AUTO_INCREMENT,
    cliente_id INT NOT NULL,
    produto_id INT NOT NULL,
    quantidade INT NOT NULL,
    valor_total DECIMAL(10, 2) NOT NULL,
    data_venda DATE NOT NULL,
    FOREIGN KEY (cliente_id) REFERENCES Clientes(cliente_id),
    FOREIGN KEY (produto_id) REFERENCES Produtos(produto_id)
);

-- Tabela de Devoluções
CREATE TABLE Devolucoes (
    devolucao_id INT PRIMARY KEY AUTO_INCREMENT,
    venda_id INT NOT NULL,
    produto_id INT NOT NULL,
    quantidade_devolvida INT NOT NULL,
    motivo VARCHAR(200),
    data_devolucao DATE NOT NULL,
    FOREIGN KEY (venda_id) REFERENCES Vendas(venda_id),
    FOREIGN KEY (produto_id) REFERENCES Produtos(produto_id)
);

-- Índices para melhorar performance das queries
CREATE INDEX idx_vendas_cliente ON Vendas(cliente_id);
CREATE INDEX idx_vendas_produto ON Vendas(produto_id);
CREATE INDEX idx_vendas_data ON Vendas(data_venda);
CREATE INDEX idx_devolucoes_produto ON Devolucoes(produto_id);
CREATE INDEX idx_clientes_estado ON Clientes(estado);
