# Cozinha Clara

Aplicacao Rails para catalogo publico de receitas, dicas gastronomicas e administracao editorial.

## Setup

```bash
bundle install
bin/rails db:prepare
bin/rails db:seed
bin/rails test
```

## Administracao

As seeds criam um usuario administrativo inicial:

- E-mail: `admin@cozinhaclara.local`
- Senha: `admin123`

A area administrativa fica em `/admin` e permite gerenciar receitas, destaque, comentarios de clientes e transmissões ao vivo.

## Integracoes sociais

A divulgacao automatica de lives no Facebook e Instagram usa uma fronteira de servico local e depende das credenciais da Meta API em producao:

- `META_ACCESS_TOKEN`
- `META_FACEBOOK_PAGE_ID`
- `META_INSTAGRAM_BUSINESS_ID`

Sem essas variaveis, a live continua salva e a divulgacao fica marcada como pendente de configuracao.
