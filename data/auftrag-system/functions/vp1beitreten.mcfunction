# Der Spieler wird in den Abenteuermodus gesetzt, er erhält eine Titelnachricht und bekommt den Fortschritt.
gamemode adventure @s[gamemode=!adventure]
title @s title ["",{"text":"Eine Suche beginnt..."}]
title @s subtitle ["",{"text":"Finde Ralf den Gärtner","color":"yellow","bold":true}]
effect give @s minecraft:saturation 10 10
clear @s
scoreboard players set @s PZAufS.p1Auftrag 1
advancement grant @s only auftrag-system:vp1auftrag
teleport @s ~15 ~14 ~-30
tag @e[type=minecraft:text_display,tag=EtiAufS.p1Teleporter,sort=nearest,limit=1] add EtiAufS.p1Voll
data modify entity @e[distance=..15,type=minecraft:text_display,tag=EtiAufS.p1Teleporter,sort=nearest,limit=1] text set value '["",{"text":"Lobby","color":"yellow","bold":true},"\\n",{"text":"1","color":"dark_purple","bold":true},{"text":"/","bold":true},{"text":"1","color":"dark_purple","bold":true}]'
