# Das Punktestand-Ziel sowie das Team wird gelöscht
#scoreboard objectives remove PZZeiEin.2Klick
#team remove TMZeiEin.2Kol

clear @a minecraft:armor_stand{EigZeiEin.2Alle:true}
clear @a minecraft:stick{EigZeiEin.2Alle:true}

tag @a[tag=EtiZeiEin.2Auswahl] remove EtiZeiEin.2Auswahl

# Die Treppe und das Schild wird entfernt und der Esel, Dorfbewohner und alle Rüstungsständer werden gelöscht.
execute at @e[type=minecraft:marker,tag=EtiZeiEin.2Schild] run setblock ~ ~ ~ minecraft:air replace
#execute as @e[tag=EtiZeiEin.2Alle] at @s run teleport @s ~ ~-256 ~

tag @e[type=minecraft:item,nbt={Item:{tag:{EigZeiEin.2Alle:true} } }] add EtiZeiEin.2Alle
kill @e[tag=EtiZeiEin.2Alle]

forceload remove ~ ~
