# Die Nachrichten-Werte werden jedesmal hochgezählt und wieder auf eins gesetzt sofern Ralf nicht weiteres zu sagen hat.
scoreboard players set @p[distance=..3,advancements={auftrag-system:vp1auftrag_2_ralf=false}] PZAufS.p1Nachr 0
scoreboard players add @p[distance=..3,scores={PZAufS.p1Reden=1..}] PZAufS.p1Nachr 1
scoreboard players set @p[distance=..3,advancements={auftrag-system:vp1auftrag_2_ralf_anbau=false},scores={PZAufS.p1Reden=1..,PZAufS.p1Nachr=4..}] PZAufS.p1Nachr 1
scoreboard players set @p[distance=..3,advancements={auftrag-system:vp1auftrag_2_ralf_anbau=true,auftrag-system:vp1auftrag_2_ralf_nahrung=false},scores={PZAufS.p1Reden=1..,PZAufS.p1Nachr=3..}] PZAufS.p1Nachr 1

# Wenn der Spieler die Brote ins Inventar gelegt hat, erhält er zwei Fortschritte und Klaus erwartet ihn wieder.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_2_ralf_nahrung=true,auftrag-system:vp1auftrag_2_ralf_handel=false},nbt={Inventory:[{components:{"minecraft:custom_data":{EigAufS.p1Brot:true} } } ] }] add EtiAufS.p1Erledigt
advancement grant @p[distance=..3,tag=EtiAufS.p1Erledigt] only auftrag-system:vp1auftrag_2_ralf_handel
advancement grant @p[distance=..3,tag=EtiAufS.p1Erledigt] only auftrag-system:vp1auftrag_2_nahrung
tellraw @p[distance=..3,tag=EtiAufS.p1Erledigt] ["",{"text":"[1/1]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Damit sollte Klaus dann keinen Hunger mehr leiden. Natürlich kannst du auch was davon haben, aber Klaus hat Vorrang, das verstehst du doch.","color":"gray"} ]
scoreboard players set @p[distance=..3,tag=EtiAufS.p1Erledigt] PZAufS.p1Nachr 0
execute if entity @p[distance=..3,tag=EtiAufS.p1Erledigt] run data merge entity @s[name=!"falsch"] {NoAI:false,CanPickUpLoot:false,CustomName:'{"text":"falsch","color":"red","bold":true}',Offers:{Recipes:[] } }
execute if entity @p[distance=..3,tag=EtiAufS.p1Erledigt] run data merge entity @e[type=minecraft:villager,tag=EtiAufS.p1Klaus,name=!"falsch",sort=nearest,limit=1] {NoAI:false,CustomName:'{"text":"wahr","color":"green","bold":true}',Offers:{Recipes:[] } }
tag @p[distance=..3,tag=EtiAufS.p1Erledigt] remove EtiAufS.p1Erledigt

# Wenn der Spieler alles abgeerntet hat, ermöglicht Ralf einen Handel im Handelsmenü.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_2_ralf_nahrung=true,auftrag-system:vp1auftrag_2_ralf_handel=false},scores={PZAufS.p1Reden=1..}] add EtiAufS.p1Inventar
tellraw @p[distance=..3,tag=EtiAufS.p1Inventar] ["",{"text":"[1/1]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Der Anbau trägt Früchte! Für den Weizen gebe ich dir mein schon fertiges Brot. Aber beachte, ich tausche nur einmal im Handelsmenü mit dir, denn meine Nahrungsreserven sind begrenzt.","color":"yellow"} ]
execute if entity @p[distance=..3,tag=EtiAufS.p1Inventar] run data merge entity @s {NoAI:true,Offers:{Recipes:[{buy:{id:"minecraft:wheat",count:3},sell:{id:"minecraft:bread",count:1,components:{"minecraft:custom_data":{EigAufS.p1Alle:true,EigAufS.p1Brot:true} } },maxUses:3,uses:0} ] } }
execute as @p[distance=..3,tag=EtiAufS.p1Inventar] run bossbar set auftrag-system:vp1sammeln players
tag @p[distance=..3,tag=EtiAufS.p1Inventar] remove EtiAufS.p1Inventar

