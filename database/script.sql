-- Script de criação do banco - Papelaria (SQLite)
-- O app executa este mesmo script automaticamente na primeira abertura
-- (ver lib/database/app_database.dart).

CREATE TABLE IF NOT EXISTS produto (
  id        INTEGER PRIMARY KEY AUTOINCREMENT,
  nome      TEXT    NOT NULL,
  categoria TEXT    NOT NULL,
  preco     REAL    NOT NULL CHECK (preco >= 0)
);

INSERT INTO produto (nome, categoria, preco) VALUES
  ('Caderno universitário 10 matérias', 'Cadernos', 24.90),
  ('Caneta esferográfica azul', 'Escrita', 2.50),
  ('Lápis grafite HB', 'Escrita', 1.80),
  ('Borracha branca', 'Escrita', 1.50),
  ('Papel sulfite A4 (500 folhas)', 'Papéis', 32.00),
  ('Tesoura sem ponta', 'Acessórios', 7.90);
