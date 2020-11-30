# Die Punkte-Ziele werden entfernt.
scoreboard objectives remove PZAufS.1Reden
scoreboard objectives remove PZAufS.1Handel
scoreboard objectives remove PZAufS.1Nachr
scoreboard objectives remove PZAufS.1Auftrag

# Der Spieler wird wieder in den Kreativmodus gesetzt.
gamemode creative @a[distance=..25,gamemode=!creative]

# Alle Blöcke die im Laufe der Aufträge platziert wurden, werden wieder entfernt.
execute at @e[type=minecraft:villager,tag=EtiAufS.1Alle] run fill ~ ~ ~-5 ~ ~ ~-6 minecraft:air replace
execute at @e[type=minecraft:villager,tag=EtiAufS.1Bill] run fill ~-3 ~ ~-3 ~3 ~ ~3 minecraft:air replace

# Alle Dorfbewohner werden entfernt.
kill @e[tag=EtiAufS.1Alle]

# Spielern werden Smaragde, Pilzsuppen und Erfahrungspunkte entfernt.
clear @a[distance=..25] minecraft:emerald
clear @a[distance=..25] minecraft:mushroom_stew
experience add @a[distance=..25] -15 points

# Alle Fortschritte, von der Wurzel ausgehend, werden entfernt.
advancement revoke @a[advancements={auftrag-system:v1auftrag=true}] from auftrag-system:v1auftrag

# Der dauerhaft aktive Chunk wird wieder deaktiviert.
forceload remove ~ ~
