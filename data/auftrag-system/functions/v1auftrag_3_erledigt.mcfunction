# Holzgeräusche und Explosionspartikel erscheinen, damit im Anschluss der Zaun entstehen kann.
execute at @e[type=minecraft:villager,tag=EtiAufS.1Bill] run playsound minecraft:block.barrel.close master @a[distance=..25]
execute at @e[type=minecraft:villager,tag=EtiAufS.1Bill] run particle minecraft:explosion_emitter ~ ~ ~ 0 0 0 0 1 force @r[distance=..25]
execute at @e[type=minecraft:villager,tag=EtiAufS.1Bill] run fill ~-3 ~ ~-3 ~3 ~ ~3 minecraft:oak_fence replace
execute at @e[type=minecraft:villager,tag=EtiAufS.1Bill] run fill ~-2 ~ ~-2 ~2 ~ ~2 minecraft:air replace
execute at @e[type=minecraft:villager,tag=EtiAufS.1Bill] run setblock ~3 ~ ~ minecraft:oak_fence_gate[facing=east,open=true] replace

# Titelnachricht für das Erledigen der Aufträge.
title @a[advancements={auftrag-system:v1auftrag_3_handel=true}] title ["",{"text":"Aufträge geschafft"}]
title @a[advancements={auftrag-system:v1auftrag_3_handel=true}] subtitle ["",{"text":"Schließe alles ab!","color":"yellow","bold":true}]
