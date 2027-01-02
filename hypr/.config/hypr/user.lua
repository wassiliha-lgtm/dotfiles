-- ══════════════════════════════════════════════
-- User overrides (converted from user.conf)
-- Loaded via require("user") from hyprland.lua
-- ══════════════════════════════════════════════

-- Animations
hl.curve("specialWorkSwitch", { type = "bezier", points = { { 0.05, 0.7 }, { 0.1, 1 } } })
hl.curve("emphasizedAccel", { type = "bezier", points = { { 0.3, 0 }, { 0.8, 0.15 } } })
hl.curve("emphasizedDecel", { type = "bezier", points = { { 0.05, 0.7 }, { 0.1, 1 } } })
hl.curve("standard", { type = "bezier", points = { { 0.2, 0 }, { 0, 1 } } })

hl.animation({ leaf = "layersIn", enabled = false, speed = 5, bezier = "emphasizedDecel", style = "slide" })
hl.animation({ leaf = "layersOut", enabled = false, speed = 4, bezier = "emphasizedAccel", style = "slide" })
hl.animation({ leaf = "fadeLayers", enabled = false, speed = 5, bezier = "standard" })
hl.animation({ leaf = "windowsIn", enabled = false, speed = 5, bezier = "emphasizedDecel" })
hl.animation({ leaf = "windowsOut", enabled = false, speed = 3, bezier = "emphasizedAccel" })
hl.animation({ leaf = "windowsMove", enabled = false, speed = 6, bezier = "standard" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 5, bezier = "standard" })
hl.animation({
  leaf = "specialWorkspace",
  enabled = false,
  speed = 4,
  bezier = "specialWorkSwitch",
  style =
  "slidefadevert 15%"
})
hl.animation({ leaf = "fade", enabled = false, speed = 6, bezier = "standard" })
hl.animation({ leaf = "fadeDim", enabled = false, speed = 6, bezier = "standard" })
hl.animation({ leaf = "border", enabled = false, speed = 6, bezier = "standard" })

-- Decoration & animation override
hl.config({
  decoration = {
    blur = {
      enabled = false,
      new_optimizations = true,
    },
    shadow = {
      enabled = false,
    },
  },
  animations = {
    enabled = false,
  },
})

-- Extra binds
hl.bind("SUPER + ALT + Space", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + ALT + Space", hl.dsp.window.resize({ x = 1100, y = 980 }))
hl.bind("SUPER + ALT + Space", hl.dsp.window.center())

hl.bind("SUPER + ALT + H", hl.dsp.window.resize({ x = -30, y = 0, relative = true }), { repeating = true })
hl.bind("SUPER + ALT + J", hl.dsp.window.resize({ x = 0, y = 30, relative = true }), { repeating = true })
hl.bind("SUPER + ALT + K", hl.dsp.window.resize({ x = 0, y = -30, relative = true }), { repeating = true })
hl.bind("SUPER + ALT + L", hl.dsp.window.resize({ x = 30, y = 0, relative = true }), { repeating = true })
hl.bind("CTRL + ALT + H", hl.dsp.focus({ direction = "left" }))
hl.bind("CTRL + ALT + J", hl.dsp.focus({ direction = "down" }))
hl.bind("CTRL + ALT + K", hl.dsp.focus({ direction = "up" }))
hl.bind("CTRL + ALT + L", hl.dsp.focus({ direction = "right" }))

-- 3-finger swipe workspace switching
hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})
hl.config({ input = { kb_layout = "fr" } })

-- Si l'écran de verrouillage plante, un nouveau hyprlock peut reprendre la main
hl.config({ misc = { allow_session_lock_restore = true } })

-- Verrouillage avec hyprlock (le verrou de Unit-4 n'est pas un vrai verrou)
-- SUPER + Escape = SUPER + Verr Maj, puisque Unit-4 transforme Verr Maj en Échap
hl.bind("SUPER + L", hl.dsp.exec_cmd("loginctl lock-session"))
hl.bind("SUPER + Escape", hl.dsp.exec_cmd("loginctl lock-session"))
-- Mise en veille : hypridle verrouille avant de dormir
hl.bind("SUPER + SHIFT + L", hl.dsp.exec_cmd("systemctl suspend"))
-- Menu d'extinction (verrouiller, déconnecter, veille, redémarrer, éteindre)
hl.bind("SUPER + SHIFT + Escape", hl.dsp.exec_cmd("wlogout -b 5"))

-- Espaces de travail en AZERTY (rangée du haut : & é " ' ( - è _ ç à)
local azerty = { "ampersand", "eacute", "quotedbl", "apostrophe", "parenleft",
                 "minus", "egrave", "underscore", "ccedilla", "agrave" }
for i, key in ipairs(azerty) do
  hl.bind("SUPER + " .. key, hl.dsp.focus({ workspace = i }))
  hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end
hl.bind("SUPER + Space", hl.dsp.exec_cmd("~/.local/bin/lanceur"))

-- Spotify (SUPER + M) : lance spotify-launcher, ou affiche/cache Spotify s'il tourne déjà
hl.bind("SUPER + M", hl.dsp.exec_cmd([[pgrep -x spotify >/dev/null && hyprctl dispatch "hl.dsp.workspace.toggle_special('spotify')" || spotify-launcher]]))

-- Navigateur (SUPER + W) : Firefox au lieu de Zen
hl.bind("SUPER + W", hl.dsp.exec_cmd("firefox"))

-- Spotify : flottant et centré sur son espace spécial
hl.window_rule({
  match  = { class = "Spotify" },
  float  = true,
  size   = { "(monitor_w*0.8)", "(monitor_h*0.85)" },
  center = true,
  workspace = "special:spotify silent",
})

-- Sélecteur de fonds d'écran : skwd-wall (remplace celui d'Unit-4)
hl.bind("SUPER + P", hl.dsp.exec_cmd("~/.local/bin/selecteur"))
-- Thème suivant (script ~/.local/bin/theme)
hl.bind("SUPER + SHIFT + T", hl.dsp.exec_cmd("~/.local/bin/theme suivant"))
-- Réglages Hyprland du thème en cours :

-- Thème en cours : lit ~/.cache/theme-actuel, puis
--   1. charge ~/dotfiles/themes/<nom>/hypr.lua (contours, arrondis…)
--   2. lit ~/dotfiles/themes/<nom>/curseur ("NOM TAILLE") et l'impose dès le démarrage
local home = os.getenv("HOME")
local actuel = io.open(home .. "/.cache/theme-actuel", "r")
if actuel then
  local nom = actuel:read()
  actuel:close()
  local dossier = home .. "/dotfiles/themes/" .. nom

  local present = io.open(dossier .. "/hypr.lua", "r")
  if present then
    present:close()
    pcall(dofile, dossier .. "/hypr.lua")   -- une erreur dans le thème ne casse pas toute la config
  end

  local fichier_curseur = io.open(dossier .. "/curseur", "r")
  if fichier_curseur then
    local ligne = fichier_curseur:read() or ""
    fichier_curseur:close()
    local nom_curseur, taille = ligne:match("(%S+)%s+(%d+)")
    if nom_curseur then
      hl.env("XCURSOR_THEME", nom_curseur)   -- remplace le Bibata imposé par le système
      hl.env("XCURSOR_SIZE", taille)
    end
  end
end
