-- =====================================================================
-- Base de Dados para uma Livraria Online
-- Ficheiro 02: inserção de dados de teste
--
-- Correr DEPOIS do ficheiro 01_CriarTabelas.sql
-- Os dados são fictícios (moradas, NIF, contactos, ISBN...), só para teste.
-- Os IDs são indicados à mão para ser fácil ver as ligações entre tabelas.
-- =====================================================================

USE livraria_online;


-- =====================================================================
-- 1. LIVROS
-- =====================================================================

INSERT INTO Editora (id_editora, designacao, morada, codigo_postal, localidade, pais)
VALUES (1, 'Porto Editora', 'Rua da Restauração, 365', '4099-023', 'Porto', 'Portugal'),
       (2, 'Leya', 'Rua Cidade de Córdova, 2', '2610-038', 'Alfragide', 'Portugal'),
       (3, 'Bertrand Editora', 'Rua Anchieta, 29', '1249-060', 'Lisboa', 'Portugal'),
       (4, 'Editorial Presença', 'Estrada das Palmeiras, 59', '2730-132', 'Barcarena', 'Portugal'),
       (5, 'Assírio & Alvim', 'Rua Passos Manuel, 67', '1150-258', 'Lisboa', 'Portugal');

INSERT INTO ContactoEditora (id_contacto, tipo_contacto, valor_contacto, id_editora)
VALUES (1, 'Telefone', '226088300', 1),
       (2, 'Email', 'geral@portoeditora.exemplo.pt', 1),
       (3, 'Telefone', '214272200', 2),
       (4, 'Email', 'info@bertrand.exemplo.pt', 3),
       (5, 'Telefone', '214347000', 4),
       (6, 'Email', 'editora@assirio.exemplo.pt', 5);

INSERT INTO Autor (id_autor, nome)
VALUES (1, 'José Saramago'),
       (2, 'Eça de Queirós'),
       (3, 'Fernando Pessoa'),
       (4, 'Sophia de Mello Breyner Andresen'),
       (5, 'Valter Hugo Mãe');

INSERT INTO Genero (id_genero, designacao)
VALUES (1, 'Romance'),
       (2, 'Poesia'),
       (3, 'Clássico'),
       (4, 'Contos'),
       (5, 'Infantojuvenil'),
       (6, 'Ficção Contemporânea');

