# Das Punktestand-Ziel wird entfernt.
scoreboard objectives remove PZTeleP.3Nr

# Teleporter die sich noch im Inventar befinden, werden gelöscht.
clear @a[distance=..50] minecraft:armor_stand{EigTeleP.3Alle:true}
gamemode creative @a[distance=..50,gamemode=adventure]

# Die Teleporter werden entfernt.
execute at @e[type=minecraft:armor_stand,tag=EtiTeleP.3Teleporter] run fill ~-2 ~ ~-2 ~2 ~ ~2 minecraft:air replace

# Die Drops bekommen ein Etikett und alle mit diesem werden entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigTeleP.3Alle:true} } }] add EtiTeleP.3Alle
kill @e[tag=EtiTeleP.3Alle]

# Der Chunk wird deaktiviert.
forceload remove ~ ~
