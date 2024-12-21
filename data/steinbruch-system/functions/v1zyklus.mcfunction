# Die Bauwerk-Funktion wird von gerade platzierten Gerüsten aufgerufen.
execute as @e[type=minecraft:armor_stand,tag=EtiStBrSy.1Geruest,tag=EtiStBrSy.1Erstellen] at @s run function steinbruch-system:v1bauwerk

# Die Erstellen-Funktion wird für platzierte Bohrer aufgerufen.
execute as @e[type=minecraft:armor_stand,tag=EtiStBrSy.1Bohrer,tag=EtiStBrSy.1Erstellen] at @s run function steinbruch-system:v1erstellen

# Der Boherer wird gedreht und erzeugt Partikel.
execute as @e[type=minecraft:armor_stand,tag=EtiStBrSy.1Bohrer] at @s run teleport @s ~ ~ ~ ~15 ~
execute at @e[type=minecraft:armor_stand,tag=EtiStBrSy.1Bohrer] run particle minecraft:poof ~ ~ ~ 0.3 0.3 0.3 0.005 1

# Alle 30 Ticks wird die Abbauen-Funktion vom Bohrer ausgeführt und Gerüst-Rüstungsständer erhalten einen Wert, abhängig ob der Bohrer an diesem Gerüst vorhanden ist oder nicht.
scoreboard players add #VarStBrSy.1Tick PZStBrSy.1Wert 1
execute if score #VarStBrSy.1Tick PZStBrSy.1Wert matches 30.. as @e[type=minecraft:armor_stand,tag=EtiStBrSy.1Bohrer] at @s run function steinbruch-system:v1abbauen
execute if score #VarStBrSy.1Tick PZStBrSy.1Wert matches 30.. as @e[type=minecraft:armor_stand,tag=EtiStBrSy.1Geruest] at @s store success score @s PZStBrSy.1Wert positioned ~-5 ~ ~-5 if entity @e[dx=10,dy=-512,dz=10,type=minecraft:armor_stand,tag=EtiStBrSy.1Bohrer,sort=nearest,limit=1]
execute if score #VarStBrSy.1Tick PZStBrSy.1Wert matches 30.. run scoreboard players set #VarStBrSy.1Tick PZStBrSy.1Wert 0
