# Die Punkte-Ziele werden wieder gelöscht.
scoreboard objectives remove PZAufS.p1Reden
scoreboard objectives remove PZAufS.p1Handel

scoreboard objectives remove PZAufS.p1Auftrag
scoreboard objectives remove PZAufS.p1Nachr
scoreboard objectives remove PZAufS.p1Ausl

# Die Bossleiste wird entfernt
bossbar remove auftrag-system:vp1sammeln

# Die Spieler in einem Umkreis von 25 Metern werden wieder in den Kreativmodus gesetzt.
gamemode creative @a[distance=..25,gamemode=!creative]

# Alle Gegenstände im Verlauf der Handlung werden wieder gelöscht.
clear @a *[minecraft:custom_data~{EigAufS.p1Alle:true}]

# An der Position des Rüstungsständers, wird die Teleporter-Konstruktion gelöscht.
execute at @e[type=minecraft:text_display,tag=EtiAufS.p1Teleporter,sort=nearest,limit=1] run fill ~-8 ~-3 ~-8 ~8 ~15 ~8 minecraft:air replace

# Die Auftragsgebiete werden wieder gelöscht.
fill ~ ~ ~-50 ~-32 ~29 ~-18 minecraft:air replace
fill ~1 ~ ~-50 ~33 ~29 ~-18 minecraft:air replace
fill ~1 ~ ~-51 ~33 ~29 ~-83 minecraft:air replace
fill ~ ~ ~-51 ~-32 ~29 ~-83 minecraft:air replace

fill ~ ~29 ~-50 ~-32 ~58 ~-18 minecraft:air replace
fill ~1 ~29 ~-50 ~33 ~58 ~-18 minecraft:air replace
fill ~1 ~29 ~-51 ~33 ~58 ~-83 minecraft:air replace
fill ~ ~29 ~-51 ~-32 ~58 ~-83 minecraft:air replace

# Alle Fortschritte im Verlauf der Handlung werden entfernt.
advancement revoke @a[advancements={auftrag-system:vp1auftrag=true}] from auftrag-system:vp1auftrag

# Drops, Leinenknoten und der Eisengolem werden entfernt.
execute positioned ~-32 ~ ~-83 run kill @e[type=minecraft:item,dx=64,dy=64,dz=64]
execute positioned ~-32 ~ ~-83 run kill @e[type=minecraft:leash_knot,dx=64,dy=64,dz=64]
execute positioned ~-32 ~ ~-83 run kill @e[type=minecraft:iron_golem,dx=64,dy=64,dz=64]
execute at @e[type=minecraft:text_display,tag=EtiAufS.p1Teleporter,sort=nearest,limit=1] positioned ~-10 ~-4 ~-10 run kill @e[dx=20,dy=20,dz=20,type=minecraft:item]

# Alle Objekte für das System werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigAufS.p1Alle:true}] run kill @s
kill @e[tag=EtiAufS.p1Alle]

# Der dauerhaft geladene Chunk wird wieder deaktiviert.
forceload remove ~ ~

# Nur wenn die Partikelwolke von der Einschaltsicherung nicht vorhanden ist, wird eine Nachricht ausgegeben.
execute unless entity @e[type=minecraft:area_effect_cloud,tag=EtiAufS.p1Start] run tellraw @a[distance=..25] ["Auftrag-System.erweitert.1:\n",{"text":"Das Auftrag-System wurde entfernt!","bold":true}]
