# Starship lit l'invite du thème en cours (lien mis à jour par le script "theme")
if test -e ~/.cache/starship.toml
    set -gx STARSHIP_CONFIG ~/.cache/starship.toml
end
