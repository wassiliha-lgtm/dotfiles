 dotfiles

Mes fichiers de config pour CachyOS + Hyprland, par-dessus le rice [Unit-4](https://github.com/Moci-cu/unit-4).

## Contenu

- `hypr/` : `user.lua` (clavier AZERTY, espaces de travail en AZERTY, menu sur SUPER + Espace, Spotify flottant, raccourcis, chargement du thème en cours)
- `fontconfig/` : remplace les polices Ndot (propriétaires) par DotGothic16
- `systemd/` : neutralisation de `awww-daemon`, `theme-restore.service`, `persona-shell.service`
- `bin/` : le script `theme`, et le script `lanceur` (SUPER + Espace ouvre le menu du shell actif, Unit-4 ou Persona)
- `selecteur` : ouvre le sélecteur de fonds du shell actif (`SUPER + P`) ; sous SekaiPop, le sien, pour ne pas ranimer skwd-wall
- `icons/` : le curseur YoRHa (thème nier)
	## Crédits
	Curseur YoRHa : flèche tirée de Unit-4 (dépôt Moci-cu/unit-4, © 2026 samyns, licence MIT, texte dans `icons/.local/share/icons/YoRHa/LICENSE-unit-4`).
- `fish/` et `fastfetch/` : message d'accueil fastfetch, invite Starship par thème
- `yazi/` : la liste des thèmes de couleurs de yazi (`package.toml`)
- `wlogout/` : les boutons du menu d'extinction (`layout`)
- `themes/` : un dossier par thème (look skwd-wall, `hypr.lua`, `curseur`, `starship.toml`)
- `cursors-src/` : de quoi reconstruire le curseur YoRHa
- `hypr-overrides/` : fichiers à copier par-dessus ceux de Unit-4 (non gérés par stow)

## Installation sur une nouvelle machine

1. Installer Unit-4.
2. Supprimer le `user.lua` fourni par Unit-4, sinon stow refusera d'écraser le fichier :

        rm ~/.config/hypr/user.lua

3. Récupérer et lier mes dotfiles :

        sudo pacman -S --needed git stow wlogout
        git clone https://github.com/wassiliha-lgtm/dotfiles ~/dotfiles
        cd ~/dotfiles
        stow hypr
        stow fontconfig
        stow --no-folding systemd
        stow --no-folding bin
        stow --no-folding icons
        stow --no-folding fish fastfetch yazi wlogout

    Si stow refuse parce qu'un fichier existe déjà, le déplacer (par exemple en `.bak`) puis relancer la commande.

4. Ajouter `~/.local/bin` au PATH de fish (pour le script `theme`) :

        fish -c 'fish_add_path ~/.local/bin'

5. Activer la restauration du thème au démarrage :

        systemctl --user daemon-reload
        systemctl --user enable theme-restore.service

6. Faire les corrections de la section suivante.

## À refaire après chaque (ré)installation d'Unit-4

Désactiver le menu sur la touche SUPER seule (il s'ouvrait à chaque raccourci) :

    sed -i 's/^hl.bind(mainMod .. " + Super_L"/-- &/' ~/.config/hypr/hyprland.lua

Ouvrir Spotify en fenêtre flottante plutôt qu'en plein écran (la règle flottante est dans user.lua) :

    sed -i '/class = "Spotify"/,/})/s/^  fullscreen = true,/  -- fullscreen = true,/' ~/.config/hypr/hyprland.lua

Libérer SUPER + P pour skwd-wall (Unit-4 y lance son propre sélecteur de fonds) :

    sed -i 's/^hl.bind(mainMod .. " + P"/-- &/' ~/.config/hypr/hyprland.lua

Libérer SUPER + L, SUPER + SHIFT + L (faux verrou de Unit-4) et SUPER + Échap (quitte Hyprland sans confirmation, et Verr Maj fait Échap) ; user.lua les remplace par hyprlock et wlogout :

    sed -i 's/^hl.bind(mainMod .. " + L"/-- &/;s/^hl.bind(superShift .. " + L"/-- &/;s/^hl.bind(mainMod .. " + Escape"/-- &/' ~/.config/hypr/hyprland.lua
Remplacer le verrou de Unit-4 par hyprlock (son hypridle.conf pointe vers /home/mocicu et n'est pas un vrai verrou) :

    cp ~/dotfiles/hypr-overrides/hypridle.conf ~/.config/hypr/hypridle.conf
    systemctl --user restart hypridle.service

Version de hyprlock.conf sans les options retirées dans hyprlock 0.9 (elles provoquaient des erreurs à chaque verrouillage) :

    cp ~/dotfiles/hypr-overrides/hyprlock.conf ~/.config/hypr/hyprlock.conf

Faire suivre à kitty les couleurs du thème en cours (à lancer une seule fois) :

    echo 'include ~/.cache/kitty-theme.conf' >> ~/.config/kitty/kitty.conf

L'installateur de Unit-4 crée `~/Pictures/wallpapers` en minuscules, alors que son sélecteur lit `~/Pictures/Wallpapers` : mettre les fonds dans le dossier avec un W majuscule.

## Thèmes

Changer de thème à chaud :

    theme nier
    theme miku
    theme suivant

`SUPER + SHIFT + T` passe au thème suivant. Le thème en cours est noté dans `~/.cache/theme-actuel`.

Un thème = un dossier dans `themes/<nom>/` :

- `manifest.json`, `config.overlay.json`, `palette.json` : le look skwd-wall (importé avec `skwd-helm import`), facultatif
- `hypr.lua` : la forme des fenêtres (marges, bordures, arrondis)
- `curseur` : le nom du curseur et sa taille, par exemple `YoRHa 32`
- `starship.toml` : l'invite du terminal
- `logo` (facultatif) : `braille` ou `ascii` pour dessiner le logo fastfetch en caractères avec chafa. Sans ce fichier : la vraie image.
- `yazi.toml` (facultatif) : le thème de couleurs de yazi (flavor), relié à `~/.config/yazi/theme.toml`
- `kitty.conf` (facultatif) : les couleurs de kitty, relié à `~/.cache/kitty-theme.conf` ; les kitty ouverts sont rechargés
- `wlogout.css` (facultatif) : le style du menu d'extinction, relié à `~/.config/wlogout/style.css` ; les boutons sont dans le paquet `wlogout` (sans hibernation)
- `hyprlock.conf` (facultatif) : l'écran de verrouillage, relié à `~/.cache/hyprlock.conf`, que hypridle passe à hyprlock ; sans ce fichier, la version de Unit-4
- `shell` (facultatif) : le shell du thème, `unit4` par défaut, sinon `persona` ou `sekaipop` (lancé par `<nom>-shell.service`, skwd-wall coupé)
- `sekaipop` (facultatif, thèmes SekaiPop) : le thème de couleurs de SekaiPop (`vs`, `leoneed`, `mmj`, `vbs`, `wxs`, `nightcord`, `mono`, `matugen`) ; les fonds viennent de `~/Pictures/Wallpapers/<thème>/`
Sous Unit-4, les fonds d'écran sont choisis au hasard parmi ceux qui portent le tag du thème dans skwd-wall. Sous Persona et SekaiPop, skwd-wall est coupé : le shell dessine son propre fond (pour SekaiPop, tiré au hasard dans `~/Pictures/Wallpapers/<thème>/`).


## Thèmes SekaiPop (Vocaloid)

Shell : SekaiPop (Blapples, GPL-3.0). Installé sans toucher à Hyprland ni à kitty :

    git clone https://github.com/Blapples/SekaiPop ~/shells/SekaiPop
    cd ~/shells/SekaiPop
    ./install.sh --hypr skip --kitty keep

Il est copié dans `~/.config/quickshell/sekaipop` et lancé par `sekaipop-shell.service` (avec `qs -p`, car le `shell.qml` de Unit-4 à la racine de `~/.config/quickshell` masque les configurations nommées).

Verrouillage : hypridle appelle `~/.local/bin/verrou`. Sous SekaiPop, c'est son propre verrou (`qs ... ipc call lock lock`, un vrai `WlSessionLock`) ; sinon, ou si SekaiPop ne répond pas, hyprlock avec la configuration du thème. Ne pas lancer `ipc call idle link` : il réécrirait `hypridle.conf`.

## Thème Persona

Shell : Persona-Quickshell (Yujonpradhananga, MIT), cloné hors des dotfiles :

    git clone https://github.com/Yujonpradhananga/Persona-Quickshell ~/shells/Persona-Quickshell

Service : `persona-shell.service` (paquet `systemd`). Il est en conflit avec
`quickshell.service` et `quickshell-ctrl.service` : démarrer l'un arrête l'autre.


Mes corrections (retrait de cava, polices Bebas Neue et Montserrat Light sous licence OFL, police de `Options.qml`) sont dans `patches/persona/`. Elles s'appliquent sur le commit `6bb02aa` du dépôt original :

    cd ~/shells/Persona-Quickshell
    git checkout -b daelinf 6bb02aa
    git am ~/dotfiles/patches/persona/*.patch

Pour en ajouter une nouvelle après un commit sur la branche `daelinf` :

    git format-patch main..daelinf --binary -o ~/dotfiles/patches/persona/

## Logos fastfetch (non inclus : images d'autres artistes)

Curseur de Teto : `tetoW` (archive `teto curso.gz`), à extraire dans `~/.local/share/icons`.

Une image par thème dans `~/assets-perso/fastfetch/<nom>.png` (par exemple `miku.png`, `nier.png`).
Les styles `braille` et `ascii` demandent le paquet `chafa`. Leurs configurations sont `braille.jsonc` et `ascii.jsonc` dans le paquet `fastfetch`. Le script `theme` choisit la bonne et vide le cache de fastfetch.

Polices du thème Persona (Bebas Neue, Montserrat), pour hyprlock et wlogout :

    mkdir -p ~/.local/share/fonts
    cp ~/shells/Persona-Quickshell/Assets/fonts/*.ttf ~/.local/share/fonts/
    fc-cache -f

Banque d'images : si `~/assets-perso/banque/` contient des images (`.png`, `.jpg`, `.jpeg`, `.webp`), chaque nouveau terminal en tire une au hasard, avec un style au hasard : image ou braille (ascii retiré du tirage pour l'instant, à rajouter dans `fish_greeting.fish`). Un sous-dossier au nom d'un thème (par exemple `banque/nier/`) remplace la banque générale pour ce thème. Banque vide : logo du thème, comme avant.

## Curseurs à installer à la main (non inclus : œuvres d'autres artistes)

Dans `~/.local/share/icons/` :

- `miku-cursor-linux` (thème miku) : par supermariofps, d'après un pack de petit devil, sur store.kde.org (usage personnel)
- `saber-honkai-cursors` (futur thème Fate)
- `Femme_Soule` (futur thème Femme Soule) : par @Erminest, téléchargement officiel sur https://vgen.co/ErminestFemme_Soule/ (usage personnel uniquement, ne pas redistribuer)

Le curseur `YoRHa` (thème nier) est inclus et reconstructible avec `cursors-src/yorha/build.sh`.





Get loose, swayin' side to side, to live so stiff is suicide
Get loose, aged like ancient wine, there ain't shit you can truly hide
Get loose, let inhibitions slide, you're losing to your precious pride
Get loose, just my kinda night, turn up and do it over tomorrow
