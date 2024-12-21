# Wenn der Spieler den Eisenbrustpanzer im Inventar liegen hat, ist der Handel abgeschlossen und der Spieler erhält einen Fortschritt.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_3_klaus=true,auftrag-system:vp1auftrag_3_klaus_handel=false},nbt={Inventory:[{components:{"minecraft:custom_data":{EigAufS.p1Eisenpanzer:true} } } ] }] add EtiAufS.p1Erledigt
advancement grant @p[distance=..3,tag=EtiAufS.p1Erledigt] only auftrag-system:vp1auftrag_3_klaus_handel
tellraw @p[distance=..3,tag=EtiAufS.p1Erledigt] ["",{"text":"[1/1]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Mach dich auf den Weg zu Martin dem Bergmann. Er hat die Eisenblöcke abgebaut, damit wir sie für den Eisengolem verwenden können.","color":"gray"} ]
scoreboard players set @p[distance=..3,tag=EtiAufS.p1Erledigt] PZAufS.p1Nachr 0
execute if entity @p[distance=..3,tag=EtiAufS.p1Erledigt] run data merge entity @s[name=!"falsch"] {NoAI:false,CanPickUpLoot:false,CustomName:'{"text":"falsch","color":"red","bold":true}',Offers:{Recipes:[] } }
execute if entity @p[distance=..3,tag=EtiAufS.p1Erledigt] run data merge entity @e[type=minecraft:villager,tag=EtiAufS.p1Martin,name="falsch",sort=nearest,limit=1] {NoAI:false,CustomName:'{"text":"wahr","color":"green","bold":true}',Offers:{Recipes:[] } }
tag @p[distance=..3,tag=EtiAufS.p1Erledigt] remove EtiAufS.p1Erledigt

# Klaus bietet dem Spieler den Handel an, damit dieser den Eisenbrustpanzer erhält.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_3_klaus=true,auftrag-system:vp1auftrag_3_klaus_handel=false},scores={PZAufS.p1Reden=1..}] add EtiAufS.p1Inventar
tellraw @p[distance=..3,tag=EtiAufS.p1Inventar] ["",{"text":"[1/1]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Dann lass uns keine Zeit verschwenden und den Handel durchführen.","color":"yellow"} ]
execute if entity @p[distance=..3,tag=EtiAufS.p1Inventar] run data merge entity @s {NoAI:true,Offers:{Recipes:[{buy:{id:"minecraft:leather_chestplate",count:3},sell:{id:"minecraft:iron_chestplate",count:1,components:{"minecraft:custom_data":{EigAufS.p1Alle:true,EigAufS.p1Eisenpanzer:true} } },maxUses:1,uses:0} ] } }
tag @p[distance=..3,tag=EtiAufS.p1Inventar] remove EtiAufS.p1Inventar

# Wenn der Spieler von Ralf die Stoffkleidung erhalten hat und das erste mal mit Klaus redet, erhält er den Fortschritt.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_3_klaus=false},scores={PZAufS.p1Reden=1..}] add EtiAufS.p1Auftrag
advancement grant @p[distance=..3,tag=EtiAufS.p1Auftrag] only auftrag-system:vp1auftrag_3_klaus
give @p[distance=..3,tag=EtiAufS.p1Auftrag] minecraft:carved_pumpkin[minecraft:lore=['"Baue damit Eisengolems!"'],minecraft:can_place_on={blocks:"minecraft:iron_block"},minecraft:custom_data={EigAufS.p1Alle:true}] 1
tellraw @p[distance=..3,tag=EtiAufS.p1Auftrag] ["",{"text":"[1/1]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Ah, du hast die Stoffkleidung dabei. Ich habe in der Zwischenzeit an einer Eisenprustplatte gearbeitet. Die erhälst du im Handelsmenü dafür. Ebenfalls sollten wir den mächtigen Eisengolem einsetzen, man kann ja nie wissen. Hierfür schonmal den Kürbis.","color":"yellow"} ]
tag @p[distance=..3,tag=EtiAufS.p1Auftrag] remove EtiAufS.p1Auftrag
