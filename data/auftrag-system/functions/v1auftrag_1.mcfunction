# Wenn der Spieler mit dem Dorfbewohner Jonas redet, wird sein Punktestand für die Nachricht entsprechend eingestellt.
scoreboard players add @p[distance=..3,scores={PZAufS.1Reden=1..}] PZAufS.1Nachr 1
scoreboard players set @p[distance=..3,scores={PZAufS.1Reden=1..,PZAufS.1Nachr=3..}] PZAufS.1Nachr 1

# Wenn der Spieler gehandelt hat und den Smaragd ins Inventar gelegt hat, wird der Fortschritt ausgelöst und dann wird das Handelsmenü wieder entfernt.
tag @p[distance=..3,advancements={auftrag-system:v1auftrag_1_pilzsuppe=true,auftrag-system:v1auftrag_1_handel=false},nbt={Inventory:[{components:{"minecraft:custom_data":{EigAufS.1Auftrag1:true} } } ] }] add EtiAufS.1Erledigt
advancement grant @p[distance=..3,tag=EtiAufS.1Erledigt] only auftrag-system:v1auftrag_1_handel
tellraw @p[distance=..3,tag=EtiAufS.1Erledigt] ["",{"text":"[1/1]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Der Handel ist erledigt. Ohne dich hätte ich wohl verhungern müssen.","color":"gray"}]
execute if entity @p[distance=..3,tag=EtiAufS.1Erledigt] run data merge entity @s {NoAI:false,Offers:{Recipes:[] } }
scoreboard players set @p[distance=..3,tag=EtiAufS.1Erledigt] PZAufS.1Auftrag 2
scoreboard players set @p[distance=..3,tag=EtiAufS.1Erledigt] PZAufS.1Nachr 0
tag @p[distance=..3,tag=EtiAufS.1Erledigt] remove EtiAufS.1Erledigt

# Wenn der spieler die Pilzsuppe im Inventar trägt, erhält der Spieler den Fortschritt und Jonas handelt mit dem Handelsmenü.
tag @p[distance=..3,advancements={auftrag-system:v1auftrag_1=true,auftrag-system:v1auftrag_1_pilzsuppe=false},scores={PZAufS.1Reden=1..},nbt={Inventory:[{id:"minecraft:mushroom_stew",components:{"minecraft:custom_data":{EigAufS.1Alle:true} } } ] }] add EtiAufS.1Inventar
advancement grant @p[distance=..3,tag=EtiAufS.1Inventar] only auftrag-system:v1auftrag_1_pilzsuppe
execute if entity @p[distance=..3,tag=EtiAufS.1Inventar] run data merge entity @s {NoAI:true,Offers:{Recipes:[{buy:{id:"minecraft:mushroom_stew",count:1},sell:{id:"minecraft:emerald",count:1,components:{"minecraft:custom_data":{EigAufS.1Alle:true,EigAufS.1Auftrag1:true} } },maxUses:1,uses:0} ] } }
tellraw @p[distance=..3,tag=EtiAufS.1Inventar] ["",{"text":"[1/1]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Endlich meine Suppe, tausche sie mit mir in meinem Handeslmenü.","color":"yellow"}]
tag @p[distance=..3,tag=EtiAufS.1Inventar] remove EtiAufS.1Inventar

# Nachrichten von Jonas, wenn man in rechtsklickt. Er gibt dem Spieler den Auftrag die Pilzsuppe zu holen.
tag @p[distance=..3,advancements={auftrag-system:v1auftrag_1_pilzsuppe=false},scores={PZAufS.1Reden=1..}] add EtiAufS.1Reden
tellraw @p[distance=..3,tag=EtiAufS.1Reden,scores={PZAufS.1Nachr=1}] ["",{"text":"[1/2]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Ich leide schon seit drei Tagen an Hunger. Wärst du so nett und holst mir eine ","color":"yellow"},{"text":"[Pilzsuppe]","color":"green","hoverEvent":{"action":"show_text","contents":{"text":"Hole Jonas 1x Pilzsuppe"} } } ]
tellraw @p[distance=..3,tag=EtiAufS.1Reden,scores={PZAufS.1Nachr=2}] ["",{"text":"[2/2]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Du bist ja immer noch hier. Los hol mir was zu essen!","color":"yellow"}]
tag @p[distance=..3,tag=EtiAufS.1Reden] remove EtiAufS.1Reden

# Der Spieler erhält den entsprechenden Fortschritt, wenn er mit Jonas das erste mal gesprochen hat und somit den Auftrag erfüllen soll.
tag @p[distance=..3,advancements={auftrag-system:v1auftrag_1=false},scores={PZAufS.1Reden=1..}] add EtiAufS.1Auftrag
advancement grant @p[distance=..3,tag=EtiAufS.1Auftrag] only auftrag-system:v1auftrag_1
execute if entity @p[distance=..3,tag=EtiAufS.1Auftrag] run setblock ~ ~ ~-5 minecraft:chest[facing=south]{Items:[{Slot:13b,id:"minecraft:mushroom_stew",count:1,components:{"minecraft:custom_data":{EigAufS.1Alle:true},"minecraft:lore":['"Ein Auftragsgegenstand"'] } } ] } replace
tag @p[distance=..3,tag=EtiAufS.1Auftrag] remove EtiAufS.1Auftrag