-- Cada formato de um livro é um registo diferente (tem ISBN próprio):
--   1 a 6   -> livros físicos
--   7 a 11  -> eBooks
--   12 a 16 -> audiolivros
INSERT INTO Livro (id_livro, titulo, sinopse, imagem_capa, data_publicacao, isbn, edicao, faixa_etaria, preco_sem_iva, idioma, id_editora)
VALUES (1, 'Memorial do Convento', 'A construção do Convento de Mafra no tempo de D. João V, contada através da história de amor de Baltasar e Blimunda.', 'capas/memorial_convento.jpg', '1982-10-01', '978-972-0-00001-1', '45.ª edição', '16+', 17.90, 'Português', 1),
       (2, 'Os Maias', 'A decadência de uma família da alta sociedade lisboeta no século XIX, através de três gerações dos Maias.', 'capas/os_maias.jpg', '1888-06-01', '978-972-0-00002-8', 'Edição especial', '14+', 24.90, 'Português', 1),
       (3, 'Mensagem', 'O único livro de poemas em português publicado por Fernando Pessoa em vida, dedicado à história de Portugal.', 'capas/mensagem.jpg', '1934-12-01', '978-972-0-00003-5', '12.ª edição', '12+', 9.90, 'Português', 5),
       (4, 'Ensaio sobre a Cegueira', 'Uma epidemia de cegueira branca espalha-se por uma cidade e põe à prova a humanidade das pessoas.', 'capas/ensaio_cegueira.jpg', '1995-10-01', '978-972-0-00004-2', '30.ª edição', '16+', 18.50, 'Português', 1),
       (5, 'A Menina do Mar', 'A amizade entre um rapaz que vive numa casa junto à praia e uma menina que vive no fundo do mar.', 'capas/menina_mar.jpg', '1958-01-01', '978-972-0-00005-9', '60.ª edição', '6+', 12.90, 'Português', 4),
       (6, 'O Remorso de Baltazar Serapião', 'Uma história passada na Idade Média, escrita numa linguagem muito própria, sobre o ciúme e a violência.', 'capas/remorso_baltazar.jpg', '2006-05-01', '978-972-0-00006-6', '8.ª edição', '18+', 16.60, 'Português', 3),
       (7, 'Memorial do Convento', 'A construção do Convento de Mafra no tempo de D. João V, contada através da história de amor de Baltasar e Blimunda.', 'capas/memorial_convento.jpg', '2012-03-01', '978-972-0-10001-8', 'Edição digital', '16+', 9.99, 'Português', 1),
       (8, 'Os Maias', 'A decadência de uma família da alta sociedade lisboeta no século XIX, através de três gerações dos Maias.', 'capas/os_maias.jpg', '2013-01-15', '978-972-0-10002-5', 'Edição digital', '14+', 7.99, 'Português', 1),
       (9, 'Livro do Desassossego', 'Fragmentos do diário de Bernardo Soares, ajudante de guarda-livros em Lisboa, cheios de reflexões sobre a vida.', 'capas/desassossego.jpg', '2014-11-30', '978-972-0-10003-2', 'Edição digital', '16+', 11.99, 'Português', 5),
       (10, 'A Máquina de Fazer Espanhóis', 'Um homem viúvo, já com oitenta e quatro anos, vai viver para um lar e encontra lá novas amizades.', 'capas/maquina_espanhois.jpg', '2016-04-20', '978-972-0-10004-9', 'Edição digital', '16+', 8.99, 'Português', 3),
       (11, 'Antologia de Contos Portugueses', 'Seleção de contos de dois grandes autores portugueses, ideal para conhecer a literatura nacional.', 'capas/antologia_contos.jpg', '2020-09-10', '978-972-0-10005-6', '1.ª edição digital', '12+', 6.99, 'Português', 2),
       (12, 'Ensaio sobre a Cegueira', 'Uma epidemia de cegueira branca espalha-se por uma cidade e põe à prova a humanidade das pessoas.', 'capas/ensaio_cegueira.jpg', '2019-02-01', '978-972-0-20001-5', 'Audiolivro', '16+', 14.99, 'Português', 1),
       (13, 'Mensagem', 'O único livro de poemas em português publicado por Fernando Pessoa em vida, dedicado à história de Portugal.', 'capas/mensagem.jpg', '2018-06-10', '978-972-0-20002-2', 'Audiolivro', '12+', 7.99, 'Português', 5),
       (14, 'A Menina do Mar', 'A amizade entre um rapaz que vive numa casa junto à praia e uma menina que vive no fundo do mar.', 'capas/menina_mar.jpg', '2017-05-05', '978-972-0-20003-9', 'Audiolivro', '6+', 6.99, 'Português', 4),
       (15, 'O Primo Basílio', 'Luísa, casada com Jorge, deixa-se envolver pelo primo Basílio, e uma criada descobre o segredo.', 'capas/primo_basilio.jpg', '2020-01-20', '978-972-0-20004-6', 'Audiolivro', '16+', 12.99, 'Português', 2),
       (16, 'Os Maias', 'A decadência de uma família da alta sociedade lisboeta no século XIX, através de três gerações dos Maias.', 'capas/os_maias.jpg', '2021-03-01', '978-972-0-20005-3', 'Audiolivro', '14+', 15.99, 'Português', 1);

INSERT INTO LivroFisico (id_livro, numero_paginas, tipo_capa, stock)
VALUES (1, 456, 'Capa mole', 25),
       (2, 712, 'Capa dura', 12),
       (3, 104, 'Capa mole', 40),
       (4, 312, 'Capa mole', 18),
       (5, 48, 'Capa dura', 30),
       (6, 192, 'Capa mole', 7);

INSERT INTO Ebook (id_livro, numero_paginas, formato_ficheiro)
VALUES (7, 456, 'EPUB'),
       (8, 712, 'EPUB'),
       (9, 520, 'PDF'),
       (10, 256, 'EPUB'),
       (11, 180, 'EPUB');

INSERT INTO Audiolivro (id_livro, duracao_minutos, narrador)
VALUES (12, 720, 'Diogo Infante'),
       (13, 95, 'Maria do Céu Guerra'),
       (14, 40, 'Rita Blanco'),
       (15, 610, 'Ricardo Pereira'),
       (16, 1320, 'Diogo Infante');

