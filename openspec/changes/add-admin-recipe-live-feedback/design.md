## Context

O aplicativo atual e um Rails 8.1 com catalogo publico de receitas, busca, filtros, pagina inicial, detalhe de receita e dicas gastronomicas. As receitas ainda sao mantidas em `CulinaryCatalog::RECIPES`, e a receita destacada e escolhida por slug fixo em `Recipe.featured`. A mudanca precisa transformar esse conteudo em dados administraveis, adicionar uma area privada para gestao editorial, permitir comentarios de clientes e preparar integracoes de live com YouTube e divulgacao automatica no Facebook e Instagram.

## Goals / Non-Goals

**Goals:**

- Persistir receitas em banco com todos os campos hoje exibidos na interface publica.
- Criar uma area administrativa autenticada para CRUD de receitas, edicao de campos, status de publicacao e receita destacada.
- Manter a experiencia publica de listagem, busca, filtros, detalhe e destaque consumindo dados publicados.
- Permitir cadastro e moderacao de comentarios de clientes.
- Permitir cadastro de transmissões ao vivo vinculadas ao YouTube e criacao automatica de publicacoes/chamadas para Facebook e Instagram quando a integracao estiver configurada.

**Non-Goals:**

- Construir uma plataforma completa de streaming dentro do app.
- Editar videos do YouTube ou gerenciar todos os recursos do YouTube Studio.
- Recriar funcionalidades completas de Facebook ou Instagram dentro do app.
- Garantir publicacao no Facebook ou Instagram sem credenciais, permissoes e tokens validos da API Meta.

## Decisions

### Usar Active Record para conteudo administravel

Receitas, ingredientes, passos, tags, comentarios e transmissões devem ser modelados como dados persistidos. A alternativa seria continuar com constantes Ruby ou arquivos estruturados, mas isso nao atende ao requisito de criar, editar e excluir conteudo pela interface administrativa.

### Manter administracao dentro do app Rails

A area administrativa deve usar namespace `admin` com controllers e views Rails convencionais. A alternativa seria adicionar um CMS externo ou painel separado, mas isso aumentaria dependencias e complexidade antes de o dominio editorial estar estabilizado.

### Autenticacao administrativa simples e expansivel

O acesso administrativo deve exigir sessao autenticada com usuario administrador. O projeto ainda nao possui autenticacao, entao a implementacao pode comecar com `AdminUser` e `has_secure_password`, adicionando `bcrypt`. A alternativa seria usar uma gem completa de autenticacao, mas o escopo inicial precisa apenas proteger o painel e permitir evolucao.

### Publicacao e exclusao com protecao editorial

Receitas devem ter status (`draft`, `published`, `archived`) e a area publica deve exibir somente receitas publicadas. Exclusao deve ser permitida no painel; quando houver comentarios, historico ou transmissões vinculadas, a implementacao pode preferir arquivamento ou exigir confirmacao forte para evitar perda acidental.

### Destaque como estado persistido

A receita preferida deve ser um estado administravel, preferencialmente um booleano exclusivo ou registro de configuracao apontando para a receita. Isso substitui o slug fixo atual e permite trocar o destaque sem deploy.

### Integracoes externas assíncronas

Lives devem armazenar `youtube_url`, `youtube_video_id` ou `youtube_live_id`, data/hora, status e texto de divulgacao. A publicacao automatica no Facebook e Instagram deve ser executada por job, registrando sucesso, falha e mensagem de erro por canal. A alternativa seria publicar em tempo real no request administrativo, mas isso deixaria o painel lento e fragil diante de instabilidade externa.

### Comentarios moderados por padrao

Feedback de clientes deve entrar como pendente e so aparecer publicamente apos aprovacao administrativa. A alternativa seria publicar imediatamente, mas isso cria risco de spam, abuso e conteudo inadequado.

## Risks / Trade-offs

- Credenciais do YouTube/Facebook/Instagram indisponiveis ou invalidas -> permitir salvar a live e marcar a divulgacao como pendente/falha por canal, sem bloquear o cadastro.
- Mudanca de fonte estatica para banco pode alterar resultados de busca -> migrar seeds existentes e cobrir busca/filtros com testes.
- Comentarios podem receber spam -> validar campos, usar moderacao, limitar tamanho e preparar ponto de extensao para rate limiting/captcha.
- Exclusao de receitas pode quebrar links compartilhados -> usar status arquivado ou redirecionamento quando fizer sentido.
- Autenticacao simples pode precisar de recursos futuros -> manter isolamento em `Admin::BaseController` para trocar ou expandir o mecanismo.

## Migration Plan

1. Criar migrations e modelos persistidos para receitas e entidades relacionadas.
2. Migrar as receitas de `CulinaryCatalog::RECIPES` para seeds ou migration de dados.
3. Atualizar `Recipe`, busca, filtros e paginas publicas para consumir Active Record.
4. Implementar autenticacao administrativa e CRUD de receitas.
5. Adicionar destaque persistido e adaptar pagina inicial.
6. Implementar comentarios com moderacao e exibicao publica dos aprovados.
7. Implementar lives e jobs de integracao externa com estado observavel.
8. Remover dependencia da constante estatica de receitas quando o banco estiver preenchido.

Rollback: manter seeds com o conteudo atual e migrations reversiveis quando possivel. Antes de remover a fonte estatica, validar que o banco contem as receitas publicadas esperadas.

## Open Questions

- Quais perfis administrativos serao necessarios no futuro alem de um administrador unico?
- A publicacao no Facebook e Instagram deve criar post, reel, story ou apenas preparar uma chamada pendente de aprovacao?
- Comentarios aprovados devem aparecer na pagina publica da receita imediatamente ou em uma area separada de depoimentos?
