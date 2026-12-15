USE manutencao_industrial;

-- 1. Inserir os 4 setores do Quadro 1
INSERT INTO setor (codigo, nome, galpao) VALUES
(1, 'Moagem', 'Galpão A'),
(2, 'Envase', 'Galpão B'),
(3, 'Rotulagem', 'Galpão B'),
(4, 'Laboratório', 'Galpão C');

-- 2. Inserir as 4 maquinas do Quadro 2
INSERT INTO maquina (codigo, nome, ano_compra, setor_codigo) VALUES
(1, 'Moinho de frutas', 2018, 1),
(2, 'Envasadora automática', 2020, 2),
(3, 'Rotuladora', 2021, 3),
(4, 'Esteira transportadora', 2015, 2);

-- 3. Inserir as 4 manutencoes do Quadro 3
INSERT INTO manutencao (numero, data_manutencao, tipo, custo, maquina_codigo) VALUES
(1, '2026-10-05', 'Preventiva', 350.00, 1),
(2, '2026-10-12', 'Corretiva', 1200.00, 2),
(3, '2026-10-20', 'Preventiva', 280.00, 3),
(4, '2026-11-03', 'Corretiva', 90.00, 1);

-- 4. Mostrar todos os setores em ordem alfabetica do nome
SELECT * FROM setor ORDER BY nome;

-- 5. Mostrar o nome e o ano de compra das maquinas do setor 2
SELECT nome, ano_compra FROM maquina WHERE setor_codigo = 2;

-- 6. Mostrar o numero, a data e o custo das manutencoes do tipo Corretiva
SELECT numero, data_manutencao, custo FROM manutencao WHERE tipo = 'Corretiva';

-- 7. O setor 3 mudou para o Galpao C
UPDATE setor SET galpao = 'Galpão C' WHERE codigo = 3;

-- 8. O ano de compra correto da maquina 1 e 2019
UPDATE maquina SET ano_compra = 2019 WHERE codigo = 1;

-- 9. O custo correto da manutencao 2 e R$ 1.350,00
UPDATE manutencao SET custo = 1350.00 WHERE numero = 2;

-- 10. Apagar a manutencao 4, lancada por engano
DELETE FROM manutencao WHERE numero = 4;

-- 11. Apagar a maquina 4, que foi vendida
DELETE FROM maquina WHERE codigo = 4;

-- 12. Apagar o setor 4, que foi desativado
DELETE FROM setor WHERE codigo = 4;

-- 13. Conferencia: SELECT * de cada uma das tres tabelas
SELECT * FROM setor;
SELECT * FROM maquina;
SELECT * FROM manutencao;
