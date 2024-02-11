# Die Punkte-Ziele werden entfernt.
scoreboard objectives remove PZLebP.2Leben
scoreboard objectives remove PZLebP.2Vergl

# Alle neun Mannschaften werden wieder entfernt.
team remove TMLebP.2Leb100
team remove TMLebP.2Leb90
team remove TMLebP.2Leb80
team remove TMLebP.2Leb70
team remove TMLebP.2Leb60
team remove TMLebP.2Leb50
team remove TMLebP.2Leb40
team remove TMLebP.2Leb30
team remove TMLebP.2Leb20
team remove TMLebP.2Leb10

# Die Spawn-Eier in den Inventaren der Spieler werden entfernt.
clear @a minecraft:tropical_fish_spawn_egg{EigLebP.2Alle:true}
clear @a minecraft:dolphin_spawn_egg{EigLebP.2Alle:true}
clear @a minecraft:axolotl_spawn_egg{EigLebP.2Alle:true}
clear @a minecraft:glow_squid_spawn_egg{EigLebP.2Alle:true}
clear @a minecraft:frog_spawn_egg{EigLebP.2Alle:true}

# Alle Kreaturen und eventuell auf den Boden geworfene Spawn-Eier werden gelöscht.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigLebP.2Alle:true} } }] add EtiLebP.2Alle
kill @e[tag=EtiLebP.2Alle]
