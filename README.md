# Site da Telinha

Publica [usetelinha.com.br](https://usetelinha.com.br). Aqui só fica o fluxo de publicação; o código está em um repositório privado, lido com a chave `SOURCE_KEY` (só leitura). Os instaladores ficam em [vinihellmann/telinha](https://github.com/vinihellmann/telinha/releases).

- `/`: a página de apresentação, da pasta `site/` da `main`.
- `/app/`: a Telinha da última versão lançada.

Para publicar: `gh workflow run publish.yml`. Rode também depois de cada lançamento, para o `/app/` acompanhar. Um envio para a `main` daqui só monta o site, sem publicar.

O site fica no Cloudflare (Worker `telinha`; o `telinha-www` leva o `www` para o endereço principal), com os segredos `CLOUDFLARE_API_TOKEN` e `CLOUDFLARE_ACCOUNT_ID`. `-f place=github` publica no GitHub Pages, que hoje não atende o domínio.
