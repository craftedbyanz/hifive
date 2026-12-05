#!/bin/sh
# Cuts the hero's greeting faces down to the glyphs it draws: 你好 (Ma Shan Zheng) and
# 안녕하세요 (Nanum Pen Script, spread over three Fontsource slices). Needs fonttools and brotli:
#   python3 -m venv /tmp/ft && /tmp/ft/bin/pip install fonttools brotli && PYFTSUBSET=/tmp/ft/bin/pyftsubset scripts/hello-fonts.sh
set -eu
cd "$(dirname "$0")/.."
sub=${PYFTSUBSET:-pyftsubset}
src=node_modules/@fontsource
out=src/assets/fonts
"$sub" "$src/ma-shan-zheng/files/ma-shan-zheng-118-400-normal.woff2" --text="你好" --flavor=woff2 --output-file="$out/hello-zh.woff2"
"$sub" "$src/nanum-pen-script/files/nanum-pen-script-113-400-normal.woff2" --text="녕" --flavor=woff2 --output-file="$out/hello-ko-1.woff2"
"$sub" "$src/nanum-pen-script/files/nanum-pen-script-118-400-normal.woff2" --text="안세요" --flavor=woff2 --output-file="$out/hello-ko-2.woff2"
"$sub" "$src/nanum-pen-script/files/nanum-pen-script-119-400-normal.woff2" --text="하" --flavor=woff2 --output-file="$out/hello-ko-3.woff2"
