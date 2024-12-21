# Wenn der Spieler keinen der Farbstoffe in der Hand hält, bekommt er den Wert null, ansonsten einen von drei weiteren Werten.
scoreboard players set @a[distance=..25,nbt=!{SelectedItem:{components:{"minecraft:custom_data":{EigMausKS.3Alle:true} } } }] PZMausKS.3Klick 0
scoreboard players set @a[distance=..25,nbt={SelectedItem:{id:"minecraft:lime_dye",components:{"minecraft:custom_data":{EigMausKS.3Alle:true} } } }] PZMausKS.3Klick 1
scoreboard players set @a[distance=..25,nbt={SelectedItem:{id:"minecraft:orange_dye",components:{"minecraft:custom_data":{EigMausKS.3Alle:true} } } }] PZMausKS.3Klick 2
scoreboard players set @a[distance=..25,nbt={SelectedItem:{id:"minecraft:red_dye",components:{"minecraft:custom_data":{EigMausKS.3Alle:true} } } }] PZMausKS.3Klick 3

# Wenn der Spieler keinen Farbstoff in der Hand hält, wird der Rüstungsständer entfernt, ansonsten wird er erzeugt und vor dem Spieler teleportiert.
execute at @a[distance=..25,scores={PZMausKS.3Klick=0}] run kill @e[distance=..2,type=minecraft:armor_stand,tag=EtiMausKS.3Sensor,sort=nearest,limit=1]
execute at @a[distance=..25,scores={PZMausKS.3Klick=1..}] run teleport @e[distance=..2,type=minecraft:armor_stand,tag=EtiMausKS.3Sensor,sort=nearest,limit=1] ^ ^1 ^0.5
execute at @a[distance=..25,scores={PZMausKS.3Klick=1..}] unless entity @e[distance=..2,type=minecraft:armor_stand,tag=EtiMausKS.3Sensor,sort=nearest,limit=1] run summon minecraft:armor_stand ^ ^1 ^0.5 {NoGravity:true,ShowArms:true,Invisible:true,Tags:["EtiMausKS.3Alle","EtiMausKS.3Sensor"]}

# Je nach dem welchen der drei Farbstoffe der Rüstungsständer in die Hand bekommen hat, wird ihm der entsprechende Wert zugewiesen.
scoreboard players set @e[type=minecraft:armor_stand,tag=EtiMausKS.3Sensor,nbt={HandItems:[{id:"minecraft:lime_dye"}]}] PZMausKS.3Klick 1
scoreboard players set @e[type=minecraft:armor_stand,tag=EtiMausKS.3Sensor,nbt={HandItems:[{id:"minecraft:orange_dye"}]}] PZMausKS.3Klick 2
scoreboard players set @e[type=minecraft:armor_stand,tag=EtiMausKS.3Sensor,nbt={HandItems:[{id:"minecraft:red_dye"}]}] PZMausKS.3Klick 3

# Je nach dem welchen Wert der rüstungsständer besitzt, wird dem nächstgelegenen Spieler eine entsprechende Titel-Nachricht ausgegeben.
execute at @e[type=minecraft:armor_stand,tag=EtiMausKS.3Sensor,scores={PZMausKS.3Klick=1}] run title @p[distance=..2,scores={PZMausKS.3Klick=1}] actionbar ["",{"text":"[ ","color":"gray","bold":true},{"text":"Klick 1","color":"green","bold":true},{"text":" ]","color":"gray","bold":true} ]
execute at @e[type=minecraft:armor_stand,tag=EtiMausKS.3Sensor,scores={PZMausKS.3Klick=2}] run title @p[distance=..2,scores={PZMausKS.3Klick=2}] actionbar ["",{"text":"[ ","color":"gray","bold":true},{"text":"Klick 2","color":"gold","bold":true},{"text":" ]","color":"gray","bold":true} ]
execute at @e[type=minecraft:armor_stand,tag=EtiMausKS.3Sensor,scores={PZMausKS.3Klick=3}] run title @p[distance=..2,scores={PZMausKS.3Klick=3}] actionbar ["",{"text":"[ ","color":"gray","bold":true},{"text":"Klick 3","color":"red","bold":true},{"text":" ]","color":"gray","bold":true} ]

# Wenn der Rüstungsständer einen Farbstoff in der Hand gehalten hat, wird dieser entfernt und sein Wert wird auf null gesetzt.
execute as @e[type=minecraft:armor_stand,tag=EtiMausKS.3Sensor,scores={PZMausKS.3Klick=1..}] run data remove entity @s HandItems[0]
scoreboard players set @e[type=minecraft:armor_stand,tag=EtiMausKS.3Alle,scores={PZMausKS.3Klick=1..}] PZMausKS.3Klick 0
