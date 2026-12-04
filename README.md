# 📚 Livraria Online – Base de Dados

**Bases de Dados I** · CTeSP Sistemas e Tecnologias de Informação (Portimão) · 2026/2027
Gabriel Baião (a98955) · Gabriel Costa (a98957) · Afonso Rosa (a98966)

**Entrega final: 10 de dezembro de 2026** · O relatório oficial é o `RelatórioFinalWIP.docx`.

---

## ✅ Tarefas

**Conceção (relatório)**
- [x] Diagrama de classes corrigido
- [x] Modelo relacional corrigido (26 tabelas)
- [x] Normalização e justificação de opções reescritas
- [x] Capa, números de aluno e índice
- [ ] Bibliografia

**MySQL**
- [ ] Criar as 26 tabelas, com PK, FK, `NOT NULL`, `UNIQUE` e `CHECK`
- [ ] Inserir pelo menos 5 registos por tabela
- [ ] Pelo menos 8 consultas (IVA de 6%; vendas e subscrições por mês e ano; entregas por concluir)
- [ ] Pelo menos 5 views
- [ ] 3 utilizadores: `administrador`, `colaborador`, `cliente`

**Entrega**
- [ ] Relatório: descrever as consultas, as views e os utilizadores
- [ ] Atualizar o índice e exportar para **PDF**

## ⏳ Por decidir
- **Stock numa venda:** usar um `TRIGGER` (não está nos slides) ou um `UPDATE` feito à mão?
- **Website:** é um extra ou não é para fazer?
- **Bibliografia:** que fontes incluir?

## 📝 Feedback do professor ao anteprojeto
| Ponto | Estado |
|---|---|
| Linhas cruzadas no diagrama | ✅ |
| Chaves estrangeiras sem tabela de destino | ✅ |
| Normalização demasiado genérica | ✅ |
| Formato: PDF, números de aluno, índice, bibliografia | 🟡 falta a bibliografia e o PDF |

⚠️ Na defesa, **todos** têm de saber explicar as opções mais complexas: a generalização dos livros e os planos ligados a Ebook e Audiolivro.

---

## 🗂️ Diagrama de classes

![Diagrama de classes](Diagrama.png)

<details>
<summary>Ver o diagrama em código (pode ser ampliado)</summary>

```mermaid
classDiagram
  direction LR
  class Livro {
    id_livro ID
    titulo
    sinopse
    imagem_capa
    data_publicacao
    isbn
    edicao
    faixa_etaria
    preco_sem_iva
    idioma
  }
  class Editora {
    id_editora ID
    designacao
    morada
    codigo_postal
    localidade
    pais
  }
  class Autor {
    id_autor ID
    nome
  }
  class Genero {
    id_genero ID
    designacao
  }
  class LivroFisico {
    numero_paginas
    tipo_capa
    stock
  }
  class Ebook {
    numero_paginas
    formato_ficheiro
  }
  class Audiolivro {
    duracao_minutos
    narrador
  }
  class Cliente {
    id_cliente ID
    nome
    nif
    morada
    codigo_postal
    localidade
    pais
    data_nascimento
    metodo_pagamento
  }
  class ContactoCliente {
    id_contacto ID
    tipo_contacto
    valor_contacto
  }
  class Venda {
    id_venda ID
    data_venda
  }
  class DetalheVenda {
    id_detalhe ID
    quantidade
    valor_unitario
    desconto
  }
  class Entrega {
    id_entrega ID
    metodo_entrega
    codigo_rastreio
    data_prevista
    estado_entrega
  }
  class PlanoSubscricao {
    id_plano ID
    designacao
    periodicidade
    valor
    duracao_dias
    tipo_conteudo
  }
  class Subscricao {
    id_subscricao ID
    data_subscricao
    valor_pago
    estado
    data_fim
  }
  class Avaliacao {
    id_avaliacao ID
    classificacao
    comentario
    data_avaliacao
  }
  class Colaborador {
    id_colaborador ID
    nome
    morada
    codigo_postal
    localidade
    pais
  }
  class Instalacao {
    id_instalacao ID
    designacao
    tipo
    localidade
  }
  class CategoriaProfissional {
    id_categoria ID
    designacao
    salario
  }
  class HistoricoCategoria {
    id_historico ID
    data_ingresso
    data_saida
  }
  class ContactoColaborador {
    id_contacto ID
    tipo_contacto
    valor_contacto
  }
  class ContactoEditora {
    id_contacto ID
    tipo_contacto
    valor_contacto
  }
  Editora "1..1" -- "0..*" Livro : Fornece
  Autor "1..*" -- "0..*" Livro : Escreve
  Livro "0..*" -- "1..*" Genero : Pertence
  Livro <|-- LivroFisico
  Livro <|-- Ebook
  Livro <|-- Audiolivro
  Cliente "1..1" -- "1..*" ContactoCliente : Possui
  Cliente "0..*" -- "0..*" Genero : Prefere
  Cliente "1..1" -- "0..*" Venda : Efetua
  Venda "1..1" -- "1..*" DetalheVenda : Contem
  DetalheVenda "0..*" -- "1..1" Livro : Inclui
  Venda "1..1" -- "0..1" Entrega : Origina
  Cliente "1..1" -- "0..*" Subscricao : Subscreve
  PlanoSubscricao "1..1" -- "0..*" Subscricao : Corresponde
  Cliente "1..1" -- "0..*" Avaliacao : Avalia
  Avaliacao "0..*" -- "1..1" Livro : Recebe
  Colaborador "0..*" -- "1..1" Instalacao : TrabalhaEm
  Colaborador "1..1" -- "0..*" Entrega : Acompanha
  CategoriaProfissional "1..1" -- "0..*" HistoricoCategoria : RegistaCategoria
  HistoricoCategoria "1..*" -- "1..1" Colaborador : PossuiHistorico
  ContactoColaborador "1..*" -- "1..1" Colaborador : TemContacto
  ContactoEditora "1..*" -- "1..1" Editora : PossuiContacto
  PlanoSubscricao "0..*" -- "0..*" Ebook : ContemEbook
  PlanoSubscricao "0..*" -- "0..*" Audiolivro : ContemAudiolivro
```

