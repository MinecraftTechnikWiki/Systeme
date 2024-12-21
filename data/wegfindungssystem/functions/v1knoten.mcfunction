# Wenn sich ander aktuellen Position solide Blöcke aufhalten, wird die Hindernis-Funktion aufgerufen
#execute unless block ~ ~ ~ #wegfindungssystem:v1nichtsolide run function wegfindungssystem:v1hindernis

# Wenn sich innerhalb eines Meters um den Knoten der Zielpunkt befindet, wird ihm das Etikett gegeben.
#execute if entity @e[tag=EtiWegFS.1Ziel,distance=..0.99] run tag @s add EtiWegFS.1Fertig

# Wenn der eigene Rüstungsständer keines von zwei Etiketten besitzt, so schaut er Richtung Ziel und die nächste zentrische Position aus wird angepeilt um dort zu prüfen ob sich dort nicht schon ein Knoten-Rüstungsständer befindet. Falls nicht wird einer erzeugt.
#execute if entity @s[tag=!EtiWegFS.1NichtSpawnen,tag=!EtiWegFS.1Hindernis] facing entity @e[tag=EtiWegFS.1Ziel] feet anchored feet align xyz positioned ~0.5 ~ ~0.5 positioned ^ ^ ^1 anchored feet align xyz positioned ~0.5 ~0.5 ~0.5 unless entity @e[tag=EtiWegFS.1Knoten,distance=..0.99] run summon minecraft:armor_stand ~ ~ ~ {Small:true,NoGravity:true,Marker:true,Invisible:true,Tags:["EtiWegFS.1Alle","EtiWegFS.1NrFehlt","EtiWegFS.1Knoten"],ArmorItems:[{},{},{},{id:"minecraft:cyan_concrete",count:1}]}

# Wenn die Nummer bei einem oder mehreren Knoten fehlt, wird der aktuelle Wert mit dem Wert der Vorgänger-Variable addiert und dem übergeben, dem die Nummer fehlt.
#execute store result score @e[tag=EtiWegFS.1NrFehlt] PZWegFS.1Wert run scoreboard players operation @s PZWegFS.1Wert += VarWegFS.1Vorgaenger PZWegFS.1Wert
#execute if entity @e[tag=EtiWegFS.1NrFehlt] run scoreboard players operation @s PZWegFS.1Wert -= VarWegFS.1Vorgaenger PZWegFS.1Wert
#tag @e[tag=EtiWegFS.1NrFehlt] remove EtiWegFS.1NrFehlt



#tag @e[distance=..1,type=minecraft:armor_stand,tag=EtiWegFS.1Ziel,tag=!EtiWegFS.1Erreicht,sort=nearest,limit=1] add EtiWegFS.1Erreicht




execute store result score VarWegFS.1X PZWegFS.1Wert run data get entity @e[type=minecraft:armor_stand,tag=EtiWegFS.1Ziel,limit=1] Pos[0] 1
execute store result score VarWegFS.1Z PZWegFS.1Wert run data get entity @e[type=minecraft:armor_stand,tag=EtiWegFS.1Ziel,limit=1] Pos[2] 1

execute store result score VarWegFS.1DeltaX PZWegFS.1Wert run data get entity @s Pos[0] 1
execute store result score VarWegFS.1DeltaZ PZWegFS.1Wert run data get entity @s Pos[2] 1

scoreboard players operation VarWegFS.1DeltaX PZWegFS.1Wert -= VarWegFS.1X PZWegFS.1Wert
scoreboard players operation VarWegFS.1DeltaZ PZWegFS.1Wert -= VarWegFS.1Z PZWegFS.1Wert




summon minecraft:marker ~1 ~ ~ {Tags:["EtiWegFS.1Alle","EtiWegFS.1Position"]}
summon minecraft:marker ~-1 ~ ~ {Tags:["EtiWegFS.1Alle","EtiWegFS.1Position"]}
summon minecraft:marker ~ ~ ~1 {Tags:["EtiWegFS.1Alle","EtiWegFS.1Position"]}
summon minecraft:marker ~ ~ ~-1 {Tags:["EtiWegFS.1Alle","EtiWegFS.1Position"]}

#summon minecraft:marker ~1 ~ ~1 {Tags:["EtiWegFS.1Alle","EtiWegFS.1Position"]}
#summon minecraft:marker ~-1 ~ ~1 {Tags:["EtiWegFS.1Alle","EtiWegFS.1Position"]}
#summon minecraft:marker ~-1 ~ ~-1 {Tags:["EtiWegFS.1Alle","EtiWegFS.1Position"]}
#summon minecraft:marker ~1 ~ ~-1 {Tags:["EtiWegFS.1Alle","EtiWegFS.1Position"]}


