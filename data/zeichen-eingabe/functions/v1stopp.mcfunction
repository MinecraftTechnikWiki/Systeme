# Das Punktestand-Ziel wird wieder gelöscht.
scoreboard objectives remove PZZeiEin.1Ausl

tag @a[tag=EtiZeiEin.1Auswahl] remove EtiZeiEin.1Auswahl

clear @a minecraft:stick{EigZeiEin.1Alle:true}

# Der Markierer wird entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigZeiEin.1Alle:true} } }] add EtiZeiEin.1Alle
kill @e[tag=EtiZeiEin.1Alle]

forceload remove ~ ~