# dotfiles

Mes fichiers de config pour CachyOS + Hyprland, par-dessus le rice [Unit-4](https://github.com/Moci-cu/unit-4).

## Contenu

- `hypr/` : `user.lua` (clavier AZERTY, espaces de travail en AZERTY, menu sur SUPER + Espace)

## Installation sur une nouvelle machine

1. Installer Unit-4.
2. Supprimer le `user.lua` fourni par Unit-4, sinon stow refusera d'écraser le fichier :

        rm ~/.config/hypr/user.lua

3. Récupérer et lier mes dotfiles :

        sudo pacman -S --needed git stow
        git clone https://github.com/wassiliha-lgtm/dotfiles ~/dotfiles
        cd ~/dotfiles
        stow hypr
	stow fontconfig
        stow --no-folding systemd
	stow --no-folding bin
        stow --no-folding icons
        stow --no-folding fish fastfetch



	fish -c 'fish_add_path ~/.local/bin'
## À refaire après chaque (ré)installation d'Unit-4

Désactiver le menu sur la touche SUPER seule (il s'ouvrait à chaque raccourci) :

    sed -i 's/^hl.bind(mainMod .. " + Super_L"/-- &/' ~/.config/hypr/hyprland.lua


    sed -i '/class = "Spotify"/,/})/s/^  fullscreen = true,/  -- fullscreen = true,/' ~/.config/hypr/hyprland.lua


## Curseurs à installer à la main (non inclus : œuvres d'autres artistes)
## Logos fastfetch (non inclus : images d'autres artistes)

Une image par thème dans `~/assets-perso/fastfetch/<nom>.png` (par exemple `miku.png`, `nier.png`).
Dans `~/.local/share/icons/` :
- `saber-honkai-cursors` (futur thème Fate)
- `Femme_Soule` (futur thème Femme Soule) : par @Erminest, téléchargement officiel sur https://vgen.co/ErminestFemme_Soule/ (usage personnel uniquement, ne pas redistribuer)
- `miku-cursor-linux` (thème miku) : par supermariofps, d'après un pack de petit devil, sur store.kde.org (usage personnel)
Le curseur `YoRHa` (thème nier) est inclus et reconstructible avec `cursors-src/yorha/build.sh`.

## Thème Persona

Shell : Persona-Quickshell (Yujonpradhananga, MIT), cloné hors des dotfiles :

    git clone https://github.com/Yujonpradhananga/Persona-Quickshell ~/shells/Persona-Quickshell

Service : `persona-shell.service` (paquet `systemd`). Il est en conflit avec
`quickshell.service` et `quickshell-ctrl.service` : démarrer l'un arrête l'autre.




Get loose, swayin' side to side, to live so stiff is suicide
Get loose, aged like ancient wine, there ain't shit you can truly hide
Get loose, let inhibitions slide, you're losing to your precious pride
Get loose, just my kinda night, turn up and do it over tomorrow
