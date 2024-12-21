# Abhängig davon, ob ein Gerüst vorhanden ist, wird das Etikett entfernt.
execute store success score @e[distance=..8,type=minecraft:armor_stand,tag=EtiStBrSy.1Geruest,scores={PZStBrSy.1Wert=0},limit=1] PZStBrSy.1Wert run tag @s remove EtiStBrSy.1Erstellen

# Eine Erfolgs-Nachricht, wenn ein Gerüst vorhanden ist.
execute if entity @s[tag=!EtiStBrSy.1Erstellen] run tellraw @a[distance=..15] ["Steinbruch-System.1:\n",{"text":"Der Steinbruch wurde erfolgreich mit dem Bohrer ausgestattet.","color":"green","bold":true}]

# Eine Fehlermeldung wenn das Gerüst nicht vorhanden ist.
execute if entity @s[tag=EtiStBrSy.1Erstellen] run tellraw @a[distance=..15] ["Steinbruch-System.1:\n",{"text":"Es gibt in der Nähe keinen freies Steinbruch-Gerüst, woran der Bohrer befestigt werden könnte.","color":"red","bold":true}]

# Wenn kein Gerüst vorhanden ist, wird der Bohrer gedroppt und anschließend der Bohrer selbst gelöscht.
execute if entity @s[tag=EtiStBrSy.1Erstellen] run summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:armor_stand",count:1,components:{"minecraft:custom_data":{EigStBrSy.1Alle:true},"minecraft:custom_name":'{"text":"Bohrer","bold":true}',"minecraft:lore":['"Platziere den Rüstungsständer"','"neben einem Gerüst"','"damit der Bohrer"','"aufgebaut wird."'],"minecraft:entity_data":{id:"minecraft:armor_stand",Marker:true,ShowArms:true,NoBasePlate:true,NoGravity:true,DisabledSlots:2039552,ArmorItems:[{},{},{},{id:"minecraft:iron_trapdoor",count:1}],Pose:{LeftLeg:[0.0f,0.0f,12.0f],RightLeg:[0.0f,0.0f,-12.0f],LeftArm:[0.0f,0.0f,180.0f],RightArm:[0.0f,0.0f,180.0f]},Tags:["EtiStBrSy.1Alle","EtiStBrSy.1Bohrer","EtiStBrSy.1Erstellen"] } } } }
kill @s[tag=EtiStBrSy.1Erstellen]

# Der Bohrer wird an seine Start-Position gebracht.
execute at @e[distance=..8,type=minecraft:armor_stand,tag=EtiStBrSy.1Geruest,scores={PZStBrSy.1Wert=1},limit=1] run teleport @s[tag=!EtiStBrSy.1Erstellen] ~-3 ~ ~-3