-- O livro 11 (Antologia) tem dois autores: Eça de Queirós e Sophia
INSERT INTO Escreve (id_autor, id_livro)
VALUES (1, 1), (2, 2), (3, 3), (1, 4), (4, 5), (5, 6),
       (1, 7), (2, 8), (3, 9), (5, 10), (2, 11), (4, 11),
       (1, 12), (3, 13), (4, 14), (2, 15), (2, 16);

INSERT INTO Pertence (id_livro, id_genero)
VALUES (1, 1), (1, 3), (2, 1), (2, 3), (3, 2), (3, 3), (4, 1), (4, 6),
       (5, 4), (5, 5), (6, 1), (6, 6), (7, 1), (7, 3), (8, 1), (8, 3),
       (9, 3), (10, 1), (10, 6), (11, 4), (12, 1), (12, 6), (13, 2),
       (14, 4), (14, 5), (15, 1), (15, 3), (16, 1), (16, 3);


-- =====================================================================
-- 2. PLANOS DE SUBSCRIÇÃO
-- (os livros de cada plano respeitam o tipo de conteúdo do plano)
-- =====================================================================

INSERT INTO PlanoSubscricao (id_plano, designacao, periodicidade, valor, duracao_dias, tipo_conteudo)
VALUES (1, 'Leitor Mensal', 'Mensal', 7.99, 30, 'eBooks'),
       (2, 'Leitor Anual', 'Anual', 79.90, 365, 'eBooks'),
       (3, 'Ouvinte Mensal', 'Mensal', 8.99, 30, 'Audiolivros'),
       (4, 'Premium Mensal', 'Mensal', 12.99, 30, 'Ambos'),
       (5, 'Premium Anual', 'Anual', 129.90, 365, 'Ambos');

-- Planos 1, 2, 4 e 5 dão acesso a eBooks
INSERT INTO ContemEbook (id_plano, id_livro)
VALUES (1, 7), (1, 8), (1, 11),
       (2, 7), (2, 8), (2, 9), (2, 10), (2, 11),
       (4, 7), (4, 9), (4, 11),
       (5, 7), (5, 8), (5, 9), (5, 10), (5, 11);

-- Planos 3, 4 e 5 dão acesso a audiolivros
INSERT INTO ContemAudiolivro (id_plano, id_livro)
VALUES (3, 13), (3, 14), (3, 15),
       (4, 12), (4, 13), (4, 14),
       (5, 12), (5, 13), (5, 14), (5, 15), (5, 16);


-- =====================================================================
-- 3. CLIENTES
-- =====================================================================

INSERT INTO Cliente (id_cliente, nome, nif, morada, codigo_postal, localidade, pais, data_nascimento, metodo_pagamento)
VALUES (1, 'Ana Rodrigues', '245678901', 'Rua do Comércio, 12', '8500-511', 'Portimão', 'Portugal', '1995-04-12', 'MBWAY'),
       (2, 'Bruno Martins', '256789012', 'Avenida 5 de Outubro, 45', '8000-076', 'Faro', 'Portugal', '1988-09-30', 'VISA'),
       (3, 'Carla Sousa', '267890123', 'Rua Direita, 8', '8600-315', 'Lagos', 'Portugal', '2001-01-22', 'Transferência Bancária'),
       (4, 'Diogo Ferreira', '278901234', 'Rua de Santa Catarina, 210', '4000-442', 'Porto', 'Portugal', '1979-06-05', 'VISA'),
       (5, 'Eva Costa', '289012345', 'Avenida da Liberdade, 150', '1250-146', 'Lisboa', 'Portugal', '1992-11-17', 'MBWAY'),
       (6, 'Filipe Neves', '290123456', 'Rua Infante D. Henrique, 3', '8200-133', 'Albufeira', 'Portugal', '1985-02-28', 'VISA');

INSERT INTO ContactoCliente (id_contacto, tipo_contacto, valor_contacto, id_cliente)
VALUES (1, 'Telemóvel', '912345678', 1),
       (2, 'Email', 'ana.rodrigues@exemplo.pt', 1),
       (3, 'Telemóvel', '923456789', 2),
       (4, 'Email', 'bruno.martins@exemplo.pt', 2),
       (5, 'Email', 'carla.sousa@exemplo.pt', 3),
       (6, 'Telefone', '225123456', 4),
       (7, 'Email', 'diogo.ferreira@exemplo.pt', 4),
       (8, 'Telemóvel', '934567890', 5),
       (9, 'Telemóvel', '965432198', 6);