execute at @e[distance=..1.5,type=minecraft:marker,tag=EtiWegFS.1Position,sort=nearest,limit=8] unless entity @e[type=minecraft:armor_stand,tag=EtiWegFS.1Knoten] run summon minecraft:armor_stand ~ ~ ~ {Tags:["EtiWegFS.1Alle","EtiWegFS.1Knoten"]}

execute at @e[distance=..1.5,type=minecraft:armor_stand,tag=EtiWegFS.1Knoten,sort=nearest,limit=4] run teleport @e[distance=..1.5,type=minecraft:armor_stand,tag=EtiWegFS.1Knoten,sort=nearest,limit=8] ~ ~ ~ facing entity @s

scoreboard players set @e[distance=..1.5,type=minecraft:armor_stand,tag=EtiWegFS.1Knoten,sort=nearest,limit=4] PZWegFS.1Wert 10




















teleport @s ~ ~ ~ facing entity @e[type=minecraft:armor_stand,tag=EtiWegFS.1Ziel,tag=!EtiWegFS.1Erreicht,sort=nearest,limit=1] feet






teleport @s ~ ~ ~ facing entity @e[type=minecraft:armor_stand,tag=EtiWegFS.1Ziel,tag=!EtiWegFS.1Erreicht,sort=nearest,limit=1] feet

teleport @s[y_rotation=135..-135] ~ ~ ~ 180 0
teleport @s[y_rotation=-135..-45] ~ ~ ~ -90 0
teleport @s[y_rotation=-45..45] ~ ~ ~ 0 0
teleport @s[y_rotation=45..135] ~ ~ ~ 90 0


teleport @s[y_rotation=165..-165] ~ ~ ~ 180 0
teleport @s[y_rotation=-135..-45] ~ ~ ~ -90 0
teleport @s[y_rotation=-22.5..22.5] ~ ~ ~ 0 0
teleport @s[y_rotation=22.5..67.5] ~ ~ ~ 45 0
teleport @s[y_rotation=67.5..112.5] ~ ~ ~ 90 0



scoreboard players set 22.5 PZWegFS.1Wert 225

execute as @e[type=minecraft:armor_stand,tag=test,limit=1] at @s rotated as @p run teleport @s ~ ~ ~ ~ ~


execute store result score VarWegFS.1Richtung PZWegFS.1Wert run data get entity @e[type=minecraft:armor_stand,tag=test,limit=1] Rotation[0] 10

scoreboard players add VarWegFS.1Richtung PZWegFS.1Wert 1800
scoreboard players operation VarWegFS.1Richtung PZWegFS.1Wert /= 22.5 PZWegFS.1Wert

scoreboard players operation VarWegFS.1Richtung PZWegFS.1Wert *= 22.5 PZWegFS.1Wert

execute store result entity @e[type=minecraft:armor_stand,tag=test,limit=1] Rotation[0] float 0.1 run scoreboard players remove VarWegFS.1Richtung PZWegFS.1Wert 1800

data get entity @e[type=minecraft:armor_stand,tag=test,limit=1] Rotation[0]





execute store result score VarWegFS.1Richtung PZWegFS.1Wert run data get entity @s Rotation[0] 10

scoreboard players add VarWegFS.1Richtung PZWegFS.1Wert 180
scoreboard players operation VarWegFS.1Richtung PZWegFS.1Wert /= 225 PZWegFS.1Wert

scoreboard players operation VarWegFS.1Richtung PZWegFS.1Wert *= 22.5 PZWegFS.1Wert

execute store result entity @s Rotation[0] float 0.1 run scoreboard players remove VarWegFS.1Richtung PZWegFS.1Wert 180











execute store result score VarWegFS.1Neigung PZWegFS.1Wert run data get entity @s Rotation[1] 10




#execute as @e[distance=..3,type=minecraft:marker,tag=EtiWegFS.1Position,sort=nearest,limit=8] at @s run ride @s mount @e[distance=..0.1,type=minecraft:armor_stand,sort=nearest,limit=1]
#execute as @e[distance=..3,type=minecraft:marker,tag=EtiWegFS.1Position,sort=nearest,limit=8] on vehicle on passengers run kill @s

#execute if entity @e[type=minecraft:armor_stand,tag=EtiWegFS.1Ziel,tag=EtiWegFS.1Erreicht,sort=nearest,limit=1] run kill @e[type=minecraft:marker,tag=EtiWegFS.1Knoten,sort=nearest,limit=8]



execute at @s positioned ^ ^ ^1 at @e[distance=..0.5,type=minecraft:marker,tag=EtiWegFS.1Position,limit=1] run summon minecraft:armor_stand ~ ~ ~ {Small:true,NoGravity:true,Marker:true,Invisible:true,Tags:["EtiWegFS.1Alle","EtiWegFS.1Knoten"],ArmorItems:[{},{},{},{id:"minecraft:cyan_concrete",count:1}]}

kill @e[type=minecraft:marker,tag=EtiWegFS.1Knoten,sort=nearest,limit=4]

tag @s remove EtiWegFS.1Knoten


#say knoten
