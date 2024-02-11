# Es wird geprüft ob bereits ein Gerüst in der Nähe ist.
execute store result score VarStBrSy.1Bauwerk PZStBrSy.1Wert if entity @e[distance=..10,type=minecraft:armor_stand,tag=EtiStBrSy.1Geruest,tag=!EtiStBrSy.1Erstellen,sort=nearest,limit=1]

# Eine Nachricht um zu melden dass das Gerüst abgebaut wurde.
execute if score VarStBrSy.1Bauwerk PZStBrSy.1Wert matches 1 run tellraw @a[distance=..15] ["Steinbruch-System.1:\n",{"text":"Der Steinbruch wurde entfernt.","color":"yellow","bold":true}]

# Wenn ein Gerüst sich in der Nähe befindet, wird dieses samt Bohrer und Sammlern abgebaut und entfernt. Die Gegenstände für das System werden gedroppt.
execute if score VarStBrSy.1Bauwerk PZStBrSy.1Wert matches 1 at @e[distance=..10,type=minecraft:armor_stand,tag=EtiStBrSy.1Geruest,tag=!EtiStBrSy.1Erstellen,sort=nearest,limit=1] run fill ~-4 ~ ~-4 ~4 ~4 ~4 minecraft:air replace minecraft:oak_fence

# Der Bohrer wird entfernt und als Drop wieder erzeugt.
execute if score VarStBrSy.1Bauwerk PZStBrSy.1Wert matches 1 at @e[distance=..10,type=minecraft:armor_stand,tag=EtiStBrSy.1Geruest,sort=furthest,limit=1] positioned ~-5 ~ ~-5 store success score VarStBrSy.1Abbauen PZStBrSy.1Wert run kill @e[dx=10,dy=-512,dz=10,type=minecraft:armor_stand,tag=EtiStBrSy.1Bohrer,sort=nearest,limit=1]
execute if score VarStBrSy.1Bauwerk PZStBrSy.1Wert matches 1 if score VarStBrSy.1Abbauen PZStBrSy.1Wert matches 1 run summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:armor_stand",Count:1b,tag:{EigStBrSy.1Alle:true,display:{Name:'{"text":"Bohrer","bold":true}',Lore:['"Platziere den Rüstungsständer"','"neben einem Gerüst"','"damit der Bohrer"','"aufgebaut wird."']},EntityTag:{Marker:true,ShowArms:true,NoBasePlate:true,NoGravity:true,DisabledSlots:2039552,ArmorItems:[{},{},{},{id:"minecraft:iron_trapdoor",Count:1b}],Pose:{LeftLeg:[0.0f,0.0f,12.0f],RightLeg:[0.0f,0.0f,-12.0f],LeftArm:[180.0f],RightArm:[180.0f]},Tags:["EtiStBrSy.1Alle","EtiStBrSy.1Bohrer","EtiStBrSy.1Erstellen"] } } } }

# Das Gerüst und die Sammler werden gelöscht.
execute if score VarStBrSy.1Bauwerk PZStBrSy.1Wert matches 1 run summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:armor_stand",Count:2b,tag:{EigStBrSy.1Alle:true,display:{Name:'{"text":"Gerüst","bold":true}',Lore:['"Platziere den Rüstungsständer"','"um das Gerüst für"','"den Bohrer zu erstellen."','"Ein erneutes Platzieren neben"','"einem vorhandenen Gerüst"','"entfernt dieses samt Bohrer wieder."']},EntityTag:{Marker:true,Invisible:true,Tags:["EtiStBrSy.1Alle","EtiStBrSy.1Geruest","EtiStBrSy.1Erstellen"] } } } }
execute if score VarStBrSy.1Bauwerk PZStBrSy.1Wert matches 1 at @e[distance=..8,type=minecraft:armor_stand,tag=EtiStBrSy.1Sammler,sort=nearest] run summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:armor_stand",Count:1b,tag:{EigStBrSy.1Alle:true,display:{Name:'{"text":"Sammler","bold":true}',Lore:['"Platziere den Rüstungsständer"','"damit die Gegenstände"','"vom Bohrer an der Stelle des"','"Sammlers aufgesammelt werden."']},EntityTag:{Small:true,Marker:true,Invisible:true,NoGravity:true,ArmorItems:[{},{},{},{id:"minecraft:chest",Count:1b}],Tags:["EtiStBrSy.1Alle","EtiStBrSy.1Sammler"] } } } }

# Das Gerüst und die Sammler werden als Drops erzeugt.
execute if score VarStBrSy.1Bauwerk PZStBrSy.1Wert matches 1 run kill @e[distance=..10,type=minecraft:armor_stand,tag=EtiStBrSy.1Geruest,sort=nearest,limit=2]
execute if score VarStBrSy.1Bauwerk PZStBrSy.1Wert matches 1 run kill @e[distance=..8,type=minecraft:armor_stand,tag=EtiStBrSy.1Sammler,sort=nearest]

# Eine Nachricht um zu bestätigen, dass das Gerüst errichtet wurde.
execute if score VarStBrSy.1Bauwerk PZStBrSy.1Wert matches 0 run tellraw @a[distance=..15] ["Steinbruch-System.1:\n",{"text":"Der Steinbruch konnte erfolgreich errichtet werden.","color":"green","bold":true}]

# Zäune werden gerüstartig errichtet.
execute if score VarStBrSy.1Bauwerk PZStBrSy.1Wert matches 0 run fill ~-4 ~ ~-4 ~4 ~4 ~4 minecraft:oak_fence replace
execute if score VarStBrSy.1Bauwerk PZStBrSy.1Wert matches 0 run fill ~-3 ~ ~-3 ~3 ~4 ~3 minecraft:air replace
execute if score VarStBrSy.1Bauwerk PZStBrSy.1Wert matches 0 run fill ~-4 ~1 ~-3 ~4 ~3 ~3 minecraft:air replace
execute if score VarStBrSy.1Bauwerk PZStBrSy.1Wert matches 0 run fill ~-3 ~1 ~-4 ~3 ~3 ~4 minecraft:air replace

# Das Etikett wird entfernt damit diese Funktion nicht nochmal aufgerufen werden kann und das Gerüst erhält den wert null, da noch kein Bohrer vorhanden ist.
execute if score VarStBrSy.1Bauwerk PZStBrSy.1Wert matches 0 run tag @s remove EtiStBrSy.1Erstellen
execute if score VarStBrSy.1Bauwerk PZStBrSy.1Wert matches 0 run scoreboard players set @s PZStBrSy.1Wert 0
