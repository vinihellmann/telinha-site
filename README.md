# Site da Telinha

Publica [usetelinha.com.br](https://usetelinha.com.br). Aqui só fica o fluxo de publicação; o código está em [vinihellmann/telinha](https://github.com/vinihellmann/telinha).

- `/`: a página de apresentação, da pasta `site/` da `main`.
- `/app/`: a Telinha da última versão lançada.

Para publicar: `gh workflow run publish.yml`. Rode também depois de cada lançamento, para o `/app/` acompanhar. Um envio para a `main` daqui só monta o site, sem publicar.
