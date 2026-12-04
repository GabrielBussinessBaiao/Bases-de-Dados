-- =====================================================================
-- Base de Dados para uma Livraria Online
-- Bases de Dados I - CTeSP Sistemas e Tecnologias de Informação (Portimão)
-- Gabriel Baião (a98955) · Gabriel Costa (a98957) · Afonso Rosa (a98966)
--
-- Ficheiro 01: criação da base de dados e das 26 tabelas
-- (de acordo com o diagrama de classes e o modelo relacional)
--
-- Regras usadas em todas as chaves estrangeiras:
--   ON UPDATE CASCADE  -> se uma chave primária mudar, as FK são atualizadas
--   ON DELETE RESTRICT -> não deixa apagar registos que ainda são usados
--   ON DELETE CASCADE  -> só nas tabelas que dependem totalmente de outra
--                         (contactos, formatos do livro e tabelas de ligação)
-- =====================================================================

-- Apaga a base de dados se já existir (para se poder correr o script de novo)
DROP DATABASE IF EXISTS livraria_online;

CREATE DATABASE IF NOT EXISTS livraria_online;

USE livraria_online;


-- =====================================================================
-- 1. LIVROS
-- =====================================================================

CREATE TABLE Editora (
    id_editora      INT NOT NULL AUTO_INCREMENT,
    designacao      VARCHAR(150) NOT NULL UNIQUE,
    morada          VARCHAR(255) NOT NULL,
    codigo_postal   VARCHAR(20) NOT NULL,
    localidade      VARCHAR(100) NOT NULL,
    pais            VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_editora)
);

