# Wenn noch kein Monitor mit Tisch platziert wurde, wird dem Kamera-Rüstungsständer ein Etikett gegeben.
execute unless entity @e[type=minecraft:armor_stand,tag=EtiKamS.1Monitor] run tag @s add EtiKamS.1MonitorFehlt

# Ebenfalls wird geprüft ob sich an der Position der neuen Kamera auch ein Halter befindet, nur dann wird das Etikett vergeben.
execute if block ~ ~1 ~ minecraft:lever[face=wall,powered=false] run tag @s[tag=!EtiKamS.1MonitorFehlt] add EtiKamS.1Kamera

# Wenn die Kamera einen Halter hat, wird ihm Kopfslot des Rüstungsständers ein Spielerkopf kopiert mit der Textur einer Kamera.
item replace entity @s[tag=EtiKamS.1Kamera] armor.head with minecraft:player_head[minecraft:custom_name='{"text":"Kamera"}',minecraft:profile={properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMTQ0MjJhODJjODk5YTljMTQ1NDM4NGQzMmNjNTRjNGFlN2ExYzRkNzI0MzBlNmU0NDZkNTNiOGIzODVlMzMwIn19fQ=="}]}]

# Die Kamera wird etwas nach oben teleportiert und bekommt eine Nummer, die höher ist, als die letzte.
teleport @s[tag=EtiKamS.1Kamera] ~ ~0.5 ~
execute store result score @s[tag=EtiKamS.1Kamera] PZKamS.1Nr run scoreboard players add VarKamS.1Nummer PZKamS.1Nr 1

# Falls keine Kamer-Halterung vorhanden war, wird ein Drop erzeugt der die Kamera beinhaltet.
execute if entity @s[tag=!EtiKamS.1Kamera] run summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:armor_stand",count:1,components:{"minecraft:custom_data":{EigKamS.1Alle:true},"minecraft:enchantment_glint_override":true,"minecraft:custom_name":'{"text":"Kamera","color":"aqua","bold":true}',"minecraft:lore":['"Platziere den Rüstungsständer"','"unter einem Kamera-Ständer"','"um die Kamera zu erzeugen."'],"minecraft:entity_data":{id:"minecraft:armor_stand",Invisible:true,NoGravity:true,Tags:["EtiKamS.1Alle","EtiKamS.1Erstellen"] } } } }

# Es wird eine Fehlermeldung ausgegeben, wenn es keine Halterung gibt.
execute if entity @s[tag=!EtiKamS.1Kamera,tag=!EtiKamS.1MonitorFehlt] run tellraw @a[distance=..5] ["Kamera-System.1:\n",{"text":"Ein Kamera-Ständer konnte an der Position der Kamera nicht gefunden werden werden.","color":"red","bold":true}]

# Es wird eine Fehlermeldung ausgegeben, wenn es keinen Monitor gibt.
execute if entity @s[tag=EtiKamS.1MonitorFehlt] run tellraw @a[distance=..5] ["Kamera-System.1:\n",{"text":"Die Kamera konnte nicht an einem Kamera-Ständer aufgehängt werden, da es keinen Kamera-Tisch gibt.","color":"red","bold":true}]

# Das Etikett wird entfernt, wenn die Kamera einen Halter hat.
tag @s[tag=EtiKamS.1Kamera] remove EtiKamS.1Erstellen

# Falls die Kamera nicht erstellt werden konnte, wird der Rüstungsständer gelöscht.
kill @s[tag=!EtiKamS.1Kamera]
