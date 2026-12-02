CREATE DATABASE clinica_veterinaria;
USE clinica_veterinaria;

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(15) NOT NULL,
    email VARCHAR(150) NULL,
    data_cad TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE animais (
    id_animal INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    nome VARCHAR(50) NOT NULL,
    especie VARCHAR(20) NOT NULL,
    raca VARCHAR(30) NULL,
    data_nasc YEAR NULL,
    data_cad TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente) ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE consultas (
    id_consulta INT AUTO_INCREMENT PRIMARY KEY,
    id_animal INT NOT NULL,
    data_consulta DATE NOT NULL,
    descricao VARCHAR(250) NOT NULL,
    data_cad TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_animal) REFERENCES animais(id_animal) ON DELETE CASCADE ON UPDATE CASCADE
);

-- Clientes (5 registros individuais)
INSERT INTO clientes (nome, telefone, email) VALUES ('Ana Silva', '19999990001', 'ana.silva@email.com');
INSERT INTO clientes (nome, telefone, email) VALUES ('Bruno Souza', '19999990002', 'bruno.souza@email.com');
INSERT INTO clientes (nome, telefone, email) VALUES ('Carla Dias', '19999990003', NULL);
INSERT INTO clientes (nome, telefone, email) VALUES ('Diego Oliveira', '19999990004', 'diego.oliva@email.com');
INSERT INTO clientes (nome, telefone, email) VALUES ('Elena Lima', '19999990005', 'elena.lima@email.com');

-- Animais (8 registros individuais)
INSERT INTO animais (id_cliente, nome, especie, raca, data_nasc) VALUES (1, 'Rex', 'Cão', 'Labrador', 2020);
INSERT INTO animais (id_cliente, nome, especie, raca, data_nasc) VALUES (1, 'Mimi', 'Gato', 'Siamês', 2021);
INSERT INTO animais (id_cliente, nome, especie, raca, data_nasc) VALUES (2, 'Thor', 'Cão', 'Bulldog', 2019);
INSERT INTO animais (id_cliente, nome, especie, raca, data_nasc) VALUES (3, 'Bob', 'Cão', 'Poodle', 2022);
INSERT INTO animais (id_cliente, nome, especie, raca, data_nasc) VALUES (3, 'Luna', 'Gato', 'Persa', 2021);
INSERT INTO animais (id_cliente, nome, especie, raca, data_nasc) VALUES (4, 'Mel', 'Cão', 'Vira-Lata', 2018);
INSERT INTO animais (id_cliente, nome, especie, raca, data_nasc) VALUES (5, 'Pipoca', 'Coelho', 'Angorá', 2023);
INSERT INTO animais (id_cliente, nome, especie, raca, data_nasc) VALUES (5, 'Max', 'Cão', 'Golden Retriever', 2020);

-- Consultas (10 registros individuais)
INSERT INTO consultas (id_animal, data_consulta, descricao) VALUES (1, '2026-03-01', 'Vacinação de rotina V10');
INSERT INTO consultas (id_animal, data_consulta, descricao) VALUES (2, '2026-03-02', 'Limpeza de tártaro');
INSERT INTO consultas (id_animal, data_consulta, descricao) VALUES (3, '2026-03-05', 'Exame de sangue preventivo');
INSERT INTO consultas (id_animal, data_consulta, descricao) VALUES (4, '2026-03-10', 'Consulta ortopédica para pata traseira');
INSERT INTO consultas (id_animal, data_consulta, descricao) VALUES (5, '2026-03-12', 'Check-up geral de rotina');
INSERT INTO consultas (id_animal, data_consulta, descricao) VALUES (6, '2026-03-15', 'Tratamento de otite');
INSERT INTO consultas (id_animal, data_consulta, descricao) VALUES (7, '2026-03-18', 'Corte de dentes e avaliação geral');
INSERT INTO consultas (id_animal, data_consulta, descricao) VALUES (8, '2026-03-20', 'Consulta dermatológica');
INSERT INTO consultas (id_animal, data_consulta, descricao) VALUES (1, '2026-03-22', 'Retorno para avaliação pós-vacina');
INSERT INTO consultas (id_animal, data_consulta, descricao) VALUES (3, '2026-03-25', 'Avaliação de medicação e exames');

-- Liste todos os animais com o nome do seu dono
SELECT animais.nome AS animal, clientes.nome AS dono
FROM animais 
JOIN clientes USING (id_cliente);

-- Listar todas as consultas ordenando por data de realização
SELECT * FROM consultas 
ORDER BY data_consulta ASC;
