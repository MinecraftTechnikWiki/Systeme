# Punkte-Ziele werden gelöscht.
scoreboard objectives remove PZHungS.2Zeit

scoreboard objectives remove PZHungS.2Trinken

scoreboard objectives remove PZHungS.2WasFl
scoreboard objectives remove PZHungS.2Milch
scoreboard objectives remove PZHungS.2Ragout
scoreboard objectives remove PZHungS.2PilzS
scoreboard objectives remove PZHungS.2Bortsch
scoreboard objectives remove PZHungS.2Melone

# Der Spieler wird in den Kreativmodus gesetzt.
gamemode creative @a[distance=..15,gamemode=!creative]

# Eventuell vorhandene Effekte werden wieder entfernt.
effect clear @a[distance=..15,nbt={active_effects:[{}]}]

# Das Etikett wird entfernt, falls es vorhanden war.
tag @a[tag=EtiHungS.2HaelfteWasser] remove EtiHungS.2HaelfteWasser

# Alle Nahrungsmittel werden wieder entfernt.
clear @a *[minecraft:custom_data~{EigHungS.2Alle:true}]

clear @a[distance=..25] minecraft:bowl
clear @a[distance=..25] minecraft:bucket
clear @a[distance=..25] minecraft:glass_bottle

# Falls die Nahrungsmittel auf den Boden geworfen sind, werden sie ebenfalls entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigHungS.2Alle:true}] run kill @s
