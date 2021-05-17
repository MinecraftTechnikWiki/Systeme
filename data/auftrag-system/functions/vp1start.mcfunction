# Punkte-Ziele für alles, was mit den Aufträgen zu tun hat, werden erstellt.
scoreboard objectives add PZAufS.p1Reden minecraft.custom:minecraft.talked_to_villager ["Auftrag-System.erweitert.1: ",{"text":"Mit Dorfbewohner sprechen","bold":true}]
scoreboard objectives add PZAufS.p1Handel minecraft.custom:minecraft.traded_with_villager ["Auftrag-System.erweitert.1: ",{"text":"Mit dem Dorfbewohner gehandelt","bold":true}]

scoreboard objectives add PZAufS.p1Auftrag dummy ["Auftrag-System.erweitert.1: ",{"text":"Auftragsnummer","bold":true}]
scoreboard objectives add PZAufS.p1Nachr dummy ["Auftrag-System.erweitert.1: ",{"text":"Nachricht mit Dorfbewohnern","bold":true}]
scoreboard objectives add PZAufS.p1Ausl trigger ["Auftrag-System.erweitert.1: ",{"text":"Auslöser und Sammel-Aufträge","bold":true}]

# Konstruktionsblöcke für das Auftragsgebiet werden platziert und anschließend mit Redstone-Blöcken aktiviert.
setblock ~ ~ ~-50 minecraft:structure_block{mode:"LOAD",ignoreEntities:false,posX:-31,posY:0,posZ:0,name:"auftrag-system:vp1gebiet1"} replace
setblock ~ ~ ~-51 minecraft:structure_block{mode:"LOAD",ignoreEntities:false,posX:-31,posY:0,posZ:-31,name:"auftrag-system:vp1gebiet2"} replace
setblock ~1 ~ ~-51 minecraft:structure_block{mode:"LOAD",ignoreEntities:false,posX:0,posY:0,posZ:-31,name:"auftrag-system:vp1gebiet3"} replace
setblock ~1 ~ ~-50 minecraft:structure_block{mode:"LOAD",ignoreEntities:false,posX:0,posY:0,posZ:0,name:"auftrag-system:vp1gebiet4"} replace
fill ~ ~1 ~-50 ~1 ~1 ~-51 minecraft:redstone_block replace

setblock ~ ~32 ~-50 minecraft:structure_block{mode:"LOAD",ignoreEntities:false,posX:-31,posY:0,posZ:0,name:"auftrag-system:vp1gebiet5"} replace
setblock ~ ~32 ~-51 minecraft:structure_block{mode:"LOAD",ignoreEntities:false,posX:-31,posY:0,posZ:-31,name:"auftrag-system:vp1gebiet6"} replace
setblock ~1 ~32 ~-51 minecraft:structure_block{mode:"LOAD",ignoreEntities:false,posX:0,posY:0,posZ:-31,name:"auftrag-system:vp1gebiet7"} replace
setblock ~1 ~32 ~-50 minecraft:structure_block{mode:"LOAD",ignoreEntities:false,posX:0,posY:0,posZ:0,name:"auftrag-system:vp1gebiet8"} replace
fill ~ ~33 ~-50 ~1 ~33 ~-51 minecraft:redstone_block replace

# Ein Rüstungsständer wird erstellt, an dessen Position ein Teleporter erzeugt wird, um in das Auftragsgebiet zu gelangen.
summon minecraft:armor_stand ~ ~ ~10 {Small:true,Invisible:true,Tags:["EtiAufS.p1Alle","EtiAufS.p1Portal"]}
execute at @e[type=minecraft:armor_stand,tag=EtiAufS.p1Portal] run setblock ~ ~ ~ minecraft:structure_block{mode:"LOAD",posX:-2,posY:0,posZ:-2,name:"auftrag-system:vp1teleporter"} replace
execute at @e[type=minecraft:armor_stand,tag=EtiAufS.p1Portal] run setblock ~1 ~ ~ minecraft:redstone_block replace

# Der Gärtner Ralf wird erzeugt. Für die anderen Aufträge werden Rüstungsständer erstellt. Dort werden weitere Dorfbewohner erzeugt, sobald der Auftrag dazu aktiv wird.
summon minecraft:villager ~22 ~22 ~-46 {Silent:true,Invulnerable:true,CanPickUpLoot:false,PersistenceRequired:true,CustomName:'{"text":"wahr","color":"green","bold":true}',Tags:["EtiAufS.p1Alle","EtiAufS.p1Ralf"],VillagerData:{level:2147483647},Offers:{Recipes:[]},Attributes:[{Name:"minecraft:generic.knockback_resistance",Base:"1f"},{Name:"minecraft:generic.movement_speed",Base:"0f"}],Inventory:[{Slot:0b,id:"minecraft:wooden_hoe",Count:1b},{Slot:1b,id:"minecraft:wooden_hoe",Count:1b},{Slot:2b,id:"minecraft:wooden_hoe",Count:1b},{Slot:3b,id:"minecraft:wooden_hoe",Count:1b},{Slot:4b,id:"minecraft:wooden_hoe",Count:1b},{Slot:5b,id:"minecraft:wooden_hoe",Count:1b},{Slot:6b,id:"minecraft:wooden_hoe",Count:1b}],Passengers:[{id:"minecraft:armor_stand",Small:true,Invisible:true,CustomNameVisible:true,CustomName:'{"text":"Ralf","bold":true}',Tags:["EtiAufS.p1Alle","EtiAufS.p1Name"],Passengers:[{id:"minecraft:armor_stand",Small:true,Invisible:true,CustomNameVisible:true,CustomName:'{"text":"Auftrag!","underlined":true,"color":"green","bold":true}',Tags:["EtiAufS.p1Alle","EtiAufS.p1Auftrag"]}]}]}
execute at @e[type=minecraft:villager,tag=EtiAufS.p1Ralf] align xyz run setblock ~ ~ ~4 minecraft:composter replace

summon minecraft:armor_stand ~20 ~22.5 ~-66 {Small:true,Invisible:true,Tags:["EtiAufS.p1Alle","EtiAufS.p1Auftrag2"]}

summon minecraft:armor_stand ~6 ~14.5 ~-59 {Small:true,Invisible:true,Tags:["EtiAufS.p1Alle","EtiAufS.p1Auftrag3"]}

# Der Chunk wird dauerhaft aktiviert.
forceload add ~ ~
