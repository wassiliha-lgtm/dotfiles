function fish_greeting
    command -v fastfetch &> /dev/null; or return

    # Banque d'images : celle du thème en cours si elle existe, sinon la banque générale
    set -l theme (cat ~/.cache/theme-actuel 2>/dev/null)
    set -l banque ~/assets-perso/banque/$theme
    if test -z "$theme"; or not test -d $banque
        set banque ~/assets-perso/banque
    end
    set -l images $banque/*.png $banque/*.jpg $banque/*.jpeg $banque/*.webp

    if test (count $images) -gt 0
        # Une image et un style au hasard : image (config), braille ou ascii
        set -l image (random choice $images)
        set -l style (random choice config braille)
        # fastfetch garde les logos convertis : on vide son cache pour qu'il redessine
        rm -rf ~/.cache/fastfetch
        fastfetch -c ~/.config/fastfetch/$style.jsonc --logo $image
    else if test -e ~/.cache/fastfetch.jsonc
        fastfetch -c ~/.cache/fastfetch.jsonc
    else
        fastfetch
    end
end
