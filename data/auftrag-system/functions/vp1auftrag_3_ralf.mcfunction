# Jedesmal wenn der Spieler mit Ralf redet, wird die Nachricht hochgezählt.
scoreboard players add @p[distance=..3,scores={PZAufS.p1Reden=1..}] PZAufS.p1Nachr 1
scoreboard players set @p[distance=..3,scores={PZAufS.p1Reden=1..,PZAufS.p1Nachr=3..}] PZAufS.p1Nachr 1

# Hat der Spieler die Schafe in der Nähe von Ralf gebracht, erhält er einen Fortschritt.
execute as @p[distance=..3,advancements={auftrag-system:vp1auftrag_3_schafe=false}] at @s if entity @e[distance=..8,type=minecraft:sheep,tag=EtiAufS.p1Schaf,sort=nearest,limit=1] run advancement grant @s only auftrag-system:vp1auftrag_3_schafe

# Hat der Spieler den Handel abgeschlossen, so hat er die Stoffkleidung im Inventar und erhält einen Fortschritt.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_3_ralf_schere=true,auftrag-system:vp1auftrag_3_ralf_handel=false},nbt={Inventory:[{components:{"minecraft:custom_data":{EigAufS.p1Stoff:true} } } ] }] add EtiAufS.p1Erledigt
advancement grant @p[distance=..3,tag=EtiAufS.p1Erledigt] only auftrag-system:vp1auftrag_3_ralf_handel
tellraw @p[distance=..3,tag=EtiAufS.p1Erledigt] ["",{"text":"[1/1]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Nun, lauf dann los zu Klaus, er wartet schon auf dich.","color":"gray"} ]
scoreboard players set @p[distance=..3,tag=EtiAufS.p1Erledigt] PZAufS.p1Nachr 0
execute if entity @p[distance=..3,tag=EtiAufS.p1Erledigt] run data merge entity @s[name=!"falsch"] {NoAI:false,CanPickUpLoot:false,CustomName:'{"text":"falsch","color":"red","bold":true}',Offers:{Recipes:[] } }
execute if entity @p[distance=..3,tag=EtiAufS.p1Erledigt] run data merge entity @e[type=minecraft:villager,tag=EtiAufS.p1Klaus,name="falsch",sort=nearest,limit=1] {NoAI:false,CustomName:'{"text":"wahr","color":"green","bold":true}',Offers:{Recipes:[] } }
tag @p[distance=..3,tag=EtiAufS.p1Erledigt] remove EtiAufS.p1Erledigt

# Hat der Spieler die Schafe geschoren, bietet Ralf einen Handel für eine Stoffkleidung an.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_3_ralf_schere=true,auftrag-system:vp1auftrag_3_ralf_handel=false},scores={PZAufS.p1Reden=1..}] add EtiAufS.p1Inventar
tellraw @p[distance=..3,tag=EtiAufS.p1Inventar] ["",{"text":"[1/1]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Ausgezeichnet, nun kann ich dir hierfür im Handelsmenü die Stoffkleidung geben. Pass gut auf sie auf, auf dem Weg zum Schmied.","color":"yellow"} ]
execute if entity @p[distance=..3,tag=EtiAufS.p1Inventar] run data merge entity @s {NoAI:true,Offers:{Recipes:[{buy:{id:"minecraft:white_wool",count:3},sell:{id:"minecraft:leather_chestplate",count:1,components:{"minecraft:custom_data":{EigAufS.p1Alle:true,EigAufS.p1Stoff:true} } },maxUses:1,uses:0} ] } }
tag @p[distance=..3,tag=EtiAufS.p1Inventar] remove EtiAufS.p1Inventar

# Wenn der Spieler die Schafe bei Ralf abgeliefert hat, erklärt er was der Spieler nun tun muss.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_3_schafe=true,auftrag-system:vp1auftrag_3_ralf_schere=false},scores={PZAufS.p1Reden=1..}] add EtiAufS.p1Reden
tellraw @p[distance=..5,tag=EtiAufS.p1Reden,scores={PZAufS.p1Nachr=1}] ["",{"text":"[1/2]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Wie ich sehe hast du die Schafe wohlbehütet und mit reichlich Wolle zu mir bringen können. Dann können sie jetzt geschoren werden.","color":"yellow"}]
tellraw @p[distance=..5,tag=EtiAufS.p1Reden,scores={PZAufS.p1Nachr=2}] ["",{"text":"[2/2]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Damit die Schafe nicht wegrennen kannst du sie an einen der hiesigen Zäune festschnüren. Sobald du die Wolle hast, kann ich dir dafür Stoffkleidung geben. Die benötigt Klaus für die Rüstungsschmiede.","color":"yellow"}]
tag @p[distance=..3,tag=EtiAufS.p1Reden] remove EtiAufS.p1Reden

# Wenn der Spieler die schafe noch nicht bei Ralf abgeliefert hat, verlangt Ralf das noch vom Spieler.
tellraw @p[distance=..3,advancements={auftrag-system:vp1auftrag_3_schafe=false},scores={PZAufS.p1Reden=1..}] ["",{"text":"[1/1]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Wo sind denn die Schafe? Wolltest du sie nicht vorbeibringen? Du kannst sie zu mir ziehen, in dem du sie mit der Leine hinter dir her zerrst.","color":"yellow"}]

# Wenn der Spieler von Bernd aus die Schafe zu Ralf gebracht hat, erhält er einen Fortschritt dafür.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_3_schafe=true,auftrag-system:vp1auftrag_3_ralf=false},scores={PZAufS.p1Reden=1..}] add EtiAufS.p1Auftrag
advancement grant @p[distance=..3,tag=EtiAufS.p1Auftrag] only auftrag-system:vp1auftrag_3_ralf
give @p[distance=..3,tag=EtiAufS.p1Auftrag] minecraft:shears[minecraft:lore=['"Damit lassen sich die"','"Schafe von der Wolle"','"befreien."'],minecraft:custom_data={EigAufS.p1Alle:true,EigAufS.p1Schere:true}]
execute if entity @p[distance=..3,tag=EtiAufS.p1Auftrag] run data merge entity @s[name="wahr"] {CustomName:'{"text":"undefiniert","color":"yellow","bold":true}'}
execute if entity @p[distance=..3,tag=EtiAufS.p1Auftrag] run data merge entity @e[type=minecraft:villager,tag=EtiAufS.p1Ralf,name="falsch",sort=nearest,limit=1] {CustomName:'{"text":"wahr","color":"green","bold":true}'}
tag @p[distance=..3,tag=EtiAufS.p1Auftrag] remove EtiAufS.p1Auftrag
