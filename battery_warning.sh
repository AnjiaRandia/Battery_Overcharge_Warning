#!/bin/bash

while true
    do
        export DISPLAY=:1
	export XAUTHORITY=/run/user/1000/gdm/Xauthority
        battery_level=`cat /sys/class/power_supply/BAT0/capacity`
        battery_status=`cat /sys/class/power_supply/BAT0/status`
        if [ $battery_status = "Charging" ] && [ $battery_level -ge 80 ];
        then
           #notify-send -u critical "Battery > 80, Unplug charger!"
            #zenity --warning --text="Battery > 80, Unplug charger!" --ellipsize
            yad --text="\n<b><big>Unplug your charger!</big></b>" --title="急まぞく注意！！" --image /mnt/364E6D864E6D3FAB/Files/pics/mazokuemojis/"待机(1).gif"  --button=OK --center --width=250 --height=150 --borders=12 --text-align=center --justify=center

        fi

        if [ $battery_status = "Discharging" ] && [ $battery_level -le 40 ];
        then
            #zenity --warning --text="Battery ~ 30, Please Charge!" --ellipsize
            #notify-send -u critical "Battery ~ 30, Please Charge!"
            yad --text="\n\n<b><big>Plug your charger! Battery is ~30 </big></b>" --title="急まぞく注意！！" --image /mnt/364E6D864E6D3FAB/Files/pics/mazokuemojis/指.gif  --button=OK --center --width=250 --height=150 --borders=12 --text-align=center --justify=center
        fi

        sleep 120
    done
