## Why

O blog hoje oferece uma experiencia publica de descoberta e leitura de receitas, mas a manutencao do conteudo ainda precisa virar uma rotina administrativa segura e editavel. Esta mudanca cria a base para administrar receitas, destacar conteudos, promover transmissões ao vivo e coletar feedback dos clientes sem depender de alteracoes diretas no codigo.

## What Changes

- Adicionar uma area administrativa autenticada para editar os campos exibidos no site publico.
- Permitir criar, editar, publicar, despublicar e excluir receitas.
- Permitir definir, trocar e remover a receita preferida/destacada exibida no site.
- Adicionar gerenciamento de transmissões ao vivo de receitas com vinculo ao YouTube.
- Preparar publicacao automatica de chamada/conteudo para Facebook e Instagram a partir de transmissões cadastradas.
- Habilitar feedback de clientes com cadastro, moderacao e exibicao controlada de comentarios.
- Migrar o conteudo editavel de receitas de uma fonte estatica para persistencia administravel.

## Capabilities

### New Capabilities

- `admin-content-management`: area administrativa para gerenciar campos exibidos, receitas, publicacao e destaque.
- `recipe-live-broadcasts`: cadastro e controle de transmissões ao vivo vinculadas ao YouTube e distribuicao para Facebook e Instagram.
- `customer-feedback`: cadastro, moderacao e exibicao de comentarios de clientes.

### Modified Capabilities

- `culinary-blog`: receitas publicas passam a refletir os dados administrados, incluindo receita destacada e comentarios aprovados quando aplicavel.

## Impact

- Afeta rotas, controllers, views e modelos Rails relacionados a receitas, pagina inicial e detalhe de receita.
- Requer persistencia em banco para receitas, campos editaveis, destaque, transmissões e comentarios.
- Pode exigir credenciais e configuracao para YouTube, Facebook e Instagram/Meta APIs.
- Exige autorizacao para acesso administrativo e protecao contra acoes indevidas.
- Inclui testes de modelo, request/integracao e fluxos administrativos principais.
