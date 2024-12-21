# Alle Spieler die den zweiten Auftrag komplett erledigt haben, erhalten die Titel-Nachricht für den dritten Auftrag.
title @a[advancements={auftrag-system:vp1auftrag_2_handel=true}] title ["",{"text":"Schafe und Mine..."}]
title @a[advancements={auftrag-system:vp1auftrag_2_handel=true}] subtitle ["",{"text":"Besorge Wolle und Rüstungen","color":"yellow","bold":true}]

# Es ertönen Geräusche und Explosionspartikel um danach einen Konstruktionsblock zu laden, der einen Mineneingang lädt.
execute at @e[type=minecraft:marker,tag=EtiAufS.p1Auftrag3,limit=1] run playsound minecraft:block.barrel.close master @a[distance=..25]
execute at @e[type=minecraft:marker,tag=EtiAufS.p1Auftrag3,limit=1] run particle minecraft:explosion_emitter ~ ~ ~ 0 0 0 0 1 force @r[distance=..25]
execute at @e[type=minecraft:marker,tag=EtiAufS.p1Auftrag3,limit=1] run setblock ~4 ~-1 ~-2 minecraft:structure_block{mode:"LOAD",posX:-3,posY:0,posZ:-3,name:"auftrag-system:vp1mine"} replace
execute at @e[type=minecraft:marker,tag=EtiAufS.p1Auftrag3,limit=1] run setblock ~4 ~ ~-2 minecraft:redstone_block replace

# An der Position des Rüstungsständers für den dritten Auftrag, wird Martin der Bergmann und Bernd der Schäfer, samt drei Schafen erzeugt.
execute at @e[type=minecraft:marker,tag=EtiAufS.p1Auftrag3,limit=1] run summon minecraft:villager ~4 ~ ~3 {Silent:true,Invulnerable:true,CanPickUpLoot:false,PersistenceRequired:true,CustomName:'{"text":"falsch","color":"red","bold":true}',Tags:["EtiAufS.p1Alle","EtiAufS.p1Martin"],VillagerData:{level:2147483647},Offers:{Recipes:[]},Attributes:[{Name:"minecraft:generic.movement_speed",Base:0.0d}],Passengers:[{id:"minecraft:armor_stand",Small:true,Invisible:true,CustomNameVisible:true,CustomName:'{"text":"Martin","bold":true}',Tags:["EtiAufS.p1Alle","EtiAufS.p1Name"],Passengers:[{id:"minecraft:armor_stand",Small:true,Invisible:true,CustomNameVisible:true,CustomName:'{"text":"Nichts!","underlined":true,"color":"red","bold":true}',Tags:["EtiAufS.p1Alle","EtiAufS.p1Auftrag"]}]}]}
execute at @e[type=minecraft:marker,tag=EtiAufS.p1Auftrag3,limit=1] align xyz run setblock ~4 ~ ~5 minecraft:stonecutter replace

execute at @e[type=minecraft:marker,tag=EtiAufS.p1Auftrag3,limit=1] run summon minecraft:villager ~-15 ~ ~ {Silent:true,Invulnerable:true,CanPickUpLoot:false,PersistenceRequired:true,CustomName:'{"text":"wahr","color":"green","bold":true}',Tags:["EtiAufS.p1Alle","EtiAufS.p1Bernd"],VillagerData:{level:2147483647},Offers:{Recipes:[]},Attributes:[{Name:"minecraft:generic.movement_speed",Base:0.0d}],Passengers:[{id:"minecraft:armor_stand",Small:true,Invisible:true,CustomNameVisible:true,CustomName:'{"text":"Bernd","bold":true}',Tags:["EtiAufS.p1Alle","EtiAufS.p1Name"],Passengers:[{id:"minecraft:armor_stand",Small:true,Invisible:true,CustomNameVisible:true,CustomName:'{"text":"Auftrag!","underlined":true,"color":"green","bold":true}',Tags:["EtiAufS.p1Alle","EtiAufS.p1Auftrag"]}]}]}

execute at @e[type=minecraft:marker,tag=EtiAufS.p1Auftrag3,limit=1] run summon minecraft:sheep ~-13 ~ ~-2 {CustomNameVisible:true,CustomName:'{"text":"Fluffi","bold":true}',DeathLootTable:"minecraft:empty",Tags:["EtiAufS.p1Alle","EtiAufS.p1Schaf"]}
execute at @e[type=minecraft:marker,tag=EtiAufS.p1Auftrag3,limit=1] run summon minecraft:sheep ~-15 ~ ~-2 {CustomNameVisible:true,CustomName:'{"text":"Flauschi","bold":true}',DeathLootTable:"minecraft:empty",Tags:["EtiAufS.p1Alle","EtiAufS.p1Schaf"]}
execute at @e[type=minecraft:marker,tag=EtiAufS.p1Auftrag3,limit=1] run summon minecraft:sheep ~-13 ~ ~ {CustomNameVisible:true,CustomName:'{"text":"Plüschi","bold":true}',DeathLootTable:"minecraft:empty",Tags:["EtiAufS.p1Alle","EtiAufS.p1Schaf"]}
