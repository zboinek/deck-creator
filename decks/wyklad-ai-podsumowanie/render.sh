#!/bin/bash
# Renderuje infografiki HTML -> attachments/NN-nazwa.png (1600x900 @2x). Użycie: ./render.sh [nazwa ...]
set -e
cd "$(dirname "$0")"
OUT="attachments"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
shot() { "$CHROME" --headless --disable-gpu --hide-scrollbars --force-device-scale-factor=2 --window-size=1600,900 \
  --virtual-time-budget=4000 --screenshot="$PWD/$OUT/$1.png" "file://$PWD/$2" 2>/dev/null; echo "$OUT/$1.png"; }
declare -a MAP=(30-droga:droga 40-pipeline:pipeline )
for e in "${MAP[@]}"; do
  n=${e%%:*}; name=${e#*:}
  if [ $# -gt 0 ] && [[ ! " $* " =~ " $name " ]]; then continue; fi
  shot "$n" "$name.html"
done
# ewaluacja.html: trzy slajdy z jednego pliku
if [ $# -eq 0 ] || [[ " $* " =~ " ewaluacja " ]]; then
  for k in 1 2 3; do shot "50-ewaluacja-$k" "ewaluacja.html?krok=$k"; done
fi
# postep.html: mapa w 6 stanach (0 = mapa wykładu, 1-5 = bieżąca część)
if [ $# -eq 0 ] || [[ " $* " =~ " postep " ]]; then
  shot "01-mapa-wykladu" "postep.html?krok=0"
  for k in 1 2 3 4 5; do shot "16-postep-krok$k" "postep.html?krok=$k"; done
fi
