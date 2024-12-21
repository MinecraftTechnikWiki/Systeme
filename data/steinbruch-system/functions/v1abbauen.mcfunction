# Es wird geprüft ob der Block unter dem Bohrer abgebaut werden kann, nur dann wird er abgebaut und der Bohrer wird bewegt.
execute store success score VarStBrSy.1Abbauen PZStBrSy.1Wert unless block ~ ~-1 ~ #minecraft:wither_immune
execute if score VarStBrSy.1Abbauen PZStBrSy.1Wert matches 1 run setblock ~ ~-1 ~ minecraft:air destroy
execute if score VarStBrSy.1Abbauen PZStBrSy.1Wert matches 1 run teleport @s ~1 ~ ~ ~ ~
execute if score VarStBrSy.1Abbauen PZStBrSy.1Wert matches 1 run playsound minecraft:block.anvil.use master @a[distance=..25] ~ ~ ~ 1 0.5 1

# Wenn der Bohrer nicht abbauen konnte, wird er gedroppt und anschließend entfernt.
execute if score VarStBrSy.1Abbauen PZStBrSy.1Wert matches 0 run summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:armor_stand",count:1,components:{"minecraft:custom_data":{EigStBrSy.1Alle:true,EigStBrSy.1Bohrer:true},"minecraft:custom_name":'{"text":"Bohrer","bold":true}',"minecraft:lore":['"Platziere den Rüstungsständer"','"damit der Bohrer"','"aufgebaut wird."'],"minecraft:entity_data":{id:"minecraft:armor_stand",ShowArms:true,NoBasePlate:true,NoGravity:true,DisabledSlots:2039552,ArmorItems:[{},{},{},{id:"minecraft:iron_trapdoor",count:1}],Pose:{LeftLeg:[0.0f,0.0f,12.0f],RightLeg:[0.0f,0.0f,-12.0f],LeftArm:[0.0f,0.0f,180.0f],RightArm:[0.0f,0.0f,180.0f]},Tags:["EtiStBrSy.1Alle","EtiStBrSy.1Bohrer","EtiStBrSy.1Erstellen"] } } } }
execute if score VarStBrSy.1Abbauen PZStBrSy.1Wert matches 0 run kill @s
execute if score VarStBrSy.1Abbauen PZStBrSy.1Wert matches 0 run playsound minecraft:block.anvil.land master @a[distance=..25] ~ ~ ~ 1 0.5 1

# Gegenstände die vom abgebauten Block gedroppt sind, werden zu einen zufälligen Sammler in der Nähe teleportiert.
execute as @e[distance=..1,type=minecraft:item,sort=nearest] positioned ~-5 ~-2 ~-5 at @e[dx=10,dy=512,dz=10,type=minecraft:armor_stand,tag=EtiStBrSy.1Geruest,sort=nearest,limit=1] at @e[distance=..8,type=minecraft:armor_stand,tag=EtiStBrSy.1Sammler,sort=random,limit=1] run teleport @s ~ ~ ~

# Jeder Schritt des Bohrers wird gezählt. Erreicht er vor sich den Rand wird er um eine Reihe weiter geschoben. Falls er die letzte Reihe erreicht hat, wird er um eine Ebene nach unten teleportiert und kann dort von vorne beginnen.
scoreboard players add @s PZStBrSy.1Wert 1
scoreboard players add @s[scores={PZStBrSy.1Wert=7..}] PZStBrSy.1Versetzen 1
teleport @s[scores={PZStBrSy.1Wert=7..,PZStBrSy.1Versetzen=..7}] ~-6 ~ ~1 ~ ~
teleport @s[scores={PZStBrSy.1Wert=7..,PZStBrSy.1Versetzen=7..}] ~-6 ~-1 ~-6 ~ ~
scoreboard players set @s[scores={PZStBrSy.1Wert=7..,PZStBrSy.1Versetzen=7..}] PZStBrSy.1Versetzen 0
scoreboard players set @s[scores={PZStBrSy.1Wert=7..}] PZStBrSy.1Wert 0
