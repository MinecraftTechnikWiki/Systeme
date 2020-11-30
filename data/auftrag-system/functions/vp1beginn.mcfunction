# Der Spieler wird in den Abenteuermodus gesetzt, er erhält eine Titelnachricht und bekommt den Fortschritt.
gamemode adventure @s[gamemode=!adventure]
title @s title ["",{"text":"Eine Suche beginnt..."}]
title @s subtitle ["",{"text":"Finde Ralf den Gärtner","color":"yellow","bold":true}]
effect give @s minecraft:saturation 10 10
clear @s
scoreboard players set @s PZAufS.p1Auftrag 1
advancement grant @s only auftrag-system:vp1auftrag
teleport @s ~15 ~14 ~-50
