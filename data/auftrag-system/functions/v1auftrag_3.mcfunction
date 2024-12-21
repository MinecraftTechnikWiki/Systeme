# Wenn der Spieler mit dem Dorfbewohner Bill redet, wird sein Punktestand für die Nachricht eingestellt.
scoreboard players add @p[distance=..3,scores={PZAufS.1Reden=1..}] PZAufS.1Nachr 1
scoreboard players set @p[distance=..3,scores={PZAufS.1Reden=1..,PZAufS.1Nachr=4..}] PZAufS.1Nachr 1

# Wenn der Spieler dem Dorfbewohner Bill die Auftragsmaterialien gegeben hat, werden die entsprechenden Punkte-Ziele angepasst. Die Auftrag-3-Erledigt-Funktion wird zehn Sekunden verzögert ausgeführt.
tag @p[distance=..3,advancements={auftrag-system:v1auftrag_3_zaun=true,auftrag-system:v1auftrag_3_handel=false},nbt={Inventory:[{components:{"minecraft:custom_data":{EigAufS.1Auftrag3:true} } } ] }] add EtiAufS.1Erledigt
advancement grant @p[distance=..3,tag=EtiAufS.1Erledigt] only auftrag-system:v1auftrag_3_handel
tellraw @p[distance=..3,tag=EtiAufS.1Erledigt] ["",{"text":"[1/1]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Prima, jetzt kann ich meinen Bereich einzäunen.","color":"gray"}]
execute if entity @p[distance=..3,tag=EtiAufS.1Erledigt] run data merge entity @s[name="wahr"] {NoAI:false,CustomName:'{"text":"falsch","color":"red","bold":true}',Offers:{Recipes:[] } }
execute if entity @p[distance=..3,tag=EtiAufS.1Erledigt] run schedule function auftrag-system:v1auftrag_3_erledigt 10s replace
scoreboard players set @p[distance=..3,tag=EtiAufS.1Erledigt] PZAufS.1Auftrag 4
scoreboard players set @p[distance=..3,tag=EtiAufS.1Erledigt] PZAufS.1Nachr 0
tag @p[distance=..3,tag=EtiAufS.1Erledigt] remove EtiAufS.1Erledigt

# Wenn der Spieler für Bill die sechs Zäune und das Zauntor hergestellt hat, besitzt er diese in seinem Inventar und auch den Fortschritt, dass er dafür den Auftrag bekommen hat.
tag @p[distance=..3,advancements={auftrag-system:v1auftrag_3=true,auftrag-system:v1auftrag_3_zaun=false},scores={PZAufS.1Reden=1..},nbt={Inventory:[{id:"minecraft:oak_fence"},{id:"minecraft:oak_fence_gate"}]}] add EtiAufS.1Inventar
advancement grant @p[distance=..3,tag=EtiAufS.1Inventar] only auftrag-system:v1auftrag_3_zaun
execute if entity @p[distance=..3,tag=EtiAufS.1Inventar] run data merge entity @s {NoAI:true,Offers:{Recipes:[{buy:{id:"minecraft:oak_fence",count:24},buyB:{id:"minecraft:oak_fence_gate",count:1},sell:{id:"minecraft:emerald",count:1,components:{"minecraft:custom_data":{EigAufS.1Alle:true,EigAufS.1Auftrag3:true} } },maxUses:1,uses:0} ] } }
tellraw @p[distance=..3,tag=EtiAufS.1Inventar] ["",{"text":"[1/1]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Wie ich sehe hast du die Zäune und das Zauntor bei dir, dann gebe ich dir im Handelsmenü deine Belohnung.","color":"yellow"}]
tag @p[distance=..3,tag=EtiAufS.1Inventar] remove EtiAufS.1Inventar

# Bill gibt bei einem Rechtsklickt auf ihn drei Nachrichten nacheinander aus, um dem Spieler zu erklären, was er von ihm verlangt.
tag @p[distance=..3,advancements={auftrag-system:v1auftrag_3_zaun=false},scores={PZAufS.1Reden=1..}] add EtiAufS.1Reden
tellraw @p[distance=..3,tag=EtiAufS.1Reden,scores={PZAufS.1Nachr=1}] ["",{"text":"[1/3]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Hey du, du siehst aus, als ob du ","color":"yellow"},{"text":"[Zäune und Zauntore]","color":"green","hoverEvent":{"action":"show_text","contents":{"text":"Stelle 24x Zäune und 1x Zauntor her"} } },{"text":" herstellen könntest.","color":"yellow"} ]
tellraw @p[distance=..3,tag=EtiAufS.1Reden,scores={PZAufS.1Nachr=2}] ["",{"text":"[2/3]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Ich glaube ich hatte hier irgendwo doch meine Werkbank stehen. Dort in der Nähe befinden sich dann auch die Materialien für das Herstellen.","color":"yellow"}]
tellraw @p[distance=..3,tag=EtiAufS.1Reden,scores={PZAufS.1Nachr=3}] ["",{"text":"[3/3]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Was stehst du hier so ahnungslos herum? Du bekommst das doch bestimmt hin.","color":"yellow"}]
tag @p[distance=..3,tag=EtiAufS.1Reden] remove EtiAufS.1Reden

# Falls der Spieler Bill das erste angeklickt hat, wird die Werkbank und die Truhe mit dem Material platziert. Der Spieler erhält dann den Fortschritt für den Auftrag.
tag @p[distance=..3,advancements={auftrag-system:v1auftrag_3=false},scores={PZAufS.1Reden=1..}] add EtiAufS.1Auftrag
advancement grant @p[distance=..3,tag=EtiAufS.1Auftrag] only auftrag-system:v1auftrag_3
execute if entity @p[distance=..3,tag=EtiAufS.1Auftrag] run setblock ~ ~ ~-5 minecraft:crafting_table replace
execute if entity @p[distance=..3,tag=EtiAufS.1Auftrag] run setblock ~ ~ ~-6 minecraft:chest[facing=north]{Items:[{Slot:12b,id:"minecraft:oak_planks",count:34,components:{"minecraft:custom_data":{EigAufS.1Alle:true},"minecraft:lore":['"Ein Auftragsgegenstand"'] } },{Slot:13b,id:"minecraft:stick",count:20,components:{"minecraft:custom_data":{EigAufS.1Alle:true},"minecraft:lore":['"Ein Auftragsgegenstand"'] } } ] } replace
tag @p[distance=..3,tag=EtiAufS.1Auftrag] remove EtiAufS.1Auftrag
