#!/bin/sh

STATE_FILE="/tmp/gammastep_on"

if [ -f "$STATE_FILE" ]; then
    # Reset screen color to default and remove state file
    gammastep -x
    rm -f "$STATE_FILE"
    dunstify -a "Display" -u low -h string:x-dunst-stack-tag:nightlight \
        "Night Light Disabled" "Nightlight is deactivated"
else
    # Apply night light and record state
    gammastep -O 4900 &
    touch "$STATE_FILE"
    dunstify -a "Display" -u low -h string:x-dunst-stack-tag:nightlight \
        "Night Light Enabled" "NightLight is active"
fi
