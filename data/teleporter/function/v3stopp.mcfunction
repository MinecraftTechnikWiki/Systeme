# Das Punkte-Ziel wird entfernt.
scoreboard objectives remove PZTeleP.3Nr

# Teleporter die sich noch im Inventar befinden, werden gelöscht.
clear @a[distance=..50] minecraft:armor_stand[minecraft:custom_data~{EigTeleP.3Alle:true}]
gamemode creative @a[distance=..50,gamemode=adventure]

# Die Teleporter werden entfernt.
execute at @e[type=minecraft:armor_stand,tag=EtiTeleP.3Teleporter] run fill ~-2 ~ ~-2 ~2 ~ ~2 minecraft:air replace

# Die Drops bekommen ein Etikett und alle mit diesem werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigTeleP.3Alle:true}] run kill @s
kill @e[tag=EtiTeleP.3Alle]

# Der Chunk wird deaktiviert.
forceload remove ~ ~
