# Jedesmal wenn der Spieler den Dorfbewohner anklickt, wird sein Nachrichten-Wert um eins erhöht und anschließend bei überschreiten wieder auf eins gesetzt.
scoreboard players add @p[distance=..3,scores={PZAufS.p1Reden=1..}] PZAufS.p1Nachr 1
scoreboard players set @p[distance=..3,scores={PZAufS.p1Reden=1..,PZAufS.p1Nachr=3..}] PZAufS.p1Nachr 1

# Wenn der Spieler die Truhe in sein Inventar gelegt hat, wird der Ralf sein Angebot wieder entfernen und der Spieler erhält einen Fortschritt. Die Auftrag-1-Erledigt-Funktion wird zehn Sekunden verzögert aufgerufen.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_1_rosenstrauch=true,auftrag-system:vp1auftrag_1_handel=false},nbt={Inventory:[{tag:{EigAufS.p1Truhe:true} } ] }] add EtiAufS.p1Erledigt
advancement grant @p[distance=..3,tag=EtiAufS.p1Erledigt] only auftrag-system:vp1auftrag_1_handel
execute if entity @p[distance=..3,tag=EtiAufS.p1Erledigt] run schedule function auftrag-system:vp1auftrag_1_erledigt 10s replace
tellraw @p[distance=..3,tag=EtiAufS.p1Erledigt] ["",{"text":"[1/1]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Sehr gut, jetzt kann ich meinen Garten mit den von dir gesammelten Blumen aufwerten. Hier hast du eine Truhe mit Gegenständen.","color":"gray"} ]
scoreboard players set @p[distance=..3,tag=EtiAufS.p1Erledigt] PZAufS.p1Auftrag 2
scoreboard players set @p[distance=..3,tag=EtiAufS.p1Erledigt] PZAufS.p1Nachr 0
execute if entity @p[distance=..3,tag=EtiAufS.p1Erledigt] run data merge entity @s[name="wahr"] {NoAI:false,CanPickUpLoot:false,CustomName:'{"text":"falsch","color":"red","bold":true}',Offers:{Recipes:[] } }
tag @p[distance=..3,tag=EtiAufS.p1Erledigt] remove EtiAufS.p1Erledigt

# Hat der Spieler die zwölf Rosensträucher gepflückt, so bietet der Ralf in seinem Handelsmenü einen Handel an.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_1_rosenstrauch=true,auftrag-system:vp1auftrag_1_handel=false},scores={PZAufS.p1Reden=1..}] add EtiAufS.p1Inventar
tellraw @p[distance=..3,tag=EtiAufS.p1Inventar] ["",{"text":"[1/1]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Hervoragend! Schau mal in meinem Handelsmenü vorbei, da hab ich was tolles für dich.","color":"yellow"} ]
execute if entity @p[distance=..3,tag=EtiAufS.p1Inventar] run data merge entity @s {NoAI:true,Offers:{Recipes:[{buy:{id:"minecraft:rose_bush",Count:12b},buyB:{id:"minecraft:shears",Count:1b,tag:{Damage:12} },sell:{id:"minecraft:chest",Count:1b,tag:{EigAufS.p1Alle:true,EigAufS.p1Truhe:true,CanPlaceOn:["minecraft:grass_block"],display:{Name:'{"text":"Ackertruhe"}',Lore:['"Die Truhe ist gefüllt"']},BlockEntityTag:{Items:[{Slot:0b,id:"minecraft:wheat_seeds",Count:9b,tag:{EigAufS.p1Alle:true,CanPlaceOn:["minecraft:farmland"] } },{Slot:1b,id:"minecraft:beetroot_seeds",Count:9b,tag:{EigAufS.p1Alle:true,CanPlaceOn:["minecraft:farmland"] } },{Slot:2b,id:"minecraft:iron_hoe",Count:1b,tag:{EigAufS.p1Alle:true,EigAufS.p1Hacke:true,CanDestroy:["minecraft:wheat","minecraft:beetroots","minecraft:grass","minecraft:tall_grass","minecraft:oak_leaves","minecraft:birch_leaves"],CanPlaceOn:["minecraft:dirt","minecraft:grass_block"] } },{Slot:3b,id:"minecraft:bone_meal",Count:64b,tag:{EigAufS.p1Alle:true,CanPlaceOn:["minecraft:wheat","minecraft:beetroots"] } } ] } } },maxUses:1,uses:0} ] } }
tag @p[distance=..3,tag=EtiAufS.p1Inventar] remove EtiAufS.p1Inventar

# Ralf erklärt dem Spieler seinen Auftrag, über mehrere Nachrichten, die mit dem Nachrichten-Wert gesteuert werden.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_1_rosenstrauch=false},scores={PZAufS.p1Reden=1..}] add EtiAufS.p1Reden
tellraw @p[distance=..3,tag=EtiAufS.p1Reden,scores={PZAufS.p1Nachr=1}] ["",{"text":"[1/2]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Hallo Fremder, findest du nicht auch das wir hier einen schönen Garten haben? Wie wäre es wenn du mir hilfst? Siehst du dort hinten den wunderschönen Rosenstrauch? Holst du mir ","color":"yellow"},{"text":"[Rosensträucher]","color":"green","hoverEvent":{"action":"show_text","contents":{"text":"Hole Ralf 12x Rosenstrauch"} } },{"text":" für meinen Garten.","color":"yellow"} ]
tellraw @p[distance=..3,tag=EtiAufS.p1Reden,scores={PZAufS.p1Nachr=2}] ["",{"text":"[2/2]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Was stehst du hier denn noch rum? Auf, die Rosensträucher warten darauf von dir gepflügt zu werden.","color":"yellow"} ]
tag @p[distance=..3,tag=EtiAufS.p1Reden] remove EtiAufS.p1Reden

# Wenn der Spieler den Ralf das erste mal anklickt, erhält er den Fortschritt dazu.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_1=false},scores={PZAufS.p1Reden=1..}] add EtiAufS.p1Auftrag
advancement grant @p[distance=..3,tag=EtiAufS.p1Auftrag] only auftrag-system:vp1auftrag_1
give @p[distance=..3,tag=EtiAufS.p1Auftrag] minecraft:shears{EigAufS.p1Alle:true,EigAufS.p1Schere:true,CanDestroy:["minecraft:rose_bush"],display:{Lore:['"Pflücke mit der Schere"','"alle Rosensträucher"'] } }
tag @p[distance=..3,tag=EtiAufS.p1Auftrag] remove EtiAufS.p1Auftrag
