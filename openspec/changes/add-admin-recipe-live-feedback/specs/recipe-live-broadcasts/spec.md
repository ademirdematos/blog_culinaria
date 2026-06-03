## ADDED Requirements

### Requirement: Cadastro de transmissao ao vivo
O sistema SHALL permitir que administradores cadastrem transmissões ao vivo de receitas.

#### Scenario: Administrador cadastra live
- **GIVEN** que o administrador esta autenticado
- **WHEN** ele informa titulo, receita relacionada, data/hora e link ou identificador do YouTube
- **THEN** o sistema salva a transmissao
- **AND** vincula a live a receita selecionada quando informada

### Requirement: Vinculo com YouTube
O sistema SHALL armazenar e validar o vinculo da transmissao com YouTube.

#### Scenario: Administrador informa link do YouTube
- **GIVEN** que o administrador esta cadastrando ou editando uma transmissao
- **WHEN** ele informa uma URL valida do YouTube
- **THEN** o sistema extrai ou armazena o identificador necessario
- **AND** permite exibir o video ou live vinculada na area publica apropriada

#### Scenario: Administrador informa link invalido
- **GIVEN** que o administrador esta cadastrando ou editando uma transmissao
- **WHEN** ele informa uma URL que nao pertence ao YouTube
- **THEN** o sistema rejeita o cadastro
- **AND** exibe uma mensagem de validacao

### Requirement: Divulgacao automatica no Facebook e Instagram
O sistema SHALL tentar criar automaticamente uma divulgacao no Facebook e no Instagram para transmissões configuradas quando as credenciais das integracoes estiverem disponiveis.

#### Scenario: Integracoes sociais configuradas
- **GIVEN** que as integracoes com Facebook e Instagram estao configuradas
- **AND** existe uma transmissao pronta para divulgacao
- **WHEN** o administrador solicita ou agenda a divulgacao
- **THEN** o sistema enfileira a publicacao para os canais selecionados
- **AND** registra o resultado de sucesso ou falha por canal

#### Scenario: Integracoes sociais indisponiveis
- **GIVEN** que a integracao com Facebook ou Instagram nao esta configurada
- **WHEN** o administrador solicita a divulgacao de uma transmissao
- **THEN** o sistema nao perde os dados da transmissao
- **AND** informa quais canais estao pendentes de configuracao

### Requirement: Status de transmissao
O sistema SHALL controlar o status editorial e operacional de cada transmissao.

#### Scenario: Administrador acompanha status da live
- **GIVEN** que existe uma transmissao cadastrada
- **WHEN** o administrador acessa a listagem de transmissões
- **THEN** o sistema exibe status como rascunho, agendada, ao vivo, encerrada ou cancelada
- **AND** exibe o status da divulgacao no Facebook e Instagram quando aplicavel
