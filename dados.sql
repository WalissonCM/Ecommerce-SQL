-- =====================================================
-- Dados de Exemplo para o E-commerce
-- =====================================================
-- Este script insere dados fictícios para demonstrar as queries

-- Inserir Clientes
INSERT INTO Clientes (nome, email, estado, cidade, data_cadastro) VALUES
('João Silva', 'joao.silva@email.com', 'SP', 'São Paulo', '2024-01-15'),
('Maria Santos', 'maria.santos@email.com', 'RJ', 'Rio de Janeiro', '2024-01-20'),
('Pedro Oliveira', 'pedro.oliveira@email.com', 'MG', 'Belo Horizonte', '2024-02-01'),
('Ana Costa', 'ana.costa@email.com', 'SP', 'Campinas', '2024-02-10'),
('Carlos Souza', 'carlos.souza@email.com', 'RS', 'Porto Alegre', '2024-02-15'),
('Juliana Lima', 'juliana.lima@email.com', 'RJ', 'Niterói', '2024-03-01'),
('Roberto Alves', 'roberto.alves@email.com', 'SP', 'Santos', '2024-03-05'),
('Fernanda Rocha', 'fernanda.rocha@email.com', 'MG', 'Uberlândia', '2024-03-10'),
('Lucas Martins', 'lucas.martins@email.com', 'PR', 'Curitiba', '2024-03-15'),
('Patrícia Mendes', 'patricia.mendes@email.com', 'BA', 'Salvador', '2024-03-20'),
('Ricardo Ferreira', 'ricardo.ferreira@email.com', 'SP', 'Ribeirão Preto', '2024-04-01'),
('Amanda Barbosa', 'amanda.barbosa@email.com', 'RJ', 'Petrópolis', '2024-04-05'),
('Gustavo Dias', 'gustavo.dias@email.com', 'SC', 'Florianópolis', '2024-04-10'),
('Camila Rodrigues', 'camila.rodrigues@email.com', 'CE', 'Fortaleza', '2024-04-15'),
('Bruno Carvalho', 'bruno.carvalho@email.com', 'PE', 'Recife', '2024-04-20');

-- Inserir Produtos
INSERT INTO Produtos (nome_produto, categoria, preco, estoque) VALUES
('Notebook Dell Inspiron', 'Eletrônicos', 3500.00, 50),
('Mouse Logitech MX', 'Periféricos', 250.00, 200),
('Teclado Mecânico RGB', 'Periféricos', 450.00, 150),
('Monitor LG 27"', 'Eletrônicos', 1200.00, 80),
('Cadeira Gamer', 'Móveis', 1800.00, 40),
('Webcam HD', 'Periféricos', 300.00, 100),
('Headset Gamer', 'Periféricos', 350.00, 120),
('SSD 1TB Samsung', 'Armazenamento', 600.00, 90),
('Memória RAM 16GB', 'Componentes', 400.00, 110),
('Placa de Vídeo RTX', 'Componentes', 5000.00, 20),
('Smartphone Samsung', 'Eletrônicos', 2500.00, 60),
('Tablet iPad', 'Eletrônicos', 3000.00, 30),
('Smart TV 55"', 'Eletrônicos', 2800.00, 45),
('Console PlayStation', 'Games', 4000.00, 25),
('Controle Xbox', 'Games', 450.00, 80);