INSERT INTO Prefere (id_cliente, id_genero)
VALUES (1, 1), (1, 3), (2, 3), (3, 4), (3, 5), (4, 6), (5, 2), (6, 1), (6, 6);

-- Estados de acordo com as datas (hoje = dezembro de 2026)
-- A subscrição 4 tem valor pago diferente do valor do plano (promoção de 10%)
INSERT INTO Subscricao (id_subscricao, data_subscricao, valor_pago, estado, data_fim, id_cliente, id_plano)
VALUES (1, '2025-01-10', 79.90, 'Expirada', '2026-01-10', 3, 2),
       (2, '2025-06-01', 7.99, 'Expirada', '2025-07-01', 1, 1),
       (3, '2025-09-15', 8.99, 'Cancelada', '2025-10-15', 6, 3),
       (4, '2026-02-20', 116.91, 'Ativa', '2027-02-20', 5, 5),
       (5, '2026-10-01', 7.99, 'Expirada', '2026-10-31', 2, 1),
       (6, '2026-11-15', 12.99, 'Ativa', '2026-12-15', 1, 4),
       (7, '2026-11-28', 8.99, 'Ativa', '2026-12-28', 4, 3);

-- Cada cliente avalia cada livro no máximo uma vez
-- (os clientes avaliam livros que compraram - ver vendas)
INSERT INTO Avaliacao (id_avaliacao, classificacao, comentario, data_avaliacao, id_cliente, id_livro)
VALUES (1, 5, 'Uma obra-prima. A história de Baltasar e Blimunda ficou-me na memória.', '2025-04-02', 1, 1),
       (2, 4, 'Edição com boa qualidade. A leitura é longa mas vale a pena.', '2025-07-20', 2, 2),
       (3, 5, 'A minha filha adorou ouvir esta história antes de dormir.', '2025-12-01', 3, 14),
       (4, 3, 'Boa narração, mas é um livro duro de ouvir.', '2026-02-10', 4, 12),
       (5, 5, 'Poemas lindíssimos, um clássico que todos devem ler.', '2026-03-30', 5, 3),
       (6, 4, 'Prático ter o eBook para ler no telemóvel.', '2025-04-10', 1, 7),
       (7, 2, NULL, '2026-11-20', 6, 10);


-- =====================================================================
-- 4. COLABORADORES
-- =====================================================================

INSERT INTO Instalacao (id_instalacao, designacao, tipo, localidade)
VALUES (1, 'Sede de Lisboa', 'Sede', 'Lisboa'),
       (2, 'Escritório do Porto', 'Escritório', 'Porto'),
       (3, 'Escritório de Faro', 'Escritório', 'Faro');

INSERT INTO Colaborador (id_colaborador, nome, morada, codigo_postal, localidade, pais, id_instalacao)
VALUES (1, 'Marta Lopes', 'Rua Augusta, 100', '1100-053', 'Lisboa', 'Portugal', 1),
       (2, 'Rui Almeida', 'Avenida de Roma, 22', '1000-264', 'Lisboa', 'Portugal', 1),
       (3, 'Sofia Pinto', 'Rua das Flores, 15', '4050-265', 'Porto', 'Portugal', 2),
       (4, 'Tiago Gomes', 'Rua de Cedofeita, 80', '4050-174', 'Porto', 'Portugal', 2),
       (5, 'Inês Cardoso', 'Rua de Santo António, 40', '8000-283', 'Faro', 'Portugal', 3),
       (6, 'Hugo Batista', 'Rua Conselheiro Bivar, 9', '8000-255', 'Faro', 'Portugal', 3);

INSERT INTO ContactoColaborador (id_contacto, tipo_contacto, valor_contacto, id_colaborador)
VALUES (1, 'Email', 'marta.lopes@livraria.exemplo.pt', 1),
       (2, 'Telemóvel', '917000001', 1),
       (3, 'Email', 'rui.almeida@livraria.exemplo.pt', 2),
       (4, 'Email', 'sofia.pinto@livraria.exemplo.pt', 3),
       (5, 'Telefone', '223000004', 4),
       (6, 'Email', 'ines.cardoso@livraria.exemplo.pt', 5),
       (7, 'Telemóvel', '917000006', 6);

