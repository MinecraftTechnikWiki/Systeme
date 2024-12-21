# Die Punkte-Ziele werden entfernt.
scoreboard objectives remove PZZonS.1Ausl
scoreboard objectives remove PZZonS.1Groes
scoreboard objectives remove PZZonS.1Nr
scoreboard objectives remove PZZonS.1ZonenNr
scoreboard objectives remove PZZonS.1Rang

# Das Team wird wieder entfernt.
team remove TMZonS.1KeinPvP

# Der Spielmodus wird auf Kreativ gesetzt
gamemode creative @a[distance=..25,gamemode=!creative]

# Spielern werden 30 Erfahrungsstufen abgezogen.
experience add @a[distance=..25] -30 levels

# Der Rüstungsständer wird aus dem Inventar aller Spieler gelöscht.
clear @a minecraft:armor_stand[minecraft:custom_data~{EigZonS.1Alle:true}]

# Die eventuell vorhandenen Etiketten werden entfernt.
tag @a[tag=EtiZonS.1Nachricht] remove EtiZonS.1Nachricht
tag @a[tag=EtiZonS.1Auswahl] remove EtiZonS.1Auswahl
tag @a[tag=EtiZonS.1Loeschen] remove EtiZonS.1Loeschen

# Das Schild an der Position der Partikelwolke wird entfernt.
execute at @e[tag=EtiZonS.1Schild] run setblock ~ ~ ~ minecraft:air replace

# Rüstungsständer auf dem Boden oder platzierte Rüstungsständer werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigZonS.1Alle:true}] run kill @s
kill @e[tag=EtiZonS.1Alle]

# Der dauerhaft geladene Chunk wird deaktiviert.
forceload remove ~ ~
