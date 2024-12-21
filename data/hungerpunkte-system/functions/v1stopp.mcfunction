# Punkte-Ziele werden gelöscht.
scoreboard objectives remove PZHungS.1GlEss

scoreboard objectives remove PZHungS.1Apfel
scoreboard objectives remove PZHungS.1GeSchfl
scoreboard objectives remove PZHungS.1Brot
scoreboard objectives remove PZHungS.1GeKabj

# Der Spieler wird in den Kreativmodus gesetzt.
gamemode creative @a[distance=..15,gamemode=!creative]

# Eventuell vorhandene Effekte werden entfernt.
effect clear @a[distance=..15,nbt={active_effects:[{}]}]

# Alle Nahrungsmittel die der Spieler noch nicht gegessen hatte, werden wieder entfernt.
clear @a *[minecraft:custom_data~{EigHungS.1Alle:true}]

# Falls Nahrungsmittel auf dem Boden geworfen wurden, werden sie ebenfalls gelöscht.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigHungS.1Alle:true}] run kill @s
