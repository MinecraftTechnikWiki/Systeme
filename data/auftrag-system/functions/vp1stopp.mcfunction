# Die Punkte-Ziele werden wieder gelöscht.
scoreboard objectives remove PZAufS.p1Reden
scoreboard objectives remove PZAufS.p1Handel

scoreboard objectives remove PZAufS.p1Auftrag
scoreboard objectives remove PZAufS.p1Nachr
scoreboard objectives remove PZAufS.p1Ausl

# Die Spieler in einem Umkreis von 25 Metern werden wieder in den Kreativmodus gesetzt.
gamemode creative @a[distance=..25,gamemode=!creative]

# Alle Gegenstände im Verlauf der Handlung werden wieder gelöscht.
clear @a minecraft:shears{EigAufS.p1Alle:true}
clear @a minecraft:beetroot_seeds{EigAufS.p1Alle:true}
clear @a minecraft:wheat_seeds{EigAufS.p1Alle:true}
clear @a minecraft:iron_hoe{EigAufS.p1Alle:true}
clear @a minecraft:bone_meal{EigAufS.p1Alle:true}
clear @a minecraft:chest{EigAufS.p1Alle:true}
clear @a minecraft:bread{EigAufS.p1Alle:true}
clear @a minecraft:apple{EigAufS.p1Alle:true}
clear @a minecraft:leather_chestplate{EigAufS.p1Alle:true}
clear @a minecraft:iron_chestplate{EigAufS.p1Alle:true}
clear @a minecraft:carved_pumpkin{EigAufS.p1Alle:true}
clear @a minecraft:iron_block{EigAufS.p1Alle:true}

# An der Position des Rüstungsständers, wird die Teleporter-Konstruktion gelöscht.
execute at @e[type=minecraft:armor_stand,tag=EtiAufS.p1Portal] run fill ~-2 ~ ~-2 ~2 ~ ~2 minecraft:air replace

# Alle Objekte für das System werden entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigAufS.p1Alle:true} } }] add EtiAufS.p1Alle
kill @e[tag=EtiAufS.p1Alle]

# Die Auftragsgebiete werden wieder gelöscht.
fill ~ ~ ~-50 ~-32 ~29 ~-18 minecraft:air replace
fill ~1 ~ ~-50 ~33 ~29 ~-18 minecraft:air replace
fill ~1 ~ ~-51 ~33 ~29 ~-83 minecraft:air replace
fill ~ ~ ~-51 ~-32 ~29 ~-83 minecraft:air replace

fill ~ ~29 ~-50 ~-32 ~58 ~-18 minecraft:air replace
fill ~1 ~29 ~-50 ~33 ~58 ~-18 minecraft:air replace
fill ~1 ~29 ~-51 ~33 ~58 ~-83 minecraft:air replace
fill ~ ~29 ~-51 ~-32 ~58 ~-83 minecraft:air replace

#Alle Fortschritte im Verlauf der Handlung werden entfernt.
advancement revoke @a[advancements={auftrag-system:vp1auftrag=true}] from auftrag-system:vp1auftrag

# Drops, Leinenknoten und der Eisengolem werden entfernt.
execute positioned ~-32 ~ ~-83 run kill @e[type=minecraft:item,dx=64,dy=64,dz=64]
execute positioned ~-32 ~ ~-83 run kill @e[type=minecraft:leash_knot,dx=64,dy=64,dz=64]
execute positioned ~-32 ~ ~-83 run kill @e[type=minecraft:iron_golem,dx=64,dy=64,dz=64]

# Der dauerhaft geladene chunk wird wieder deaktiviert.
forceload remove ~ ~
