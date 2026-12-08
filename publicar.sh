#!/bin/sh
# Arma dist/ (web en la raíz, sistema en /sistema, evaluación en /evaluacion.pdf) y lo sube a Cloudflare Pages.
set -e
export CLOUDFLARE_ACCOUNT_ID=1d277a4274db2e209e54c2aeac160829
cd "$(dirname "$0")"
rm -rf dist && mkdir -p dist/sistema
cp -R web/. dist/
cp sistema/index.html dist/sistema/
[ -f evaluacion/evaluacion-harturo.pdf ] && cp evaluacion/evaluacion-harturo.pdf dist/evaluacion.pdf
printf '/*\n  X-Robots-Tag: noindex, nofollow\n' > dist/_headers
[ "$1" = "local" ] && exit 0
W=~/Documents/estudio-web/node_modules/.bin/wrangler; [ -x "$W" ] || W="npx --yes wrangler@4"
$W pages deploy dist --project-name harturo-borrador --branch main --commit-dirty=true
