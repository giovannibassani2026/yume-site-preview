# Homologação do site YUME

Ambiente de testes do site. Nada daqui vai direto para a produção.

| Ambiente | Endereço | Repositório |
|---|---|---|
| Homologação | https://giovannibassani2026.github.io/yume-site-preview/ | `yume-site-preview`, branch `main` |
| Produção | https://yume.com.br | `yume-site`, branch `gh-pages` |

## Como uma mudança chega à produção

1. Faça a mudança em um branch do `yume-site`, partindo do `main`. Não edite o site neste repositório: a próxima publicação sobrescreve tudo.
2. Monte a homologação com esse branch e publique no `main` deste repositório:

   ```bash
   ./publicar.sh ../yume-site nome-do-branch
   ```

3. O Giovanni testa no endereço de homologação e aprova.
4. Só depois do ok dele, o mesmo branch entra no `main` e no `gh-pages` do `yume-site`.

A homologação mostra uma versão por vez, indicada em `versao.txt`. Se houver outra mudança em teste, junte as duas em um branch antes de publicar.

## O que muda em relação à produção

O `publicar.sh` acrescenta estas marcas, que não existem no `yume-site`:

- selo "HOMOLOGAÇÃO" na tela e no título da aba;
- `noindex`, para o Google não listar este endereço;
- "[HOMOLOGAÇÃO]" no assunto dos e-mails do formulário, que é real e envia para os mesmos destinatários da produção.

O arquivo `CNAME` nunca é copiado, porque o domínio `yume.com.br` pertence à produção.
