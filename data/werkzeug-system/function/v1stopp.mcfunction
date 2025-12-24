# Punkte-Ziele werden entfernt.
scoreboard objectives remove PZWerkS.1Verz

scoreboard objectives remove PZWerkS.1Weizen
scoreboard objectives remove PZWerkS.1Karotte
scoreboard objectives remove PZWerkS.1Kartoff
scoreboard objectives remove PZWerkS.1Bete

# Hacken und eventuell aufgenommene Feldfrüchte werden entfernt.
clear @a *[minecraft:custom_data~{EigWerkS.1Alle:true}]
clear @a[distance=..25] #minecraft:villager_picks_up
clear @a[distance=..25] minecraft:poisonous_potato

# Den Spielmodus auf Kreativ setzen.
gamemode creative @a[distance=..25,gamemode=!creative]

# Feldfrüchte und Ackerböden werden um die Befehlsquelle entfernt.
fill ~-16 ~1 ~-16 ~16 ~1 ~16 minecraft:air replace #minecraft:crops
fill ~-16 ~ ~-16 ~16 ~ ~16 minecraft:air replace minecraft:water
fill ~-16 ~ ~-16 ~16 ~ ~16 minecraft:air replace minecraft:dirt
fill ~-16 ~ ~-16 ~16 ~ ~16 minecraft:air replace minecraft:farmland

# Die herumliegenden Feldfrüchte werden entfernt.
execute as @e[distance=..25,type=minecraft:item] if items entity @s contents #minecraft:villager_picks_up run kill @s
execute as @e[distance=..25,type=minecraft:item] if items entity @s contents minecraft:poisonous_potato run kill @s
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigWerkS.1Alle:true}] run kill @s
kill @e[tag=EtiWerkS.1Alle]
