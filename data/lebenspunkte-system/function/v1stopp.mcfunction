# Die Punkte-Ziele werden entfernt.
scoreboard objectives remove PZLebP.1Leben
scoreboard objectives remove PZLebP.1Vergl

# Die Spawn-Eier werden aus den Inventaren der Spieler entfernt.
clear @a *[minecraft:custom_data~{EigLebP.1Alle:true}]

# Alle Tiere die gespawnt wurden, werden entfernt.
kill @e[tag=EtiLebP.1Alle]
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigLebP.1Alle:true}] run kill @s
