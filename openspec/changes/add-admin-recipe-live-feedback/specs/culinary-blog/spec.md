## ADDED Requirements

### Requirement: Receita destacada publica
O sistema SHALL exibir a receita preferida definida pela administracao como destaque publico quando ela estiver publicada.

#### Scenario: Visitante acessa destaque configurado
- **GIVEN** que existe uma receita publicada marcada como preferida
- **WHEN** o visitante acessa a pagina inicial
- **THEN** o sistema exibe essa receita como destaque principal

#### Scenario: Destaque nao disponivel
- **GIVEN** que nao existe receita preferida publicada
- **WHEN** o visitante acessa a pagina inicial
- **THEN** o sistema usa uma receita publicada de fallback ou omite o bloco de destaque sem erro

## MODIFIED Requirements

### Requirement: Catalogo publico de receitas

O sistema SHALL disponibilizar um catalogo publico de receitas culinarias publicadas para que visitantes possam descobrir receitas diversas, usando os dados administrados no sistema.

#### Scenario: Visitante acessa a listagem de receitas

- **GIVEN** que existem receitas publicadas
- **WHEN** o visitante acessa a area de receitas
- **THEN** o sistema exibe uma lista de receitas disponiveis
- **AND** cada item apresenta pelo menos titulo, descricao curta, imagem quando disponivel e informacoes resumidas de preparo
- **AND** receitas em rascunho, arquivadas ou excluidas nao aparecem na listagem publica

### Requirement: Detalhe de receita

O sistema SHALL exibir uma pagina de detalhe para cada receita publicada, incluindo ingredientes, modo de preparo passo a passo e feedback aprovado quando disponivel.

#### Scenario: Visitante le uma receita

- **GIVEN** que uma receita esta publicada
- **WHEN** o visitante acessa a pagina da receita
- **THEN** o sistema exibe titulo, descricao, ingredientes, rendimento, tempo de preparo, dificuldade e modo de preparo
- **AND** o modo de preparo e apresentado em passos ordenados
- **AND** comentarios aprovados relacionados a receita podem ser exibidos sem revelar comentarios pendentes ou rejeitados
