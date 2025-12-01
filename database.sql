
-- CREATE DATABASE cashflow_db;
-- USE cashflow_db;

CREATE TABLE tbl_transacoes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  descricao VARCHAR(100) NOT NULL,
  valor DECIMAL(10, 2) NOT NULL, -- DECIMAL é melhor que FLOAT para dinheiro
  tipo ENUM('entrada', 'saida') NOT NULL,
  data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Dados de teste
INSERT INTO tbl_transacoes (descricao, valor, tipo) VALUES 
('Salário Mensal', 2500.00, 'entrada'),
('Conta de Luz', 150.50, 'saida'),
('Supermercado', 400.00, 'saida');