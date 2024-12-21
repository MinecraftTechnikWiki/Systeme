# Als Einschaltsicherung wird eine Partikelwolke für 20 Sekunden erzeugt. Legt man zu schnell den Hebel mehrmals um, wird die Start-Funktion übersprungen und die Bauwerke werden nicht geladen.
execute if entity @e[type=minecraft:area_effect_cloud,tag=EtiAufS.p1Start] run return run tellraw @a[distance=..25] ["Auftrag-System.erweitert.1:\n",{"text":"Das Auftrag-System wurde nicht erstellt! Warte einen Moment um es zu erstellen!","color":"red","bold":true}]
summon minecraft:area_effect_cloud ~ ~ ~ {Duration:400,Tags:["EtiAufS.p1Start"]}

# Punkte-Ziele für alles, was mit den Aufträgen zu tun hat, werden erstellt.
scoreboard objectives add PZAufS.p1Reden minecraft.custom:minecraft.talked_to_villager ["Auftrag-System.erweitert.1: ",{"text":"Mit Dorfbewohner sprechen","bold":true}]
scoreboard objectives add PZAufS.p1Handel minecraft.custom:minecraft.traded_with_villager ["Auftrag-System.erweitert.1: ",{"text":"Mit dem Dorfbewohner gehandelt","bold":true}]

scoreboard objectives add PZAufS.p1Auftrag dummy ["Auftrag-System.erweitert.1: ",{"text":"Auftragsnummer","bold":true}]
scoreboard objectives add PZAufS.p1Nachr dummy ["Auftrag-System.erweitert.1: ",{"text":"Nachricht mit Dorfbewohnern","bold":true}]
scoreboard objectives add PZAufS.p1Ausl trigger ["Auftrag-System.erweitert.1: ",{"text":"Auslöser und Sammel-Aufträge","bold":true}]

# Die Bossleiste wird benutzt, wenn der Spieler für Aufträge etwas sammeln muss, dann wird dessen Fortschritt dort angezeigt.
bossbar add auftrag-system:vp1sammeln ["",{"text":"Sammle","bold":true}]
bossbar set auftrag-system:vp1sammeln color red
bossbar set auftrag-system:vp1sammeln visible true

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
summon minecraft:text_display ~ ~3 ~-10 {text:'["",{"text":"Lobby","color":"yellow","bold":true},"\\n",{"text":"0","color":"dark_purple","bold":true},{"text":"/","bold":true},{"text":"1","color":"dark_purple","bold":true}]',billboard:"center",Tags:["EtiAufS.p1Alle","EtiAufS.p1Teleporter"]}
execute at @e[type=minecraft:text_display,tag=EtiAufS.p1Teleporter,sort=nearest,limit=1] run place template auftrag-system:vp1teleporter ~-8 ~-3 ~-9 none

# Der Gärtner Ralf wird erzeugt. Für die anderen Aufträge werden Markierer erstellt. Dort werden weitere Dorfbewohner erzeugt, sobald der Auftrag dazu aktiv wird.
summon minecraft:villager ~22 ~22 ~-46 {Silent:true,Invulnerable:true,CanPickUpLoot:false,PersistenceRequired:true,CustomName:'{"text":"wahr","color":"green","bold":true}',Tags:["EtiAufS.p1Alle","EtiAufS.p1Ralf"],VillagerData:{level:2147483647},Offers:{Recipes:[]},Attributes:[{Name:"minecraft:generic.knockback_resistance",Base:1.0d},{Name:"minecraft:generic.movement_speed",Base:0.0d}],Inventory:[{id:"minecraft:wooden_hoe",count:1},{id:"minecraft:wooden_hoe",count:1},{id:"minecraft:wooden_hoe",count:1},{id:"minecraft:wooden_hoe",count:1},{id:"minecraft:wooden_hoe",count:1},{id:"minecraft:wooden_hoe",count:1},{id:"minecraft:wooden_hoe",count:1}],Passengers:[{id:"minecraft:armor_stand",Small:true,Invisible:true,CustomNameVisible:true,CustomName:'{"text":"Ralf","bold":true}',Tags:["EtiAufS.p1Alle","EtiAufS.p1Name"],Passengers:[{id:"minecraft:armor_stand",Small:true,Invisible:true,CustomNameVisible:true,CustomName:'{"text":"Auftrag!","underlined":true,"color":"green","bold":true}',Tags:["EtiAufS.p1Alle","EtiAufS.p1Auftrag"]}]}]}
execute at @e[type=minecraft:villager,tag=EtiAufS.p1Ralf] align xyz run setblock ~ ~ ~4 minecraft:composter replace

summon minecraft:marker ~20 ~22.5 ~-66 {Tags:["EtiAufS.p1Alle","EtiAufS.p1Auftrag2"]}

summon minecraft:marker ~6 ~14.5 ~-59 {Tags:["EtiAufS.p1Alle","EtiAufS.p1Auftrag3"]}

# Der Chunk wird dauerhaft aktiviert.
forceload add ~ ~

# Nachricht für das erfolgreiche Aktivieren des Systems 
tellraw @a[distance=..25] ["Auftrag-System.erweitert.1:\n",{"text":"Das Auftrag-System wurde erstellt und ist bereit!","bold":true}]
