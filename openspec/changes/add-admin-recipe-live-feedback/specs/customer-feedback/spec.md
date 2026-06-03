## ADDED Requirements

### Requirement: Cadastro de comentario de cliente
O sistema SHALL permitir que clientes cadastrem comentarios de feedback relacionados a receitas.

#### Scenario: Cliente envia comentario
- **GIVEN** que o cliente esta na pagina de uma receita publicada
- **WHEN** ele informa nome, comentario e demais campos obrigatorios
- **THEN** o sistema salva o feedback
- **AND** marca o comentario como pendente de moderacao

#### Scenario: Cliente envia comentario invalido
- **GIVEN** que o cliente esta preenchendo o formulario de feedback
- **WHEN** ele envia dados obrigatorios ausentes ou invalidos
- **THEN** o sistema nao salva o comentario
- **AND** exibe mensagens de validacao

### Requirement: Moderacao de comentarios
O sistema SHALL permitir que administradores aprovem, rejeitem ou removam comentarios de clientes.

#### Scenario: Administrador aprova comentario
- **GIVEN** que existe um comentario pendente
- **WHEN** o administrador aprova o comentario
- **THEN** o sistema altera o status para aprovado
- **AND** permite sua exibicao publica

#### Scenario: Administrador rejeita comentario
- **GIVEN** que existe um comentario pendente
- **WHEN** o administrador rejeita o comentario
- **THEN** o sistema altera o status para rejeitado
- **AND** impede sua exibicao publica

### Requirement: Exibicao de comentarios aprovados
O sistema SHALL exibir publicamente apenas comentarios aprovados.

#### Scenario: Visitante visualiza comentarios
- **GIVEN** que uma receita possui comentarios aprovados e pendentes
- **WHEN** o visitante acessa a pagina da receita
- **THEN** o sistema exibe somente os comentarios aprovados
- **AND** nao revela comentarios pendentes ou rejeitados
