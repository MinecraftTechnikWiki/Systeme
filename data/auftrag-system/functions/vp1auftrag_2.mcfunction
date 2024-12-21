# Beim Reden wird die Anzahl davon hochgezählt und wieder auf eins gesetzt, wenn die alle Nachrichten durch sind.
scoreboard players add @p[distance=..3,scores={PZAufS.p1Reden=1..}] PZAufS.p1Nachr 1
scoreboard players set @p[distance=..3,scores={PZAufS.p1Reden=1..,PZAufS.p1Nachr=6..}] PZAufS.p1Nachr 1

# Wenn der Spieler den Apfel von Klaus im Inventar liegen hat, erhält er den Fortschritt und die Auftrag-2-Erledigt-funktion wird zehnSekunden verzögert aktiviert.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_2_ralf_handel=true,auftrag-system:vp1auftrag_2_handel=false},nbt={Inventory:[{components:{"minecraft:custom_data":{EigAufS.p1Apfel:true} } } ] }] add EtiAufS.p1Erledigt
advancement grant @p[distance=..3,tag=EtiAufS.p1Erledigt] only auftrag-system:vp1auftrag_2_handel
execute if entity @p[distance=..3,tag=EtiAufS.p1Erledigt] run schedule function auftrag-system:vp1auftrag_2_erledigt 10s replace
tellraw @p[distance=..3,tag=EtiAufS.p1Erledigt] ["",{"text":"[1/1]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Exzellent! Jetzt kann ich mit dem Schmieden beginnen. Ich werde dir eine Eisenbrustplatte schmieden, das kann aber noch etwas dauern. Am besten gehst du noch unserem Schäfer Bernd zur Hand.","color":"gray"} ]
scoreboard players set @p[distance=..3,tag=EtiAufS.p1Erledigt] PZAufS.p1Nachr 0
scoreboard players set @p[distance=..3,tag=EtiAufS.p1Erledigt] PZAufS.p1Auftrag 3
execute if entity @p[distance=..3,tag=EtiAufS.p1Erledigt] run data merge entity @s[name="wahr"] {NoAI:false,CanPickUpLoot:false,CustomName:'{"text":"falsch","color":"red","bold":true}',Offers:{Recipes:[] } }
execute if entity @p[distance=..3,tag=EtiAufS.p1Erledigt] run data merge entity @e[type=minecraft:villager,tag=EtiAufS.p1Ralf,name=!"falsch",sort=nearest,limit=1] {CustomName:'{"text":"wahr","color":"green","bold":true}'}
tag @p[distance=..3,tag=EtiAufS.p1Erledigt] remove EtiAufS.p1Erledigt

# Sobald der Spieler von Ralf zurück ist, erklärt er ihm wie es weiter geht. Er bietet einen Handel im Handelsmenü an.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_2_ralf_handel=true,auftrag-system:vp1auftrag_2_handel=false},scores={PZAufS.p1Reden=1..}] add EtiAufS.p1Inventar
tellraw @p[distance=..3,tag=EtiAufS.p1Inventar] ["",{"text":"[1/1]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Endlich! Aber keine Sorge, ich wäre nicht verhungert, ich hatte noch einen schönen saftigen Apfel bei mir, aber als Dank gebe ich dir ihn im Handelsmenü für das Brot und die Bete.","color":"yellow"}]
execute if entity @p[distance=..3,tag=EtiAufS.p1Inventar] run data merge entity @s {NoAI:true,CustomName:'{"text":"wahr","color":"green","bold":true}',Offers:{Recipes:[{buy:{id:"minecraft:bread",count:1},buyB:{id:"minecraft:beetroot",count:3},sell:{id:"minecraft:apple",count:1,components:{"minecraft:custom_data":{EigAufS.p1Alle:true,EigAufS.p1Apfel:true} } },maxUses:1,uses:0} ] } }
tag @p[distance=..3,tag=EtiAufS.p1Inventar] remove EtiAufS.p1Inventar

# Klaus erklärt dem Spieler in fünf Nachrichten was passiert ist und wie der Auftrag lautet.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_2_nahrung=false,auftrag-system:vp1auftrag_2_ralf_handel=false},scores={PZAufS.p1Reden=1..}] add EtiAufS.p1Reden
tellraw @p[distance=..3,tag=EtiAufS.p1Reden,scores={PZAufS.p1Nachr=1}] ["",{"text":"[1/5]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Hilfe, unser Dorf ... äh unser Haus ist in Gefahr! Plünderer haben gestern meinen gesamten Nahrungsvorrat bestohlen!","color":"yellow"} ]
tellraw @p[distance=..3,tag=EtiAufS.p1Reden,scores={PZAufS.p1Nachr=2}] ["",{"text":"[2/5]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Wir können nicht wissen ob sie wieder kommen! Darum müssen wir für eine weitere Plünderung gewappnet sind!","color":"yellow"} ]
tellraw @p[distance=..3,tag=EtiAufS.p1Reden,scores={PZAufS.p1Nachr=3}] ["",{"text":"[3/5]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Ich könnte Waffen für die Verteidigung produzieren, aber ich habe großen Hunger. Ohne was im Magen kann ich nicht arbeiten.","color":"yellow"} ]
tellraw @p[distance=..3,tag=EtiAufS.p1Reden,scores={PZAufS.p1Nachr=4}] ["",{"text":"[4/5]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Könntest du ","color":"yellow"},{"text":"[Essen]","color":"green","hoverEvent":{"action":"show_text","contents":{"text":"Gib Klaus 1x Brot und 3x rote Bete"} } },{"text":" für mich besorgen? Ralf könnte für uns was anbauen.","color":"yellow"}]
tellraw @p[distance=..3,tag=EtiAufS.p1Reden,scores={PZAufS.p1Nachr=5}] ["",{"text":"[5/5]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Auf! Besorg mir was zu Essen! Ich sterbe vor Hunger und ich will nicht noch länger warten!","color":"yellow"} ]
tag @p[distance=..3,tag=EtiAufS.p1Reden] remove EtiAufS.p1Reden

# Wenn der Spieler Klaus das erste mal anspricht, erhält er den Fortschritt dafür.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_2=false},scores={PZAufS.p1Reden=1..}] add EtiAufS.p1Auftrag
advancement grant @p[distance=..3,tag=EtiAufS.p1Auftrag] only auftrag-system:vp1auftrag_2
execute if entity @p[distance=..3,tag=EtiAufS.p1Auftrag] run data merge entity @s[name="wahr"] {CustomName:'{"text":"undefiniert","color":"yellow","bold":true}'}
execute if entity @p[distance=..3,tag=EtiAufS.p1Auftrag] run data merge entity @e[type=minecraft:villager,tag=EtiAufS.p1Ralf,name="falsch",sort=nearest,limit=1] {CustomName:'{"text":"wahr","color":"green","bold":true}'}
tag @p[distance=..3,tag=EtiAufS.p1Auftrag] remove EtiAufS.p1Auftrag