</details>

<details>
<summary>Ver o modelo relacional (26 tabelas)</summary>

Chaves primárias <ins>sublinhadas</ins> · chaves estrangeiras no formato `campo FK tabela`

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

- **PlanoSubscricao** (<ins>id_plano</ins>, designacao, periodicidade, valor, duracao_dias, tipo_conteudo)
- **ContemEbook** (<ins>id_plano</ins>, <ins>id_livro</ins>) id_plano FK PlanoSubscricao; id_livro FK Ebook
- **ContemAudiolivro** (<ins>id_plano</ins>, <ins>id_livro</ins>) id_plano FK PlanoSubscricao; id_livro FK Audiolivro

- **Cliente** (<ins>id_cliente</ins>, nome, nif, morada, codigo_postal, localidade, pais, data_nascimento, metodo_pagamento)
- **ContactoCliente** (<ins>id_contacto</ins>, tipo_contacto, valor_contacto, id_cliente) id_cliente FK Cliente
- **Prefere** (<ins>id_cliente</ins>, <ins>id_genero</ins>) id_cliente FK Cliente; id_genero FK Genero
- **Subscricao** (<ins>id_subscricao</ins>, data_subscricao, valor_pago, estado, data_fim, id_cliente, id_plano) id_cliente FK Cliente; id_plano FK PlanoSubscricao
- **Avaliacao** (<ins>id_avaliacao</ins>, classificacao, comentario, data_avaliacao, id_cliente, id_livro) id_cliente FK Cliente; id_livro FK Livro

- **Venda** (<ins>id_venda</ins>, data_venda, id_cliente) id_cliente FK Cliente
- **DetalheVenda** (<ins>id_detalhe</ins>, quantidade, valor_unitario, desconto, id_venda, id_livro) id_venda FK Venda; id_livro FK Livro
- **Entrega** (<ins>id_entrega</ins>, metodo_entrega, codigo_rastreio, data_prevista, estado_entrega, id_venda, id_colaborador) id_venda FK Venda; id_colaborador FK Colaborador

- **Instalacao** (<ins>id_instalacao</ins>, designacao, tipo, localidade)
- **Colaborador** (<ins>id_colaborador</ins>, nome, morada, codigo_postal, localidade, pais, id_instalacao) id_instalacao FK Instalacao
- **ContactoColaborador** (<ins>id_contacto</ins>, tipo_contacto, valor_contacto, id_colaborador) id_colaborador FK Colaborador
- **CategoriaProfissional** (<ins>id_categoria</ins>, designacao, salario)
- **HistoricoCategoria** (<ins>id_historico</ins>, data_ingresso, data_saida, id_colaborador, id_categoria) id_colaborador FK Colaborador; id_categoria FK CategoriaProfissional

</details>

<details>
<summary>Ver as regras a pôr no SQL</summary>

| Tabela | Regra |
|---|---|
| Avaliacao | `UNIQUE (id_cliente, id_livro)` e `CHECK (classificacao BETWEEN 0 AND 5)` |
| LivroFisico | `CHECK (stock >= 0)` |
| DetalheVenda | desconto `DEFAULT 0`; quantidade 1 nos eBooks e audiolivros |
| Livro / Cliente | `UNIQUE (isbn)` / `UNIQUE (nif)` |
| Cliente | pagamento: VISA, Transferência Bancária ou MBWAY |
| Entrega | método: CTT ou DHL |
| PlanoSubscricao | periodicidade: mensal ou anual |

</details>

---

## 🤝 Como trabalhar
1. **Antes de começar:** *Fetch origin* → *Pull*.
2. **No fim:** *Commit* com uma mensagem clara → *Push origin*.
3. **Word:** só uma pessoa de cada vez, e com o Word **fechado** antes de fazer *Pull*.
4. **Só matéria dos slides** (pasta `Fontes/`).

📁 `AnteProjeto_Entregue/` – anteprojeto e feedback (**não alterar**) · `DiagramaFinal.dbd.json` – diagrama editável · `ModeloRelacional.txt` – modelo em texto
