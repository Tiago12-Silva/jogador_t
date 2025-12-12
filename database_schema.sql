-- Script SQL para criação das tabelas do sistema Team Manager
-- Execute este script no MySQL antes de iniciar a aplicação

CREATE DATABASE IF NOT EXISTS futeboldb;
USE futeboldb;

-- Tabela: clube_anterior
CREATE TABLE IF NOT EXISTS clube_anterior (
    id_clube INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    pais VARCHAR(100),
    ano_inicio VARCHAR(4),
    ano_fim VARCHAR(4),
    conquistas VARCHAR(200)
);

-- Tabela: time
CREATE TABLE IF NOT EXISTS time (
    id_time INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cidade VARCHAR(100),
    fundacao VARCHAR(50),
    estadio VARCHAR(100),
    titulos VARCHAR(500)
);

-- Tabela: jogador
CREATE TABLE IF NOT EXISTS jogador (
    id_jogador INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    idade INT NOT NULL,
    nacionalidade VARCHAR(50),
    altura DOUBLE,
    peso DOUBLE,
    num_camisa INT,
    posicao VARCHAR(50),
    id_time_atual INT,
    id_clube_anterior INT,
    FOREIGN KEY (id_time_atual) REFERENCES time(id_time) ON DELETE SET NULL,
    FOREIGN KEY (id_clube_anterior) REFERENCES clube_anterior(id_clube) ON DELETE SET NULL
);

-- Inserir dados de exemplo para Clubes Anteriores
INSERT INTO clube_anterior (nome, pais, ano_inicio, ano_fim, conquistas) VALUES
('Santos FC', 'Brasil', '2010', '2013', 'Campeonato Paulista 2011, Copa Libertadores 2011'),
('Barcelona', 'Espanha', '2013', '2017', 'La Liga 2015, Champions League 2015'),
('Real Madrid', 'Espanha', '2015', '2018', 'La Liga 2017, Champions League 2016, 2017, 2018'),
('Manchester United', 'Inglaterra', '2012', '2015', 'Premier League 2013'),
('Bayern Munich', 'Alemanha', '2014', '2019', 'Bundesliga 2015, 2016, 2017, 2018, 2019');

-- Inserir dados de exemplo para Times
INSERT INTO time (nome, cidade, fundacao, estadio, titulos) VALUES
('Flamengo', 'Rio de Janeiro', '1895', 'Maracanã', 'Brasileirão 2019, 2020, Copa Libertadores 2019, 2022'),
('Palmeiras', 'São Paulo', '1914', 'Allianz Parque', 'Brasileirão 2018, 2022, Copa Libertadores 2020, 2021'),
('Corinthians', 'São Paulo', '1910', 'Neo Química Arena', 'Brasileirão 2015, 2017, Mundial de Clubes 2012'),
('São Paulo FC', 'São Paulo', '1930', 'Morumbi', 'Brasileirão 2006, 2007, 2008, Copa Libertadores 2005'),
('Atlético Mineiro', 'Belo Horizonte', '1908', 'Mineirão', 'Brasileirão 2021, Copa Libertadores 2013');

-- Inserir dados de exemplo para Jogadores
INSERT INTO jogador (nome, idade, nacionalidade, altura, peso, num_camisa, posicao, id_time_atual, id_clube_anterior) VALUES
('Gabriel Barbosa', 27, 'Brasil', 1.78, 73.0, 9, 'Atacante', 1, 1),
('Raphael Veiga', 28, 'Brasil', 1.77, 72.0, 23, 'Meia', 2, 2),
('Yuri Alberto', 23, 'Brasil', 1.83, 78.0, 9, 'Atacante', 3, 3),
('Lucas Moura', 31, 'Brasil', 1.72, 68.0, 7, 'Meia', 4, 4),
('Hulk', 37, 'Brasil', 1.80, 85.0, 7, 'Atacante', 5, 5);

SELECT 'Banco de dados criado com sucesso!' AS status;
