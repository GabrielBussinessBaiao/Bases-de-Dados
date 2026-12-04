# Base de Dados para uma Livraria Online

**Trabalho de Grupo – Bases de Dados I**
CTeSP em Sistemas e Tecnologias de Informação – Portimão · Ano letivo 2026/2027

| Aluno | Número |
|---|---|
| Gabriel Baião | a98955 |
| Gabriel Costa | a98957 |
| Afonso Rosa | a98966 |

**Entrega final:** 10 de dezembro de 2026 · **SGBD:** MySQL

> O relatório oficial continua a ser o ficheiro Word (`RelatórioFinalWIP.docx`), que é editado à mão.
> Este README tem os mesmos conteúdos e serve para o grupo ver o estado do trabalho no GitHub sem abrir o Word.

---

## Índice

1. [Estado do trabalho e lista de tarefas](#1-estado-do-trabalho-e-lista-de-tarefas)
2. [Feedback do professor ao anteprojeto](#2-feedback-do-professor-ao-anteprojeto)
3. [Decisões em aberto](#3-decisões-em-aberto)
4. [Ficheiros do repositório](#4-ficheiros-do-repositório)
5. [Resumo do enunciado](#5-resumo-do-enunciado)
6. [Diagrama de classes](#6-diagrama-de-classes)
7. [Modelo relacional](#7-modelo-relacional)
8. [Normalização](#8-normalização)
9. [Justificação de opções](#9-justificação-de-opções)
10. [Regras a implementar no SQL](#10-regras-a-implementar-no-sql)
11. [Decisões tomadas (histórico)](#11-decisões-tomadas-histórico)
12. [Como trabalhar neste repositório](#12-como-trabalhar-neste-repositório)

---

## 1. Estado do trabalho e lista de tarefas

### Fase 1 – Conceção (relatório)
- [x] Anteprojeto entregue (18/11/2026) – está na pasta `AnteProjeto_Entregue/` e **não deve ser alterado**
- [x] Diagrama de classes corrigido (sem linhas cruzadas nem a passar por trás das classes)
- [x] Diagrama de acordo com os slides: retirado `{disjoint, complete}`, retirado `id_livro` das subclasses e retirado `formato` do Livro
- [x] Modelo relacional com as chaves estrangeiras a indicar a tabela de destino (`<campo> FK <tabela>`)
- [x] Normalização reescrita com exemplos concretos (1FN, 2FN, 3FN)
- [x] Justificação de opções reescrita (inclui as tabelas que podiam ser retiradas e porque não foram)
- [x] Relatório: capa nova, números de aluno, índice em português, cabeçalho e rodapé, formato A4
- [ ] Bibliografia
- [ ] Atualizar o índice do Word antes de entregar (botão direito no índice → *Atualizar campo* → *Atualizar o índice inteiro*)

### Fase 2 – Implementação em MySQL
- [X] Criar a base de dados e as 26 tabelas (`CREATE TABLE`) com PK, FK, `NOT NULL`, `UNIQUE` e `CHECK`
- [ ] Inserir pelo menos 5 registos por tabela (exceto `Instalacao`, que só tem 3 locais)
- [ ] Criar pelo menos 8 consultas (ver [secção 5](#5-resumo-do-enunciado))
- [ ] Criar pelo menos 5 views (uma delas é a view dos livros disponíveis para o utilizador `cliente`)
- [ ] Criar os 3 utilizadores (`administrador`, `colaborador`, `cliente`) com as permissões certas
- [ ] Garantir que o stock diminui quando há uma venda (ver [decisões em aberto](#3-decisões-em-aberto))
- [ ] Confirmar que os ficheiros SQL funcionam na versão do MySQL usada nas aulas

### Fase 3 – Entrega final
- [ ] Relatório: acrescentar a descrição das consultas, das views e dos utilizadores
- [ ] Relatório: bibliografia
- [ ] Exportar o relatório para **PDF** (o anteprojeto foi entregue em .docx e o professor chamou a atenção)
- [ ] Entregar o PDF e os ficheiros `.sql`
- [ ] Preparar a defesa: **todos** os elementos do grupo têm de saber explicar as opções tomadas

---

## 2. Feedback do professor ao anteprojeto

> O anteprojeto está bem encaminhado e apresenta uma base conceptual globalmente funcional.

| # | Problema apontado | Estado |
|---|---|---|
| 1 | **Diagrama de classes:** várias linhas cruzam-se e passam por trás de outras classes (Livro, Avaliacao, DetalheVenda) | ✅ Resolvido – classes reorganizadas |
| 2 | **Modelo relacional:** as chaves estrangeiras não indicam a tabela de destino | ✅ Resolvido – formato `<campo> FK <tabela>` |
| 3 | **Normalização:** demasiado genérica | ✅ Resolvido – reescrita com regras e exemplos concretos |
| 4 | **Aspetos formais:** relatório em .docx, faltam números de aluno, índice e bibliografia | 🟡 Parcial – números e índice feitos; **falta bibliografia e PDF** |

**Aviso importante do professor:** algumas opções de modelação são mais complexas do que o que foi dado nas aulas. São aceites, mas na defesa **todos os elementos do grupo** têm de as saber explicar e justificar. As principais são:
- a generalização `Livro → LivroFisico / Ebook / Audiolivro`;
- as associações do `PlanoSubscricao` diretamente às subclasses `Ebook` e `Audiolivro`;
- as tabelas de contactos separadas e o histórico de categorias.

O ficheiro original do feedback está em `AnteProjeto_Entregue/feedbackdoanteprojeto_professor.txt`.

---

## 3. Decisões em aberto

| Assunto | Opções | Decisão |
|---|---|---|
| **Baixar o stock numa venda** | (a) `TRIGGER` – automático, mas **não está nos slides**; (b) `UPDATE` feito à mão a seguir a cada venda, só com matéria das aulas (o `CHECK (stock >= 0)` impede stock negativo) | ⏳ Por decidir |
| **Website** | Não é pedido no enunciado. Falta saber se é um extra ou outra disciplina | ⏳ Por decidir |
| **Código postal e localidade** | O relatório tem uma nota a explicar que ficam juntos apesar de, em rigor, a localidade depender do código postal. Pode ser mantida ou apagada | ⏳ Confirmar se fica a nota |
| **Bibliografia** | Sugestão: slides e fichas da pasta `Fontes/` | ⏳ Por decidir |

---

## 4. Ficheiros do repositório

| Ficheiro / pasta | Descrição |
|---|---|
| `RelatórioFinalWIP.docx` | Relatório final (Word) – é exportado para PDF no fim |
| `DiagramaFinal.dbd.json` | Diagrama de classes (ficheiro do programa de diagramas) |
| `Diagrama.png` | Imagem exportada do diagrama, usada no relatório e neste README |
| `ModeloRelacional.txt` | Só o modelo relacional, em texto (as chaves primárias aparecem sublinhadas) |
| `Enunciado.pdf` | Enunciado do trabalho |
| `AnteProjeto_Entregue/` | Anteprojeto entregue e feedback do professor – **não alterar** |
| `Fontes/` | Slides e fichas das aulas – a única matéria a usar no trabalho |

---

## 5. Resumo do enunciado

Base de dados para uma livraria online que vende livros em **formato físico** (capa mole ou dura), **eBook** e **audiolivro**. Também há **planos de subscrição** (mensais ou anuais) que dão acesso a eBooks e/ou audiolivros.

**Dados a guardar:** livros, autores, editoras (com contactos), géneros literários, clientes (com contactos, géneros preferidos e método de pagamento), vendas (data e, para cada livro, quantidade, valor unitário e desconto), entregas dos livros físicos (método, código de acompanhamento, data prevista, estado e colaborador responsável), subscrições e planos, avaliações (0 a 5, uma por cliente e livro), stock dos livros físicos, colaboradores (com contactos e local de trabalho: sede em Lisboa ou escritórios no Porto e em Faro) e o histórico das categorias profissionais.

**Consultas e views pedidas** (mínimo **8 consultas** e **5 views**):
- [ ] Valor a pagar por um cliente numa venda: valor unitário × quantidade, menos o desconto, mais **IVA de 6%**
- [ ] Total de unidades vendidas e respetivo valor – global, por livro, por formato, por género, por autor e por cliente – **agrupados por mês e ano**
- [ ] Número e valor das subscrições – global, por plano e por cliente – **agrupados por mês e ano**
- [ ] Listar as vendas feitas aos clientes
- [ ] Listar as vendas de livros físicos cuja entrega ainda não foi concluída

**Utilizadores MySQL:**
| Utilizador | Permissões |
|---|---|
| `administrador` | Todo o tipo de alterações na base de dados |
| `colaborador` | Inserir, atualizar, consultar e eliminar dados em todas as tabelas |
| `cliente` | Consultar os livros disponíveis (através de uma view); inserir e atualizar dados nas tabelas dos clientes; inserir, atualizar e eliminar avaliações; inserir e consultar vendas (incluindo os livros vendidos) e subscrições, **sem as poder alterar ou eliminar** |

**Outros requisitos:** chaves primárias e estrangeiras em todas as tabelas, restrições `NOT NULL`, `UNIQUE` e `CHECK`, e pelo menos 5 registos por tabela.

---

## 6. Diagrama de classes

![Diagrama de classes](Diagrama.png)

- O ficheiro editável é o `DiagramaFinal.dbd.json`. Sempre que o diagrama mudar, exportem o `Diagrama.png` outra vez e troquem a imagem no relatório (botão direito na imagem → *Alterar Imagem*).
- Os identificadores estão marcados com `{ID}`, como nas aulas.
- As subclasses (`LivroFisico`, `Ebook`, `Audiolivro`) **não** repetem o `id_livro`. Este só aparece no modelo relacional, por causa da regra de mapeamento.

**21 classes:** Livro, LivroFisico, Ebook, Audiolivro, Editora, ContactoEditora, Autor, Genero, PlanoSubscricao, Cliente, ContactoCliente, Subscricao, Avaliacao, Venda, DetalheVenda, Entrega, Colaborador, ContactoColaborador, Instalacao, CategoriaProfissional, HistoricoCategoria.

**Associações muitos-para-muitos** (cada uma dá uma tabela): Escreve (Autor–Livro), Pertence (Livro–Genero), Prefere (Cliente–Genero), ContemEbook (PlanoSubscricao–Ebook), ContemAudiolivro (PlanoSubscricao–Audiolivro).

---

## 7. Modelo relacional

As chaves primárias estão <ins>sublinhadas</ins>. As chaves estrangeiras estão no formato `<campo> FK <tabela relacionada>`.
São **26 tabelas**: 21 classes + 5 associações muitos-para-muitos.

**Livros**
- **Editora** (<ins>id_editora</ins>, designacao, morada, codigo_postal, localidade, pais)
- **ContactoEditora** (<ins>id_contacto</ins>, tipo_contacto, valor_contacto, id_editora) id_editora FK Editora
- **Autor** (<ins>id_autor</ins>, nome)
- **Genero** (<ins>id_genero</ins>, designacao)
- **Livro** (<ins>id_livro</ins>, titulo, sinopse, imagem_capa, data_publicacao, isbn, edicao, faixa_etaria, preco_sem_iva, idioma, id_editora) id_editora FK Editora
- **LivroFisico** (<ins>id_livro</ins>, numero_paginas, tipo_capa, stock) id_livro FK Livro
- **Ebook** (<ins>id_livro</ins>, numero_paginas, formato_ficheiro) id_livro FK Livro
- **Audiolivro** (<ins>id_livro</ins>, duracao_minutos, narrador) id_livro FK Livro
- **Escreve** (<ins>id_autor</ins>, <ins>id_livro</ins>) id_autor FK Autor; id_livro FK Livro
- **Pertence** (<ins>id_livro</ins>, <ins>id_genero</ins>) id_livro FK Livro; id_genero FK Genero

**Planos de subscrição**
- **PlanoSubscricao** (<ins>id_plano</ins>, designacao, periodicidade, valor, duracao_dias, tipo_conteudo)
- **ContemEbook** (<ins>id_plano</ins>, <ins>id_livro</ins>) id_plano FK PlanoSubscricao; id_livro FK Ebook
- **ContemAudiolivro** (<ins>id_plano</ins>, <ins>id_livro</ins>) id_plano FK PlanoSubscricao; id_livro FK Audiolivro

**Clientes**
- **Cliente** (<ins>id_cliente</ins>, nome, nif, morada, codigo_postal, localidade, pais, data_nascimento, metodo_pagamento)
- **ContactoCliente** (<ins>id_contacto</ins>, tipo_contacto, valor_contacto, id_cliente) id_cliente FK Cliente
- **Prefere** (<ins>id_cliente</ins>, <ins>id_genero</ins>) id_cliente FK Cliente; id_genero FK Genero
- **Subscricao** (<ins>id_subscricao</ins>, data_subscricao, valor_pago, estado, data_fim, id_cliente, id_plano) id_cliente FK Cliente; id_plano FK PlanoSubscricao
- **Avaliacao** (<ins>id_avaliacao</ins>, classificacao, comentario, data_avaliacao, id_cliente, id_livro) id_cliente FK Cliente; id_livro FK Livro

**Vendas**
- **Venda** (<ins>id_venda</ins>, data_venda, id_cliente) id_cliente FK Cliente
- **DetalheVenda** (<ins>id_detalhe</ins>, quantidade, valor_unitario, desconto, id_venda, id_livro) id_venda FK Venda; id_livro FK Livro
- **Entrega** (<ins>id_entrega</ins>, metodo_entrega, codigo_rastreio, data_prevista, estado_entrega, id_venda, id_colaborador) id_venda FK Venda; id_colaborador FK Colaborador

**Colaboradores**
- **Instalacao** (<ins>id_instalacao</ins>, designacao, tipo, localidade)
- **Colaborador** (<ins>id_colaborador</ins>, nome, morada, codigo_postal, localidade, pais, id_instalacao) id_instalacao FK Instalacao
- **ContactoColaborador** (<ins>id_contacto</ins>, tipo_contacto, valor_contacto, id_colaborador) id_colaborador FK Colaborador
- **CategoriaProfissional** (<ins>id_categoria</ins>, designacao, salario)
- **HistoricoCategoria** (<ins>id_historico</ins>, data_ingresso, data_saida, id_colaborador, id_categoria) id_colaborador FK Colaborador; id_categoria FK CategoriaProfissional

### Regras de mapeamento usadas (slides, págs. 61–63)
| Situação no diagrama | Regra | Exemplo |
|---|---|---|
| Um para muitos (1..1 – 0..\*) | A chave do lado "1" passa para a tabela do lado "muitos" | `Venda (…, id_cliente)` |
| Um para um opcional (1..1 – 0..1) | A chave de A passa para B | `Entrega (…, id_venda)` |
| Muitos para muitos (0..\* – 0..\*) | Nova tabela com as duas chaves | `Escreve (id_autor, id_livro)` |
| Generalização – opção 2 (subclasses sem identidade própria) | A subclasse usa a chave da superclasse | `Ebook (id_livro, …) id_livro FK Livro` |

---

## 8. Normalização

A normalização serve para diminuir a redundância dos dados e os problemas de atualização, inserção e eliminação. Aplicámos as três primeiras formas normais a todas as tabelas.

### 8.1. Primeira Forma Normal (1FN)
> **Regra:** numa tabela, todos os atributos têm de apresentar valores simples e não podem existir conjuntos de atributos a descrever a mesma característica.

Exemplo – um cliente pode ter vários telefones e e-mails:
- ❌ *Não está na 1FN:* Cliente (<ins>id_cliente</ins>, nome, …, contactos) com contactos = "912345678; ana@mail.pt"
- ✅ *Na 1FN:* ContactoCliente (<ins>id_contacto</ins>, tipo_contacto, valor_contacto, id_cliente), com um contacto por linha

Casos onde aplicámos a mesma solução:
- **Contactos:** ContactoCliente, ContactoEditora e ContactoColaborador.
- **Autores e géneros de um livro:** Escreve e Pertence, com uma linha por cada par.
- **Géneros preferidos do cliente:** Prefere.
- **Livros de uma venda:** cada livro vendido fica numa linha da DetalheVenda.
- **Livros incluídos nos planos:** ContemEbook e ContemAudiolivro.

### 8.2. Segunda Forma Normal (2FN)
> **Regra:** uma tabela está na 2FN se estiver na 1FN e se todos os atributos que não pertencem à chave dependerem da totalidade da chave, e não apenas de parte dela.

A 2FN só pode falhar em tabelas com chave composta. As nossas (Escreve, Pertence, Prefere, ContemEbook, ContemAudiolivro) não têm atributos fora da chave, por isso estão na 2FN. As outras têm chave com um só atributo.

Exemplo da divisão das vendas:
- ❌ *Não está na 2FN:* VendaLivro (<ins>id_venda</ins>, <ins>id_livro</ins>, data_venda, id_cliente, titulo, quantidade, valor_unitario, desconto). Aqui, `data_venda` e `id_cliente` dependem só do `id_venda`, e `titulo` depende só do `id_livro`.
- ✅ *Na 2FN:* Venda (<ins>id_venda</ins>, data_venda, id_cliente) · Livro (<ins>id_livro</ins>, titulo, …) · DetalheVenda (<ins>id_detalhe</ins>, quantidade, valor_unitario, desconto, id_venda, id_livro)

### 8.3. Terceira Forma Normal (3FN)
> **Regra:** uma tabela está na 3FN se estiver na 2FN e se cada atributo depender apenas da chave, ou seja, se não existirem dependências entre atributos que não são chave.

- **Livro e Editora:** os dados da editora dependem da editora; o Livro guarda só o `id_editora`.
- **Colaborador e Instalação:** o tipo (sede ou escritório) e a localidade dependem da instalação (Lisboa é sempre a sede); o Colaborador guarda só o `id_instalacao`.
- **Histórico e Categoria:** o salário depende da categoria; o HistoricoCategoria guarda só o `id_categoria`.
- **Subscrição e Plano:** a periodicidade, a duração e o tipo de conteúdo dependem do plano; a Subscricao guarda só o `id_plano`.
- **Venda e Cliente:** o nome, o NIF e a morada ficam só no Cliente.

O `valor_unitario` (DetalheVenda) e o `valor_pago` (Subscricao) **não** são repetição de dados. São os valores do momento da venda ou da subscrição, e têm de ficar guardados mesmo que o preço mude depois.

**Nota:** o código postal e a localidade ficam juntos no Cliente, na Editora e no Colaborador, como pede o enunciado. Em rigor, a localidade depende do código postal. Optámos por não criar uma tabela de códigos postais. *(Ver [decisões em aberto](#3-decisões-em-aberto).)*

**Conclusão:** as 26 tabelas estão na 3FN, com a exceção referida na nota.

---

## 9. Justificação de opções

### 9.1. Livros em formato físico, eBook e audiolivro
Cada formato tem dados próprios (stock e tipo de capa só nos físicos, duração e narrador só nos audiolivros, formato do ficheiro só nos eBooks). Por isso usámos uma **generalização**: o Livro tem os dados comuns e as subclasses têm os dados de cada formato. O formato de um livro sabe-se pela tabela onde está registado, por isso não há um atributo `formato` no Livro.

**Alternativa considerada:** uma só tabela Livro com todos os atributos, o que daria 22 tabelas em vez de 26. Continuaria na 3FN, mas não a usámos porque:
- muitos campos ficariam vazios (por exemplo, um eBook sem stock nem tipo de capa);
- as regras "só os livros físicos têm stock" e "os livros físicos nunca estão em planos" deixariam de ser garantidas pela estrutura das tabelas. Com a nossa solução, a ContemEbook só aceita eBooks e a ContemAudiolivro só aceita audiolivros.

### 9.2. Instalações dos colaboradores
Poderíamos guardar o local de trabalho como atributo do Colaborador (uma tabela a menos). Mantivemos a tabela Instalacao porque o tipo (sede ou escritório) depende do local e não do colaborador, por isso guardá-lo no Colaborador iria contra a 3FN. Com a tabela também é fácil acrescentar um novo escritório.

### 9.3. Contactos em tabelas próprias
Clientes, editoras e colaboradores podem ter vários contactos (1FN). Há uma tabela para cada entidade porque cada contacto pertence a uma entidade diferente e precisa da chave estrangeira certa.

### 9.4. Vendas, detalhes e entregas
- **Venda e DetalheVenda:** uma venda pode ter vários livros, de formatos diferentes.
- **Valor unitário:** fica guardado o preço praticado no momento da venda, como pede o enunciado.
- **Entrega numa tabela própria:** só as vendas com livros físicos têm entrega. Pela regra de mapeamento de 1..1 para 0..1, a Entrega tem uma tabela própria, ligada à Venda e ao Colaborador responsável.

### 9.5. Subscrições e planos
A Subscricao guarda o valor pago (que pode ser diferente do valor atual do plano) e a data de fim (`data_fim`), para se saber se está ativa ou expirada.

### 9.6. Avaliações
Cada avaliação liga um cliente a um livro. No MySQL vamos usar `UNIQUE (id_cliente, id_livro)`, para cada cliente avaliar cada livro só uma vez, e `CHECK` para a classificação de 0 a 5. Para alterar uma avaliação, atualiza-se o registo existente.

### 9.7. Histórico das categorias profissionais
A tabela HistoricoCategoria guarda a data de ingresso e a data de saída de cada categoria. A categoria atual é a que não tem data de saída.

### 9.8. Identificadores e atributos acrescentados
- Cada tabela tem um identificador numérico interno (`id_…`). O NIF e o ISBN não são chave, mas vão ter `UNIQUE`.
- Atributos acrescentados pelo grupo: `tipo_capa`, `formato_ficheiro`, `narrador`, `data_fim` (Subscricao) e `data_saida` (HistoricoCategoria).

**Resumo:** as 26 tabelas respondem todas a requisitos do enunciado. Com as simplificações possíveis ficariam 21 tabelas, mas perdíamos garantias de integridade dos dados e, no caso das instalações, a 3FN. Por isso mantivemos o modelo como está.

---

## 10. Regras a implementar no SQL

Estas regras não aparecem no modelo relacional, mas têm de ficar nos `CREATE TABLE`:

| Tabela | Regra | Como |
|---|---|---|
| Todas | Chave primária e chaves estrangeiras | `PRIMARY KEY`, `FOREIGN KEY … REFERENCES` |
| Avaliacao | Cada cliente avalia cada livro só uma vez | `UNIQUE (id_cliente, id_livro)` |
| Avaliacao | Classificação de 0 a 5 | `CHECK (classificacao BETWEEN 0 AND 5)` |
| LivroFisico | O stock nunca pode ser negativo | `CHECK (stock >= 0)` |
| DetalheVenda | Desconto em percentagem; 0% quando não existe | `DEFAULT 0`, `CHECK (desconto BETWEEN 0 AND 100)` |
| DetalheVenda | Quantidade sempre 1 nos eBooks e audiolivros | A definir na implementação |
| Livro | ISBN único | `UNIQUE (isbn)` |
| Cliente | NIF único | `UNIQUE (nif)` |
| Cliente | Método de pagamento: VISA, Transferência Bancária ou MBWAY | `CHECK` (ou `ENUM`) |
| Entrega | Método de entrega: CTT ou DHL | `CHECK` (ou `ENUM`) |
| PlanoSubscricao | Periodicidade: mensal ou anual | `CHECK` (ou `ENUM`) |
| LivroFisico | O stock diminui quando há uma venda | ⏳ Ver [decisões em aberto](#3-decisões-em-aberto) |

---

## 11. Decisões tomadas (histórico)

| Data | Decisão |
|---|---|
| 04/12/2026 | Diagrama reorganizado para não haver linhas cruzadas (feedback ponto 1) |
| 04/12/2026 | Chaves estrangeiras com a tabela de destino; tabelas N:N com o nome da associação, como nos slides |
| 04/12/2026 | Retirados do diagrama o `{disjoint, complete}` e o `id_livro` das subclasses (não estão nos slides) |
| 04/12/2026 | Retirado o atributo `formato` do Livro (o formato sabe-se pela subclasse) |
| 04/12/2026 | **Não aplicar as reduções** (juntar os formatos de livro / retirar a Instalacao): ficam 26 tabelas |
| 04/12/2026 | Normalização e justificação de opções reescritas |

---

## 12. Como trabalhar neste repositório

1. **Antes de começar:** no GitHub Desktop, *Fetch origin* e depois *Pull*, para ter a versão mais recente.
2. **No fim:** *Commit* com uma mensagem clara (por exemplo, "SQL: criar tabelas de vendas") e depois *Push origin*.
3. **Relatório Word:** só **uma pessoa de cada vez** deve mexer no `.docx`. O Git não consegue juntar alterações de duas pessoas no mesmo ficheiro Word. Avisem o grupo antes de lhe mexer.
4. **Fechem o Word** antes de fazer *Pull*, ou antes de outra pessoa ou ferramenta alterar o relatório. Se o Word estiver aberto com uma versão antiga e gravarem, apagam as alterações mais recentes.
5. **Mantenham este README atualizado**: risquem as tarefas feitas e acrescentem as decisões novas na [secção 11](#11-decisões-tomadas-histórico).
6. **Matéria:** usem só o que está nos slides da pasta `Fontes/`. Se precisarem de algo que não está lá, registem-no nas [decisões em aberto](#3-decisões-em-aberto).
