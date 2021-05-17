# Alle Spieler die den ersten Auftrag komplett erfüllt haben, erhalten eine Titel-Nachricht für den zweiten.
title @a[advancements={auftrag-system:vp1auftrag_1_handel=true}] title ["",{"text":"Die Suche geht weiter..."}]
title @a[advancements={auftrag-system:vp1auftrag_1_handel=true}] subtitle ["",{"text":"Finde Klaus den Schmied","color":"yellow","bold":true}]

# Er erhallen Geräusche und erscheinen Explosionspartikel und danach wird durch einen Konstruktionsblock der neu eingerichtete Garten von Ralf geladen und platziert.
execute at @e[type=minecraft:villager,tag=EtiAufS.p1Ralf] run playsound minecraft:block.barrel.close master @a[distance=..25]
execute at @e[type=minecraft:villager,tag=EtiAufS.p1Ralf] run particle minecraft:explosion_emitter ~ ~ ~ 0 0 0 0 1 force @r[distance=..25]
execute at @e[type=minecraft:villager,tag=EtiAufS.p1Ralf] run setblock ~ ~-1 ~ minecraft:structure_block{mode:"LOAD",posX:-3,posY:0,posZ:-3,name:"auftrag-system:vp1garten"} replace
execute at @e[type=minecraft:villager,tag=EtiAufS.p1Ralf] run setblock ~ ~-1 ~1 minecraft:redstone_block replace

# An der Position des Rüstungsständers für den zweiten Auftrag, erscheint Klaus, der Schmied und ein Schmiedetisch.
execute at @e[type=minecraft:armor_stand,tag=EtiAufS.p1Auftrag2,limit=1] run summon minecraft:villager ~ ~ ~ {Silent:true,Invulnerable:true,CanPickUpLoot:false,PersistenceRequired:true,CustomName:'{"text":"wahr","color":"green","bold":true}',Tags:["EtiAufS.p1Alle","EtiAufS.p1Klaus"],VillagerData:{level:2147483647},Offers:{Recipes:[]},Attributes:[{Name:"minecraft:generic.movement_speed",Base:"0f"}],Passengers:[{id:"minecraft:armor_stand",Small:true,Invisible:true,CustomNameVisible:true,CustomName:'{"text":"Klaus","bold":true}',Tags:["EtiAufS.p1Alle","EtiAufS.p1Name"],Passengers:[{id:"minecraft:armor_stand",Small:true,Invisible:true,CustomNameVisible:true,CustomName:'{"text":"Auftrag!","underlined":true,"color":"green","bold":true}',Tags:["EtiAufS.p1Alle","EtiAufS.p1Auftrag"]}]}]}
execute at @e[type=minecraft:armor_stand,tag=EtiAufS.p1Auftrag2,limit=1] align xyz run setblock ~ ~ ~-1 minecraft:smithing_table replace
