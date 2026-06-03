## ADDED Requirements

### Requirement: Acesso administrativo autenticado
O sistema SHALL disponibilizar uma area administrativa acessivel somente para administradores autenticados.

#### Scenario: Administrador acessa o painel
- **GIVEN** que o usuario esta autenticado como administrador
- **WHEN** ele acessa a area administrativa
- **THEN** o sistema exibe o painel de gerenciamento

#### Scenario: Visitante tenta acessar o painel
- **GIVEN** que o usuario nao esta autenticado como administrador
- **WHEN** ele acessa qualquer rota administrativa
- **THEN** o sistema impede o acesso
- **AND** orienta o usuario a autenticar-se

### Requirement: Gerenciamento de receitas
O sistema SHALL permitir que administradores criem, editem, publiquem, despubliquem e excluam receitas.

#### Scenario: Administrador cria receita
- **GIVEN** que o administrador esta na area administrativa
- **WHEN** ele cadastra uma receita com campos obrigatorios validos
- **THEN** o sistema salva a receita
- **AND** disponibiliza a receita conforme seu status de publicacao

#### Scenario: Administrador edita receita existente
- **GIVEN** que existe uma receita cadastrada
- **WHEN** o administrador altera campos exibidos publicamente
- **THEN** o sistema salva as alteracoes
- **AND** as telas publicas passam a refletir os novos dados quando a receita estiver publicada

#### Scenario: Administrador exclui receita
- **GIVEN** que existe uma receita cadastrada
- **WHEN** o administrador confirma a exclusao da receita
- **THEN** o sistema remove ou arquiva a receita conforme as regras de integridade
- **AND** a receita deixa de aparecer nas listagens publicas

### Requirement: Edicao de campos exibidos
O sistema SHALL permitir que administradores editem todos os campos de receita exibidos na experiencia publica.

#### Scenario: Administrador atualiza detalhes da receita
- **GIVEN** que existe uma receita cadastrada
- **WHEN** o administrador altera titulo, descricao, imagem, categoria, tipo de refeicao, tempos, rendimento, dificuldade, ingredientes, passos, tags ou dicas
- **THEN** o sistema valida e salva os campos informados
- **AND** a pagina publica da receita exibe os valores atualizados

### Requirement: Receita preferida destacada
O sistema SHALL permitir que administradores definam uma receita publicada como preferida para destaque.

#### Scenario: Administrador destaca receita
- **GIVEN** que existem receitas publicadas
- **WHEN** o administrador marca uma receita como preferida
- **THEN** o sistema define essa receita como destaque ativo
- **AND** remove o destaque anterior, caso exista

#### Scenario: Administrador remove destaque
- **GIVEN** que existe uma receita preferida definida
- **WHEN** o administrador remove o destaque
- **THEN** o sistema deixa de tratar a receita como preferida
- **AND** usa o comportamento publico de fallback configurado para ausencia de destaque
