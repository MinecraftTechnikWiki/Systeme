# Anschließend teilt Martin dem Spieler mit, dass dieser nun zu Bernd laufen soll.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_3_martin=true,auftrag-system:vp1auftrag_3_martin_bereit=false},scores={PZAufS.p1Reden=1..}] add EtiAufS.p1Bereit
tellraw @p[distance=..5,tag=EtiAufS.p1Bereit] ["",{"text":"[1/1]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Dann bist du nun gut gewappnet, gegen die Plünderer vorzugehen, die unsere Nahrungsvorräte geklaut haben. Dann gehe noch zu Bernd dem Schäfer, der kann dir genau erklären wo sie herkamen.","color":"yellow"}]
advancement grant @p[distance=..3,tag=EtiAufS.p1Bereit] only auftrag-system:vp1auftrag_3_martin_bereit
execute if entity @p[distance=..3,tag=EtiAufS.p1Bereit] run data merge entity @s[name=!"falsch"] {NoAI:false,CanPickUpLoot:false,CustomName:'{"text":"falsch","color":"red","bold":true}',Offers:{Recipes:[] } }
execute if entity @p[distance=..3,tag=EtiAufS.p1Bereit] run data merge entity @e[type=minecraft:villager,tag=EtiAufS.p1Bernd,name=!"wahr",sort=nearest,limit=1] {NoAI:false,CustomName:'{"text":"wahr","color":"green","bold":true}',Offers:{Recipes:[] } }
tag @p[distance=..3,tag=EtiAufS.p1Bereit] remove EtiAufS.p1Bereit

# Wenn der Spieler von Klaus aus zu Martin gelaufen ist und das erste mal redet, erhält er den Fortschritt und die Eisenblöcke für den Golem.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_3_martin=false},scores={PZAufS.p1Reden=1..}] add EtiAufS.p1Auftrag
advancement grant @p[distance=..3,tag=EtiAufS.p1Auftrag] only auftrag-system:vp1auftrag_3_martin
give @p[distance=..3,tag=EtiAufS.p1Auftrag] minecraft:iron_block[minecraft:lore=['"Baue damit Eisengolems!"'],minecraft:can_place_on={blocks:["minecraft:stone","minecraft:grass_block","minecraft:podzol","minecraft:coarse_dirt","minecraft:dirt","minecraft:iron_block"]},minecraft:custom_data={EigAufS.p1Alle:true}] 4
tellraw @p[distance=..3,tag=EtiAufS.p1Auftrag] ["",{"text":"[1/1]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Klaus hat mir schon bescheid gegeben, dass du den Eisengolem aufstellen wirst. Hier habe ich die entsprechenden Eisenblöcke für dich.","color":"yellow"} ]
tag @p[distance=..3,tag=EtiAufS.p1Auftrag] remove EtiAufS.p1Auftrag
