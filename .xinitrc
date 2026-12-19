#!/bin/sh
cd ~/

export LANG=en_US.UTF-8  
export LC_ALL=en_US.UTF-8

setxkbmap -option caps:swapescape
xsetroot -cursor_name left_ptr

/usr/local/bin/slstatus  &

feh --bg-fill ~/.config/fall1.png
brightnessctl setbrightness 100
picom --backend glx --vsync &

exec /usr/local/bin/dwm > ~/.dwm.log 2>&1
