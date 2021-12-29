# Jedesmal wenn der Spieler mit Bernd redet, wird die nächste Nachricht in Form eines Wertes gespeichert.
scoreboard players add @p[distance=..3,scores={PZAufS.p1Reden=1..}] PZAufS.p1Nachr 1
scoreboard players set @p[distance=..3,scores={PZAufS.p1Reden=1..,PZAufS.p1Nachr=3..}] PZAufS.p1Nachr 1

# Wenn die Plünderer besiegt wurden, hat der Spieler alle Aufträge geschafft.
execute as @p[distance=..3,advancements={auftrag-system:vp1auftrag_3_angriff=true,auftrag-system:vp1auftrag_3_sieg=false}] unless entity @e[type=minecraft:pillager,tag=EtiAufS.p1Angreifer] run tag @s add EtiAufS.p1Sieg
advancement grant @p[distance=..3,tag=EtiAufS.p1Sieg] only auftrag-system:vp1auftrag_3_sieg
gamemode creative @p[distance=..3,tag=EtiAufS.p1Sieg]
title @p[distance=..3,tag=EtiAufS.p1Sieg] title ["",{"text":"Das Abenteuer..","color":"yellow"}]
title @p[distance=..3,tag=EtiAufS.p1Sieg] subtitle ["",{"text":"..ist geschafft!","color":"yellow","bold":true}]
tellraw @p[distance=..3,tag=EtiAufS.p1Sieg] ["",{"text":"[1/1]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Wir alle stehen zu tiefst in deiner Schuld. Danke für deine Hilfe! Du kannst uns gerne wieder besuchen kommen.","color":"gray"}]
execute if entity @p[distance=..3,tag=EtiAufS.p1Sieg] run data merge entity @s[name=!"wahr"] {CanPickUpLoot:false,CustomName:'{"text":"falsch","color":"red","bold":true}'}
tag @p[distance=..3,tag=EtiAufS.p1Sieg] remove EtiAufS.p1Sieg

# Wenn der Spieler von Bernd auf die Option Bereit geklickt hat, werden drei Plünderer gespawnt.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_3_lage=true,auftrag-system:vp1auftrag_3_angriff=false},scores={PZAufS.p1Ausl=-99}] add EtiAufS.p1Angriff
advancement grant @p[distance=..3,tag=EtiAufS.p1Angriff] only auftrag-system:vp1auftrag_3_angriff
scoreboard players set @p[distance=..3,tag=EtiAufS.p1Angriff] PZAufS.p1Ausl 0
execute if entity @p[distance=..3,tag=EtiAufS.p1Angriff] run data merge entity @s[name="wahr"] {CanPickUpLoot:false,CustomName:'{"text":"undefiniert","color":"yellow","bold":true}'}
tellraw @p[distance=..5,tag=EtiAufS.p1Botschaft] ["",{"text":"[1/1]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Zu den Waffen! Die Plünderer kommen! Hoffentlich hilft uns der Eisengolem.","color":"yellow"}]
execute if entity @p[distance=..3,tag=EtiAufS.p1Angriff] at @e[type=minecraft:armor_stand,tag=EtiAufS.p1Auftrag3,limit=1] run summon minecraft:pillager ~5 ~ ~20 {Tags:["EtiAufS.p1Alle","EtiAufS.p1Angreifer"],DeathLootTable:"minecraft:chests/simple_dungeon",HandItems:[{id:"minecraft:crossbow",Count:1b},{}],HandDropChances:[0.0f,0.0f],ArmorItems:[{id:"minecraft:leather_boots",Count:1b},{id:"minecraft:leather_leggings",Count:1b},{id:"minecraft:leather_chestplate",Count:1b},{id:"minecraft:leather_helmet",Count:1b}]}
execute if entity @p[distance=..3,tag=EtiAufS.p1Angriff] at @e[type=minecraft:armor_stand,tag=EtiAufS.p1Auftrag3,limit=1] run summon minecraft:pillager ~4 ~ ~20 {Tags:["EtiAufS.p1Alle","EtiAufS.p1Angreifer"],DeathLootTable:"minecraft:chests/simple_dungeon",HandItems:[{id:"minecraft:crossbow",Count:1b},{}],HandDropChances:[0.0f,0.0f],ArmorItems:[{id:"minecraft:leather_boots",Count:1b},{id:"minecraft:leather_leggings",Count:1b},{id:"minecraft:leather_chestplate",Count:1b},{id:"minecraft:leather_helmet",Count:1b}]}
execute if entity @p[distance=..3,tag=EtiAufS.p1Angriff] at @e[type=minecraft:armor_stand,tag=EtiAufS.p1Auftrag3,limit=1] run summon minecraft:pillager ~3 ~ ~20 {Tags:["EtiAufS.p1Alle","EtiAufS.p1Angreifer"],DeathLootTable:"minecraft:chests/simple_dungeon",HandItems:[{id:"minecraft:crossbow",Count:1b},{}],HandDropChances:[0.0f,0.0f],ArmorItems:[{id:"minecraft:leather_boots",Count:1b},{id:"minecraft:leather_leggings",Count:1b},{id:"minecraft:leather_chestplate",Count:1b},{id:"minecraft:leather_helmet",Count:1b}]}
tag @p[distance=..3,tag=EtiAufS.p1Angriff] remove EtiAufS.p1Angriff