INSERT INTO CategoriaProfissional (id_categoria, designacao, salario)
VALUES (1, 'Administrador', 3200.00),
       (2, 'Administrativo', 1100.00),
       (3, 'Apoio Logístico', 1000.00),
       (4, 'Suporte ao Cliente', 1050.00),
       (5, 'Programador', 1800.00),
       (6, 'Marketer', 1400.00);

-- data_saida vazia (NULL) = categoria atual
-- A Sofia (3) e a Inês (5) já mudaram de categoria
INSERT INTO HistoricoCategoria (id_historico, data_ingresso, data_saida, id_colaborador, id_categoria)
VALUES (1, '2019-03-01', NULL, 1, 1),
       (2, '2021-09-01', NULL, 2, 5),
       (3, '2020-02-01', '2023-12-31', 3, 2),
       (4, '2024-01-01', NULL, 3, 4),
       (5, '2022-05-16', NULL, 4, 3),
       (6, '2023-01-09', '2025-06-30', 5, 3),
       (7, '2025-07-01', NULL, 5, 6),
       (8, '2024-03-01', NULL, 6, 3);


-- =====================================================================
-- 5. VENDAS
-- =====================================================================

-- Vendas espalhadas por vários meses de 2025 e 2026
-- As vendas 4 e 7 só têm livros digitais, por isso não têm entrega
INSERT INTO Venda (id_venda, data_venda, id_cliente)
VALUES (1, '2025-03-14 10:22:00', 1),
       (2, '2025-07-02 18:45:00', 2),
       (3, '2025-11-20 21:10:00', 3),
       (4, '2026-01-08 09:30:00', 4),
       (5, '2026-03-15 15:05:00', 5),
       (6, '2026-09-30 11:40:00', 1),
       (7, '2026-11-11 22:15:00', 6),
       (8, '2026-12-02 16:20:00', 2);

-- Livros digitais (7 a 16) têm sempre quantidade 1
-- O valor_unitario é o preço no momento da venda (pode ser diferente do preço atual)
-- O desconto está em percentagem
INSERT INTO DetalheVenda (id_detalhe, quantidade, valor_unitario, desconto, id_venda, id_livro)
VALUES (1, 1, 16.90, 0, 1, 1),
       (2, 1, 9.99, 0, 1, 7),
       (3, 2, 22.50, 10, 2, 2),
       (4, 1, 12.90, 0, 3, 5),
       (5, 1, 6.99, 0, 3, 14),
       (6, 1, 11.99, 0, 4, 9),
       (7, 1, 14.99, 0, 4, 12),
       (8, 1, 9.90, 5, 5, 3),
       (9, 1, 18.50, 0, 6, 4),
       (10, 1, 16.60, 0, 6, 6),
       (11, 1, 8.99, 20, 7, 10),
       (12, 1, 15.99, 20, 7, 16),
       (13, 1, 16.60, 0, 8, 6);

-- Só as vendas com livros físicos (1, 2, 3, 5, 6 e 8) têm entrega
-- Os colaboradores das entregas são do Apoio Logístico na data da venda
-- A venda 8 ainda está em preparação (sem código de acompanhamento)
INSERT INTO Entrega (id_entrega, metodo_entrega, codigo_rastreio, data_prevista, estado_entrega, id_venda, id_colaborador)
VALUES (1, 'CTT', 'RR100000001PT', '2025-03-17', 'Entregue', 1, 5),
       (2, 'DHL', 'JD0140000000000002', '2025-07-04', 'Entregue', 2, 4),
       (3, 'CTT', 'RR100000003PT', '2025-11-24', 'Entregue', 3, 6),
       (4, 'CTT', 'RR100000004PT', '2026-03-18', 'Entregue', 5, 6),
       (5, 'DHL', 'JD0140000000000005', '2026-10-02', 'Enviada', 6, 4),
       (6, 'CTT', NULL, '2026-12-05', 'Em preparação', 8, 6);


-- =====================================================================
-- Confirmar: número de registos em algumas tabelas
-- =====================================================================
SELECT COUNT(*) AS livros FROM Livro;
SELECT COUNT(*) AS clientes FROM Cliente;
SELECT COUNT(*) AS vendas FROM Venda;
