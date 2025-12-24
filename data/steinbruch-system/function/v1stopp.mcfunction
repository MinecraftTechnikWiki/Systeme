# Die Punkte-Ziele werden entfernt.
scoreboard objectives remove PZStBrSy.1Wert
scoreboard objectives remove PZStBrSy.1Versetzen

# Alle Gegenstände, die für das Bohren benötigt wurden oder entstanden sind, werden gelöscht.
clear @a[nbt={Inventory:[{components:{"minecraft:custom_data":{EigStBrSy.1Alle:true} } } ] }] minecraft:granite
clear @a minecraft:armor_stand[minecraft:custom_data~{EigStBrSy.1Alle:true}]

# Das Gerüst wird gelöscht.
execute as @e[type=minecraft:armor_stand,tag=EtiStBrSy.1Geruest] at @s run fill ~-4 ~ ~-4 ~4 ~4 ~4 minecraft:air replace minecraft:oak_fence

# Die Felswand aus Granit wird entfernt
fill ~ ~ ~-19 ~20 ~20 ~-39 minecraft:air replace

# Die gedroppten Granit-Drops, sowie Gegenstände für das Steinbruch-System erhalten ein Etikett, sodass alle Objekte mit dem Etikett danach gelöscht werden.
execute positioned ~18 ~-1 ~ as @e[dx=39,dy=20,dz=20,type=minecraft:item] if items entity @s contents minecraft:granite run kill @s
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigStBrSy.1Alle:true}] run kill @s
kill @e[tag=EtiStBrSy.1Alle]