# Wenn der Spieler den Anweisungen folgt, aber noch nicht die Ernte eingefahren hat, erklärt Ralf ihm was er machen muss.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_2_ralf_anbau=true,auftrag-system:vp1auftrag_2_ralf_nahrung=false},scores={PZAufS.p1Reden=1..}] add EtiAufS.p1Reden
tellraw @p[distance=..3,tag=EtiAufS.p1Reden,scores={PZAufS.p1Nachr=1}] ["",{"text":"[1/2]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Du willst eine Pause einlegen? Pflanze erstmal die Feldfrüchte ein. Danach kannst du sie mit Knochenmehl düngen, damit sie schneller gedeihen.","color":"yellow"} ]
tellraw @p[distance=..3,tag=EtiAufS.p1Reden,scores={PZAufS.p1Nachr=2}] ["",{"text":"[2/2]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Keine Müdigkeit vortäuschen, ernte ","color":"yellow"},{"text":"[Weizen und rote Bete]","color":"green","hoverEvent":{"action":"show_text","contents":{"text":"Pflanze die Weizensamen und Rote-Bete-Samen"} } },{"text":" in dem du die Hacke benutzt.","color":"yellow"} ]
tag @p[distance=..3,tag=EtiAufS.p1Reden] remove EtiAufS.p1Reden

# Ralf teilt dem Spieler mit, was er alles tun muss, um Klaus Nahrung zu geben.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_2_ralf_anbau=false},scores={PZAufS.p1Reden=1..}] add EtiAufS.p1Reden
tellraw @p[distance=..3,tag=EtiAufS.p1Reden,scores={PZAufS.p1Nachr=1}] ["",{"text":"[1/3]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Klaus schickt dich, dass du ihm Essen besorgen sollst? Und jetzt willst du wissen ob ich das Essen dafür besitze?","color":"yellow"} ]
tellraw @p[distance=..3,tag=EtiAufS.p1Reden,scores={PZAufS.p1Nachr=2}] ["",{"text":"[2/3]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Hast du noch meine Belohnung von vorhin? Um Feldfrüchte anzubauen, brauchen wir erstmal ein Ackerfeld. Schaffe ein ","color":"yellow"},{"text":"[Ackerfeld]","color":"green","hoverEvent":{"action":"show_text","contents":{"text":"Grabe den Garten um Ralf herum um"} } },{"text":" damit wir damit anfangen können.","color":"yellow"} ]
tellraw @p[distance=..3,tag=EtiAufS.p1Reden,scores={PZAufS.p1Nachr=3}] ["",{"text":"[3/3]","color":"gray"},{"text":" «","color":"gold","bold":true},{"entity":"@e[distance=..2,type=minecraft:armor_stand,tag=EtiAufS.p1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"» ","color":"gold","bold":true},{"text":"Sag bloß du hast meine Truhe verschlammpt? Dann mach dich geschwind auf und suche danach, ansonsten müssen wir alle verhungern!","color":"yellow"} ]
tag @p[distance=..3,tag=EtiAufS.p1Reden] remove EtiAufS.p1Reden

# Wenn der Spieler von Klaus den Auftrag erhalten hat und Ralf noch nicht gesprochen hat, erhält er den Fortschritt.
tag @p[distance=..3,advancements={auftrag-system:vp1auftrag_2=true,auftrag-system:vp1auftrag_2_ralf=false},scores={PZAufS.p1Reden=1..}] add EtiAufS.p1Auftrag
advancement grant @p[distance=..3,tag=EtiAufS.p1Auftrag] only auftrag-system:vp1auftrag_2_ralf
execute if entity @p[distance=..3,tag=EtiAufS.p1Auftrag] run data merge entity @s[name="wahr"] {CustomName:'{"text":"undefiniert","color":"yellow","bold":true}'}
tag @p[distance=..3,tag=EtiAufS.p1Auftrag] remove EtiAufS.p1Auftrag
