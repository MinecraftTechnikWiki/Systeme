# Anhand der Namen der Dorfbewohner wird der Rüstungsständer, der den Auftrag anzeigt, so geändert, dass er dem aktuellen Zustand entspricht.
execute at @e[type=minecraft:villager,tag=EtiAufS.1Alle,name="wahr"] run data merge entity @e[distance=..5,type=minecraft:armor_stand,tag=EtiAufS.1Auftrag,name=!"Auftrag!",sort=nearest,limit=1] {CustomName:'{"text":"Auftrag!","underlined":true,"color":"green","bold":true}'}
execute at @e[type=minecraft:villager,tag=EtiAufS.1Alle,name="falsch"] run data merge entity @e[distance=..5,type=minecraft:armor_stand,tag=EtiAufS.1Auftrag,name=!"Nichts!",sort=nearest,limit=1] {CustomName:'{"text":"Nichts!","underlined":true,"color":"red","bold":true}'}
execute at @e[type=minecraft:villager,tag=EtiAufS.1Alle,name="undefiniert"] run data merge entity @e[distance=..5,type=minecraft:armor_stand,tag=EtiAufS.1Auftrag,name=!"Wartet!",sort=nearest,limit=1] {CustomName:'{"text":"Wartet!","underlined":true,"color":"yellow","bold":true}'}

# Lässt grüne Partikel bei den Dorfbewohnern, die einen Auftrag für den Spieler haben, entstehen.
execute at @e[type=minecraft:villager,tag=EtiAufS.1Alle,name="wahr"] run particle minecraft:happy_villager ~ ~1 ~ 0.2 0.2 0.2 0.1 1 force @p[distance=..10]

# Jedesmal wenn man einen Dorfbewohner anklickt, gibt er Sprechlaute von sich.
execute at @e[type=minecraft:villager,tag=EtiAufS.1Alle] run playsound minecraft:entity.villager.ambient master @p[distance=..3,scores={PZAufS.1Reden=1..}] ~ ~ ~ 1 0.5 1

# Auftrag 3
execute as @e[type=minecraft:villager,tag=EtiAufS.1Bill,name=!"falsch"] at @s if entity @p[distance=..3,scores={PZAufS.1Auftrag=3}] run function auftrag-system:v1auftrag_3

# Auftrag 2
execute as @e[type=minecraft:villager,tag=EtiAufS.1Jonas,name=!"falsch"] at @s if entity @p[distance=..3,scores={PZAufS.1Auftrag=2}] run function auftrag-system:v1auftrag_2
execute as @e[type=minecraft:villager,tag=EtiAufS.1Bill,name=!"falsch"] at @s if entity @p[distance=..3,scores={PZAufS.1Auftrag=2}] run function auftrag-system:v1auftrag_2_bill

# Auftrag 1
execute as @e[type=minecraft:villager,tag=EtiAufS.1Jonas,name=!"falsch"] at @s if entity @p[distance=..3,scores={PZAufS.1Auftrag=1}] run function auftrag-system:v1auftrag_1

# Wenn der Spieler mit einem Dorfbewohner gehandelt hat, erklingt ein fröhliches Dorfbewohner-Geräusch.
execute as @a[scores={PZAufS.1Handel=1..}] at @e[type=minecraft:villager,tag=EtiAufS.1Alle] run playsound minecraft:entity.villager.yes master @s ~ ~ ~ 1 0.5 1
scoreboard players set @a[scores={PZAufS.1Handel=1..}] PZAufS.1Handel 0

# Wenn der Spieler mit einem Dorfbewohner geredet hat, wird sein entsprechender Punktestand zurück gesetzt.
scoreboard players set @a[scores={PZAufS.1Reden=1..}] PZAufS.1Reden 0
