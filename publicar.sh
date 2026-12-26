#!/usr/bin/env bash
# Monta a homologação a partir de uma versão do repositório yume-site.
# Uso: ./publicar.sh <caminho do yume-site> <branch ou commit>
set -euo pipefail

if [ $# -ne 2 ]; then
  echo "Uso: $0 <caminho do yume-site> <branch ou commit>" >&2
  exit 1
fi

origem=$(cd "$1" && pwd)
commit=$(git -C "$origem" rev-parse --verify "$2^{commit}")
cd "$(dirname "$0")"

novo=$(mktemp -d)
trap 'rm -rf "$novo"' EXIT
# CNAME fica de fora: o domínio yume.com.br é só da produção.
git -C "$origem" archive "$commit" -- . \
  ':(exclude)CNAME' ':(exclude)README.md' ':(exclude).gitignore' \
  ':(exclude)assets/base-referencias' | tar -x -C "$novo"

# Marcas que existem só na homologação.
python3 - "$novo/index.html" <<'PY'
import sys

caminho = sys.argv[1]
html = open(caminho, encoding='utf-8').read()

def troca(antigo, novo):
    global html
    if html.count(antigo) != 1:
        sys.exit(f'Esperava encontrar uma vez no index.html: {antigo}')
    html = html.replace(antigo, novo)

troca('<title>', '<meta name="robots" content="noindex, nofollow" />\n  <title>[Homologação] ')
troca('name="subject" value="', 'name="subject" value="[HOMOLOGAÇÃO] ')
troca('</body>', '''  <div style="position:fixed;left:12px;bottom:12px;z-index:100;padding:7px 12px;border-radius:999px;background:#ffd400;color:#111;font:800 12px/1 Inter,system-ui,sans-serif;letter-spacing:.08em;pointer-events:none">HOMOLOGAÇÃO</div>
</body>''')
open(caminho, 'w', encoding='utf-8').write(html)
PY

find . -mindepth 1 -maxdepth 1 \
  ! -name .git ! -name README.md ! -name publicar.sh -exec rm -rf {} +
cp -R "$novo"/. .
touch .nojekyll
echo "$commit" > versao.txt
echo "Homologação montada com o yume-site em $commit"
