#!/usr/bin/env bash
# Construit le thème de curseurs YoRHa à partir de la flèche d'Unit-4 (licence MIT)
set -euo pipefail

SRC="$HOME/unit-4/quickshell/assets/nier-arrow.png"
SORTIE="$HOME/dotfiles/icons/.local/share/icons/YoRHa"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT   # supprime le dossier temporaire à la fin, même en cas d'erreur

mkdir -p "$SORTIE/cursors"

# 1. Retirer le vide autour du dessin (174x235), caler la pointe en haut à gauche d'un carré 235x235
magick "$SRC" -trim +repage -background none -gravity northwest -extent 235x235 "$TMP/carre.png"

# 2. Une image par taille + la config de xcursorgen : "taille pointX pointY image"
: > "$TMP/left_ptr.cfg"
for taille in 24 32 48 64; do
  magick "$TMP/carre.png" -resize "${taille}x${taille}" "$TMP/left_ptr_$taille.png"
  point=$(( taille / 24 ))   # point actif à 1 ou 2 pixels de la pointe
  echo "$taille $point $point $TMP/left_ptr_$taille.png" >> "$TMP/left_ptr.cfg"
done

# 3. Fabriquer le curseur, puis les autres noms sous lesquels les applis le demandent
xcursorgen "$TMP/left_ptr.cfg" "$SORTIE/cursors/left_ptr"
for alias in default arrow top_left_arrow; do
  ln -sf left_ptr "$SORTIE/cursors/$alias"
done

# 4. La description du thème (les formes manquantes sont empruntées à Adwaita)
cat > "$SORTIE/index.theme" <<EOF
[Icon Theme]
Name=YoRHa
Comment=Curseur NieR:Automata (fleche d'Unit-4, licence MIT)
Inherits=Adwaita
EOF

echo "Thème de curseurs construit dans $SORTIE"