CREATE TABLE ContactoEditora (
    id_contacto     INT NOT NULL AUTO_INCREMENT,
    tipo_contacto   VARCHAR(20) NOT NULL CHECK (tipo_contacto IN ('Telefone', 'Telemóvel', 'Email')),
    valor_contacto  VARCHAR(150) NOT NULL,
    id_editora      INT NOT NULL,
    PRIMARY KEY (id_contacto),
    CONSTRAINT fk_contactoeditora_editora
        FOREIGN KEY (id_editora)
        REFERENCES Editora(id_editora)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Autor (
    id_autor        INT NOT NULL AUTO_INCREMENT,
    nome            VARCHAR(150) NOT NULL,
    PRIMARY KEY (id_autor)
);

CREATE TABLE Genero (
    id_genero       INT NOT NULL AUTO_INCREMENT,
    designacao      VARCHAR(100) NOT NULL UNIQUE,
    PRIMARY KEY (id_genero)
);

CREATE TABLE Livro (
    id_livro        INT NOT NULL AUTO_INCREMENT,
    titulo          VARCHAR(255) NOT NULL,
    sinopse         TEXT,
    imagem_capa     VARCHAR(255),                 -- caminho/nome do ficheiro da imagem
    data_publicacao DATE NOT NULL,
    isbn            VARCHAR(50) NOT NULL UNIQUE,
    edicao          VARCHAR(50),
    faixa_etaria    VARCHAR(50),
    preco_sem_iva   DECIMAL(10,2) NOT NULL CHECK (preco_sem_iva >= 0),
    idioma          VARCHAR(50) NOT NULL,
    id_editora      INT NOT NULL,
    PRIMARY KEY (id_livro),
    CONSTRAINT fk_livro_editora
        FOREIGN KEY (id_editora)
        REFERENCES Editora(id_editora)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- Subclasses do Livro (generalização): usam o id_livro do Livro como chave

CREATE TABLE LivroFisico (
    id_livro        INT NOT NULL,
    numero_paginas  INT NOT NULL CHECK (numero_paginas > 0),
    tipo_capa       VARCHAR(30) NOT NULL CHECK (tipo_capa IN ('Capa mole', 'Capa dura')),
    stock           INT NOT NULL DEFAULT 0 CHECK (stock >= 0),   -- o stock nunca pode ser negativo
    PRIMARY KEY (id_livro),
    CONSTRAINT fk_livrofisico_livro
        FOREIGN KEY (id_livro)
        REFERENCES Livro(id_livro)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Ebook (
    id_livro         INT NOT NULL,
    numero_paginas   INT NOT NULL CHECK (numero_paginas > 0),
    formato_ficheiro VARCHAR(20) NOT NULL,        -- ex.: EPUB, PDF
    PRIMARY KEY (id_livro),
    CONSTRAINT fk_ebook_livro
        FOREIGN KEY (id_livro)
        REFERENCES Livro(id_livro)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Audiolivro (
    id_livro         INT NOT NULL,
    duracao_minutos  INT NOT NULL CHECK (duracao_minutos > 0),
    narrador         VARCHAR(150),
    PRIMARY KEY (id_livro),
    CONSTRAINT fk_audiolivro_livro
        FOREIGN KEY (id_livro)
        REFERENCES Livro(id_livro)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- Associações muitos-para-muitos do Livro

CREATE TABLE Escreve (
    id_autor        INT NOT NULL,
    id_livro        INT NOT NULL,
    PRIMARY KEY (id_autor, id_livro),
    CONSTRAINT fk_escreve_autor
        FOREIGN KEY (id_autor)
        REFERENCES Autor(id_autor)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_escreve_livro
        FOREIGN KEY (id_livro)
        REFERENCES Livro(id_livro)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Pertence (
    id_livro        INT NOT NULL,
    id_genero       INT NOT NULL,
    PRIMARY KEY (id_livro, id_genero),
    CONSTRAINT fk_pertence_livro
        FOREIGN KEY (id_livro)
        REFERENCES Livro(id_livro)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_pertence_genero
        FOREIGN KEY (id_genero)
        REFERENCES Genero(id_genero)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);


-- =====================================================================
-- 2. PLANOS DE SUBSCRIÇÃO
-- =====================================================================

CREATE TABLE PlanoSubscricao (
    id_plano        INT NOT NULL AUTO_INCREMENT,
    designacao      VARCHAR(150) NOT NULL UNIQUE,
    periodicidade   VARCHAR(20) NOT NULL CHECK (periodicidade IN ('Mensal', 'Anual')),
    valor           DECIMAL(10,2) NOT NULL CHECK (valor >= 0),
    duracao_dias    INT NOT NULL CHECK (duracao_dias > 0),
    tipo_conteudo   VARCHAR(50) NOT NULL CHECK (tipo_conteudo IN ('eBooks', 'Audiolivros', 'Ambos')),
    PRIMARY KEY (id_plano)
);

-- As FK apontam para Ebook e Audiolivro (e não para Livro):
-- assim é impossível incluir um livro físico num plano.

CREATE TABLE ContemEbook (
    id_plano        INT NOT NULL,
    id_livro        INT NOT NULL,
    PRIMARY KEY (id_plano, id_livro),
    CONSTRAINT fk_contemebook_plano
        FOREIGN KEY (id_plano)
        REFERENCES PlanoSubscricao(id_plano)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_contemebook_ebook
        FOREIGN KEY (id_livro)
        REFERENCES Ebook(id_livro)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE ContemAudiolivro (
    id_plano        INT NOT NULL,
    id_livro        INT NOT NULL,
    PRIMARY KEY (id_plano, id_livro),
    CONSTRAINT fk_contemaudiolivro_plano
        FOREIGN KEY (id_plano)
        REFERENCES PlanoSubscricao(id_plano)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_contemaudiolivro_audiolivro
        FOREIGN KEY (id_livro)
        REFERENCES Audiolivro(id_livro)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);


-- =====================================================================
-- 3. CLIENTES
-- =====================================================================

CREATE TABLE Cliente (
    id_cliente       INT NOT NULL AUTO_INCREMENT,
    nome             VARCHAR(150) NOT NULL,
    nif              VARCHAR(9) NOT NULL UNIQUE,
    morada           VARCHAR(255) NOT NULL,
    codigo_postal    VARCHAR(20) NOT NULL,
    localidade       VARCHAR(100) NOT NULL,
    pais             VARCHAR(100) NOT NULL,
    data_nascimento  DATE NOT NULL,
    metodo_pagamento VARCHAR(30) NOT NULL CHECK (metodo_pagamento IN ('VISA', 'Transferência Bancária', 'MBWAY')),
    PRIMARY KEY (id_cliente)
);

CREATE TABLE ContactoCliente (
    id_contacto     INT NOT NULL AUTO_INCREMENT,
    tipo_contacto   VARCHAR(20) NOT NULL CHECK (tipo_contacto IN ('Telefone', 'Telemóvel', 'Email')),
    valor_contacto  VARCHAR(150) NOT NULL,
    id_cliente      INT NOT NULL,
    PRIMARY KEY (id_contacto),
    CONSTRAINT fk_contactocliente_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES Cliente(id_cliente)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Prefere (
    id_cliente      INT NOT NULL,
    id_genero       INT NOT NULL,
    PRIMARY KEY (id_cliente, id_genero),
    CONSTRAINT fk_prefere_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES Cliente(id_cliente)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_prefere_genero
        FOREIGN KEY (id_genero)
        REFERENCES Genero(id_genero)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Subscricao (
    id_subscricao   INT NOT NULL AUTO_INCREMENT,
    data_subscricao DATE NOT NULL,
    valor_pago      DECIMAL(10,2) NOT NULL CHECK (valor_pago >= 0),
    estado          VARCHAR(30) NOT NULL CHECK (estado IN ('Ativa', 'Cancelada', 'Expirada')),
    data_fim        DATE NOT NULL,
    id_cliente      INT NOT NULL,
    id_plano        INT NOT NULL,
    PRIMARY KEY (id_subscricao),
    CHECK (data_fim >= data_subscricao),
    CONSTRAINT fk_subscricao_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES Cliente(id_cliente)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_subscricao_plano
        FOREIGN KEY (id_plano)
        REFERENCES PlanoSubscricao(id_plano)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

CREATE TABLE Avaliacao (
    id_avaliacao    INT NOT NULL AUTO_INCREMENT,
    classificacao   INT NOT NULL CHECK (classificacao BETWEEN 0 AND 5),
    comentario      TEXT,
    data_avaliacao  DATE NOT NULL,
    id_cliente      INT NOT NULL,
    id_livro        INT NOT NULL,
    PRIMARY KEY (id_avaliacao),
    CONSTRAINT fk_avaliacao_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES Cliente(id_cliente)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_avaliacao_livro
        FOREIGN KEY (id_livro)
        REFERENCES Livro(id_livro)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- Cada cliente só pode avaliar cada livro uma vez
CREATE UNIQUE INDEX idx_avaliacao_cliente_livro ON Avaliacao (id_cliente, id_livro);


-- =====================================================================
-- 4. COLABORADORES
-- (criados antes das vendas porque a Entrega usa o Colaborador)
-- =====================================================================

CREATE TABLE Instalacao (
    id_instalacao   INT NOT NULL AUTO_INCREMENT,
    designacao      VARCHAR(150) NOT NULL,
    tipo            VARCHAR(50) NOT NULL CHECK (tipo IN ('Sede', 'Escritório')),
    localidade      VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_instalacao)
);

CREATE TABLE Colaborador (
    id_colaborador  INT NOT NULL AUTO_INCREMENT,
    nome            VARCHAR(150) NOT NULL,
    morada          VARCHAR(255) NOT NULL,
    codigo_postal   VARCHAR(20) NOT NULL,
    localidade      VARCHAR(100) NOT NULL,
    pais            VARCHAR(100) NOT NULL,
    id_instalacao   INT NOT NULL,
    PRIMARY KEY (id_colaborador),
    CONSTRAINT fk_colaborador_instalacao
        FOREIGN KEY (id_instalacao)
        REFERENCES Instalacao(id_instalacao)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

CREATE TABLE ContactoColaborador (
    id_contacto     INT NOT NULL AUTO_INCREMENT,
    tipo_contacto   VARCHAR(20) NOT NULL CHECK (tipo_contacto IN ('Telefone', 'Telemóvel', 'Email')),
    valor_contacto  VARCHAR(150) NOT NULL,
    id_colaborador  INT NOT NULL,
    PRIMARY KEY (id_contacto),
    CONSTRAINT fk_contactocolaborador_colaborador
        FOREIGN KEY (id_colaborador)
        REFERENCES Colaborador(id_colaborador)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE CategoriaProfissional (
    id_categoria    INT NOT NULL AUTO_INCREMENT,
    designacao      VARCHAR(100) NOT NULL UNIQUE,
    salario         DECIMAL(10,2) NOT NULL CHECK (salario >= 0),
    PRIMARY KEY (id_categoria)
);

CREATE TABLE HistoricoCategoria (
    id_historico    INT NOT NULL AUTO_INCREMENT,
    data_ingresso   DATE NOT NULL,
    data_saida      DATE,                          -- vazio (NULL) = categoria atual
    id_colaborador  INT NOT NULL,
    id_categoria    INT NOT NULL,
    PRIMARY KEY (id_historico),
    CHECK (data_saida IS NULL OR data_saida >= data_ingresso),
    CONSTRAINT fk_historico_colaborador
        FOREIGN KEY (id_colaborador)
        REFERENCES Colaborador(id_colaborador)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_historico_categoria
        FOREIGN KEY (id_categoria)
        REFERENCES CategoriaProfissional(id_categoria)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);


-- =====================================================================
-- 5. VENDAS
-- =====================================================================

CREATE TABLE Venda (
    id_venda        INT NOT NULL AUTO_INCREMENT,
    data_venda      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_cliente      INT NOT NULL,
    PRIMARY KEY (id_venda),
    CONSTRAINT fk_venda_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES Cliente(id_cliente)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

CREATE TABLE DetalheVenda (
    id_detalhe      INT NOT NULL AUTO_INCREMENT,
    quantidade      INT NOT NULL DEFAULT 1 CHECK (quantidade > 0),
    valor_unitario  DECIMAL(10,2) NOT NULL CHECK (valor_unitario >= 0),    -- preço no momento da venda
    desconto        DECIMAL(5,2) NOT NULL DEFAULT 0 CHECK (desconto BETWEEN 0 AND 100),  -- em percentagem
    id_venda        INT NOT NULL,
    id_livro        INT NOT NULL,
    PRIMARY KEY (id_detalhe),
    CONSTRAINT fk_detalhevenda_venda
        FOREIGN KEY (id_venda)
        REFERENCES Venda(id_venda)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_detalhevenda_livro
        FOREIGN KEY (id_livro)
        REFERENCES Livro(id_livro)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- Cada venda tem no máximo uma entrega (associação 1..1 - 0..1),
-- por isso o id_venda é UNIQUE
CREATE TABLE Entrega (
    id_entrega      INT NOT NULL AUTO_INCREMENT,
    metodo_entrega  VARCHAR(20) NOT NULL CHECK (metodo_entrega IN ('CTT', 'DHL')),
    codigo_rastreio VARCHAR(100),
    data_prevista   DATE NOT NULL,
    estado_entrega  VARCHAR(50) NOT NULL DEFAULT 'Em preparação' CHECK (estado_entrega IN ('Em preparação', 'Enviada', 'Entregue')),
    id_venda        INT NOT NULL UNIQUE,
    id_colaborador  INT NOT NULL,
    PRIMARY KEY (id_entrega),
    CONSTRAINT fk_entrega_venda
        FOREIGN KEY (id_venda)
        REFERENCES Venda(id_venda)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_entrega_colaborador
        FOREIGN KEY (id_colaborador)
        REFERENCES Colaborador(id_colaborador)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);


-- Confirmar: deve mostrar as 26 tabelas
SHOW TABLES;