# Wenn der Spiler darüber informiert wurde, woher die Plünderer kamen, bekommt er von Bernd die Möglichkeit den Angriff zu starten.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_3_lage=true,auftrag-system:vp1auftrag_3_angriff=false},scores={PZAufS.p1Reden=1..}] add EtiAufS.p1Lagebericht
scoreboard players enable @p[distance=..5,tag=EtiAufS.p1Lagebericht] PZAufS.p1Ausl
tellraw @p[distance=..5,tag=EtiAufS.p1Lagebericht] ["",{"text":"[1/1]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Jetzt entscheidet sich alles! Klicke auf Bereit, wenn du soweit bist. Dann werden die Plünderer erscheinen und der Kampf beginnt. ","color":"yellow"},{"text":"\n[BEREIT]","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Bereit"} },"clickEvent":{"action":"run_command","value":"/trigger PZAufS.p1Ausl set -99"} }]
tag @p[distance=..3,tag=EtiAufS.p1Lagebericht] remove EtiAufS.p1Lagebericht

# Nachdem der Spieler wieder zurück von Klaus und Martin ist, erklärt Bernd woher die Plünderer kamen.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_3_martin_bereit=true,auftrag-system:vp1auftrag_3_lage=false},scores={PZAufS.p1Reden=1..}] add EtiAufS.p1Botschaft
advancement grant @p[distance=..3,tag=EtiAufS.p1Botschaft] only auftrag-system:vp1auftrag_3_lage
tellraw @p[distance=..5,tag=EtiAufS.p1Botschaft] ["",{"text":"[1/1]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"So, es wird ernst, du hast alles bei dir? Die ","color":"yellow"},{"text":"[Plünderer]","color":"green","hoverEvent":{"action":"show_text","contents":{"text":"Böse Dorfbewohner mit Armbrüsten"} } },{"text":" werden wieder kommen. Sie kamen von der rechten Strandseite, dort wo der Höhleneinang sich befindet her.","color":"yellow"}]
tag @p[distance=..3,tag=EtiAufS.p1Botschaft] remove EtiAufS.p1Botschaft

# Bernd erklärt dem Spieler was er als erstes zu tun hat.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_3_schafe=false},scores={PZAufS.p1Reden=1..}] add EtiAufS.p1Reden
tellraw @p[distance=..5,tag=EtiAufS.p1Reden,scores={PZAufS.p1Nachr=1}] ["",{"text":"[1/2]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Wie gut das jemand vorbei kommt! Kannst du mir helfen die Schafe nach oben, zu Ralf am Haus bringen? Die ","color":"yellow"},{"text":"[Schafe]","color":"green","hoverEvent":{"action":"show_text","contents":{"text":"Fluffi, Flauschi und Pflüschi zu Ralf bringen"} } },{"text":" müssen mal geschoren werden.","color":"yellow"}]
tellraw @p[distance=..5,tag=EtiAufS.p1Reden,scores={PZAufS.p1Nachr=2}] ["",{"text":"[2/2]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Da stehen wir nun und jetzt? Was wartest du, befördere die zwei Schafe nach oben, in dem du mit der Leine alle drei anleinst und mitziehst.","color":"yellow"}]
tag @p[distance=..3,tag=EtiAufS.p1Reden] remove EtiAufS.p1Reden

# Wenn der Spieler das erste mal auf Bernd trifft und ihn rechtsklickt, erhält er den Fortschritt für den dritten Auftrag.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_3=false},scores={PZAufS.p1Reden=1..}] add EtiAufS.p1Auftrag
advancement grant @p[distance=..3,tag=EtiAufS.p1Auftrag] only auftrag-system:vp1auftrag_3
give @p[distance=..3,tag=EtiAufS.p1Auftrag] minecraft:lead{EigAufS.p1Alle:true,EigAufS.p1Leine:true,display:{Lore:['"Leine die Schafe damit"','"an um sie mitzunehmen"'] } } 3
execute if entity @p[distance=..3,tag=EtiAufS.p1Auftrag] run data merge entity @s[name="wahr"] {CustomName:'{"text":"undefiniert","color":"yellow","bold":true}'}
execute if entity @p[distance=..3,tag=EtiAufS.p1Auftrag] run data merge entity @e[type=minecraft:villager,tag=EtiAufS.p1Ralf,name="falsch",sort=nearest,limit=1] {CustomName:'{"text":"wahr","color":"green","bold":true}'}
tag @p[distance=..3,tag=EtiAufS.p1Auftrag] remove EtiAufS.p1Auftrag
