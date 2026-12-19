#!/bin/bash

CONFIG_DIR="$HOME/.config"
TERM_EMU="/usr/local/bin/st"

MENU_ITEMS="dwm
st
slock
slstatus
fish
scripts
rofi
dunst
nvim
sway
gtk-2.0
gtk-3.0
yazi
fastfetch
waybar
startpage
starship
xinitrc"

SELECTION=$(echo "$MENU_ITEMS" | rofi -dmenu -i -p "Config:")

if [ -z "$SELECTION" ]; then
    exit 0
fi

case "$SELECTION" in
    "dwm")
        FINAL_TARGET="$CONFIG_DIR/suckless/dwm/config.h"
        ;;
    "st")
        FINAL_TARGET="$CONFIG_DIR/suckless/st/config.h"
        ;;
    "gtk-2.0")
        FINAL_TARGET="$CONFIG_DIR/gtk-2.0/gtkrc"
        ;;
    "gtk-3.0")
        FINAL_TARGET="$CONFIG_DIR/gtk-3.0/gtk.css"
        ;;
    "slock")
        FINAL_TARGET="$CONFIG_DIR/suckless/slock/config.h"
        ;;
    "slstatus")
        FINAL_TARGET="$CONFIG_DIR/suckless/slstatus/config.h"
        ;;
    "fish")
        FINAL_TARGET="$CONFIG_DIR/fish/config.fish"
        ;;
    "sway")
        FINAL_TARGET="$CONFIG_DIR/sway/config"
        ;;
    "xinitrc")
        FINAL_TARGET="/home/mrijann/.xinitrc"
        ;;
    "rofi")
        FINAL_TARGET="$CONFIG_DIR/rofi/config.rasi"
        ;;
    "dunst")
        FINAL_TARGET="$CONFIG_DIR/dunst/dunstrc"
        ;;
    "nvim")
        FINAL_TARGET="$CONFIG_DIR/nvim/lua/"
        ;;
    "startpage")
        FINAL_TARGET="$CONFIG_DIR/startpage/startpage.html"
        ;;
    "fastfetch")
        FINAL_TARGET="$CONFIG_DIR/fastfetch/config.jsonc"
        ;;
    "yazi")
        YAZI_ITEMS="yazi.toml
keymap.toml
theme.toml"
        FILE_SELECTION=$(echo "$YAZI_ITEMS" | rofi -dmenu -i -p "Yazi:")
        if [ -z "$FILE_SELECTION" ]; then
            exit 0 
        fi
        FINAL_TARGET="$CONFIG_DIR/yazi/$FILE_SELECTION"
        ;;
    "starship.toml")
        FINAL_TARGET="$CONFIG_DIR/starship.toml"
        ;;
    "waybar")
        WAYBAR_ITEMS="config.jsonc
style.css"
        
        FILE_SELECTION=$(echo "$WAYBAR_ITEMS" | rofi -dmenu -i -p "Waybar:")
            
        if [ -z "$FILE_SELECTION" ]; then
            exit 0
        fi
        
        FINAL_TARGET="$CONFIG_DIR/waybar/$FILE_SELECTION"
        ;;
    "scripts")
        SCRIPT_ITEMS="volume.sh
bar.sh
config.sh
nightlight.sh
ss.sh"
        
        FILE_SELECTION=$(echo "$SCRIPT_ITEMS" | rofi -dmenu -i -p "Scripts:")
        
        if [ -z "$FILE_SELECTION" ]; then
            exit 0
        fi
        
        FINAL_TARGET="$CONFIG_DIR/scripts/$FILE_SELECTION"
        ;;
    *)
        exit 1
        ;;
esac

$TERM_EMU -e nvim "$FINAL_TARGET"