-- Inserir Vendas (distribuídas entre os clientes)
INSERT INTO Vendas (cliente_id, produto_id, quantidade, valor_total, data_venda) VALUES
-- João Silva (cliente top)
(1, 1, 2, 7000.00, '2024-05-01'),
(1, 4, 1, 1200.00, '2024-05-15'),
(1, 10, 1, 5000.00, '2024-06-01'),
(1, 13, 1, 2800.00, '2024-06-20'),
(1, 5, 1, 1800.00, '2024-07-10'),
-- Maria Santos (cliente top)
(2, 14, 2, 8000.00, '2024-05-05'),
(2, 11, 1, 2500.00, '2024-05-20'),
(2, 12, 1, 3000.00, '2024-06-10'),
(2, 7, 2, 700.00, '2024-07-05'),
-- Pedro Oliveira (cliente top)
(3, 1, 1, 3500.00, '2024-05-10'),
(3, 13, 2, 5600.00, '2024-06-05'),
(3, 8, 2, 1200.00, '2024-07-01'),
(3, 9, 1, 400.00, '2024-07-15'),
-- Ana Costa (cliente top)
(4, 10, 1, 5000.00, '2024-05-12'),
(4, 5, 2, 3600.00, '2024-06-08'),
(4, 6, 1, 300.00, '2024-07-20'),
-- Carlos Souza (cliente top)
(5, 14, 1, 4000.00, '2024-05-18'),
(5, 1, 1, 3500.00, '2024-06-12'),
(5, 4, 1, 1200.00, '2024-07-08'),
-- Juliana Lima (cliente top)
(6, 12, 1, 3000.00, '2024-05-22'),
(6, 11, 1, 2500.00, '2024-06-18'),
(6, 3, 2, 900.00, '2024-07-12'),
-- Roberto Alves (cliente top)
(7, 13, 1, 2800.00, '2024-05-25'),
(7, 7, 1, 350.00, '2024-06-22'),
(7, 2, 3, 750.00, '2024-07-18'),
(7, 8, 1, 600.00, '2024-08-01'),
-- Fernanda Rocha (cliente top)
(8, 1, 1, 3500.00, '2024-06-01'),
(8, 5, 1, 1800.00, '2024-06-25'),
(8, 9, 2, 800.00, '2024-07-22'),
-- Lucas Martins (cliente top)
(9, 14, 1, 4000.00, '2024-06-05'),
(9, 11, 1, 2500.00, '2024-07-01'),
-- Patrícia Mendes (cliente top)
(10, 10, 1, 5000.00, '2024-06-10'),
(10, 4, 1, 1200.00, '2024-07-05'),
-- Outros clientes com menos vendas
(11, 2, 2, 500.00, '2024-06-15'),
(11, 3, 1, 450.00, '2024-07-10'),
(12, 6, 1, 300.00, '2024-06-20'),
(12, 7, 1, 350.00, '2024-07-15'),
(13, 8, 1, 600.00, '2024-06-22'),
(13, 9, 1, 400.00, '2024-07-20'),
(14, 2, 1, 250.00, '2024-06-25'),
(14, 3, 1, 450.00, '2024-07-25'),
(15, 6, 1, 300.00, '2024-06-28'),
(15, 15, 1, 450.00, '2024-07-28');

-- Inserir Devoluções (alguns produtos têm mais devoluções)
INSERT INTO Devolucoes (venda_id, produto_id, quantidade_devolvida, motivo, data_devolucao) VALUES
-- Webcam tem alta taxa de devolução (produto 6)
(33, 6, 1, 'Defeito de fabricação', '2024-06-22'),
(39, 6, 1, 'Não atendeu expectativas', '2024-06-30'),
(43, 6, 1, 'Produto com defeito', '2024-07-02'),
-- Headset com algumas devoluções (produto 7)
(9, 7, 1, 'Áudio com problemas', '2024-07-07'),
(23, 7, 1, 'Desconfortável', '2024-06-25'),
(34, 7, 1, 'Defeito no microfone', '2024-07-17'),
-- Mouse com poucas devoluções (produto 2)
(22, 2, 1, 'Clique duplo involuntário', '2024-07-20'),
(31, 2, 1, 'Sensor com problema', '2024-07-12'),
-- Teclado com algumas devoluções (produto 3)
(19, 3, 1, 'Teclas falhando', '2024-07-14'),
(32, 3, 1, 'LED queimado', '2024-07-12'),
(38, 3, 1, 'Switch com defeito', '2024-07-27'),
-- Controle Xbox (produto 15)
(44, 15, 1, 'Botão travando', '2024-07-30');
