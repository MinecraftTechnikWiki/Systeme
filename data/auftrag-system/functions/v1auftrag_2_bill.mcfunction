# Wenn der Spieler Bill gefunden hat und anspricht, so gibt er die Anweisung, Jonas anzusprechen.
tellraw @p[distance=..3,advancements={auftrag-system:v1auftrag_2=true},scores={PZAufS.1Reden=1..}] ["",{"text":"[1/1]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Was? Jonas hat dich geschickt um zu wissen wo ich bin? Sag ihm es geht mir gut.","color":"yellow"}]

# Wenn der Spieler Bill anspricht, erhält er den Fortschritt und Jonas wird zum Ansprechpartner.
tag @p[distance=..3,advancements={auftrag-system:v1auftrag_2=true,auftrag-system:v1auftrag_2_bill=false},scores={PZAufS.1Reden=1..}] add EtiAufS.1Auftrag
advancement grant @p[distance=..3,tag=EtiAufS.1Auftrag] only auftrag-system:v1auftrag_2_bill
execute if entity @p[distance=..3,tag=EtiAufS.1Auftrag] run data merge entity @e[type=minecraft:villager,tag=EtiAufS.1Jonas,name=!"wahr",sort=nearest,limit=1] {CustomName:'{"text":"wahr","color":"green","bold":true}'}
execute if entity @p[distance=..3,tag=EtiAufS.1Auftrag] run data merge entity @s[name="wahr"] {CustomName:'{"text":"undefiniert","color":"red","bold":true}'}
tag @p[distance=..3,tag=EtiAufS.1Auftrag] remove EtiAufS.1Auftrag
