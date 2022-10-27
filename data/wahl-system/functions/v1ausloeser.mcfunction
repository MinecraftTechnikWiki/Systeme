# Wenn ein Spieler eine der fünf möglichen Wahl-Objekte angeklickt hat, wird sein Auslöser-Wert in den Wahl-Wert geschrieben.
scoreboard players operation @s[scores={PZWahlS.1Ausl=1..5}] PZWahlS.1Wahl = @s PZWahlS.1Ausl

# Zuerst werden alle Wahl-Objekte auf den Wert null gesetzt und anschließend wird für jedes der Objekte geschaut welche Spieler für sie abgestimmt haben und diese Spieler sorgen dafür, dass das Wahl-Objekt eine Stimme mehr erhält. Die Stimmen werden aufsummiert.
scoreboard players set @e[type=minecraft:armor_stand,tag=EtiWahlS.1Wahl] PZWahlS.1Wahl 0
execute as @e[type=minecraft:armor_stand,tag=EtiWahlS.1Wahl] at @a if score @s PZWahlS.1Ausl = @p PZWahlS.1Wahl run scoreboard players add @s PZWahlS.1Wahl 1

# Die Gewinner-Variable wird auf null gesetzt und anschließend wird sie den größten Wert beinhalten die eines der Wahl-Objekte besitzt.
scoreboard players set VarWahlS.1Gewinner PZWahlS.1Wahl 0
scoreboard players operation VarWahlS.1Gewinner PZWahlS.1Wahl > @e[type=minecraft:armor_stand,tag=EtiWahlS.1Wahl] PZWahlS.1Wahl

# Anschließend werden die Gewinner hreausgesucht in dem deren Punktestand mit der Gewinner-Variable verglichen wird. Damit am Ende nur ein Gewinner vorhanden ist, auch wenn für mehrere Wahl-Objekte gleich abgestimmt wurde, überschreibt jeder Gewinner die Gewinner-Variable, sodass am Ende nur ein Wert dort stehen kann.
execute as @e[type=minecraft:armor_stand,tag=EtiWahlS.1Wahl] if score @s PZWahlS.1Wahl = VarWahlS.1Gewinner PZWahlS.1Wahl run scoreboard players operation VarWahlS.1Gewinner PZWahlS.1Wahl = @s PZWahlS.1Ausl

# Damit das Einbinden der Nummer, des Namens und die Anzahl der Stimmen einfacher zu handhaben ist, wird von dem entsprechenden Wahl-Objekt aus die Wahl-Benachrichtigung an den Spieler ausgegeben.
execute as @e[type=minecraft:armor_stand,tag=EtiWahlS.1Wahl,scores={PZWahlS.1Ausl=1},sort=nearest,limit=1] run tellraw @p ["Wahl-System.1:\n",{"text":"Nr. ","bold":true},{"score":{"name":"@s","objective":"PZWahlS.1Ausl"},"color":"dark_purple","bold":true}," ",{"extra":[{"entity":"@s","nbt":"CustomName","interpret":true},{"text":"]","color":"gray"}],"text":"[","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Truhe"} },"clickEvent":{"action":"run_command","value":"/trigger PZWahlS.1Ausl set 1"} },{"text":" == ","bold":true},{"score":{"name":"@s","objective":"PZWahlS.1Wahl"},"color":"dark_purple","bold":true}]

execute as @e[type=minecraft:armor_stand,tag=EtiWahlS.1Wahl,scores={PZWahlS.1Ausl=2},sort=nearest,limit=1] run tellraw @p ["",{"text":"Nr. ","bold":true},{"score":{"name":"@s","objective":"PZWahlS.1Ausl"},"color":"dark_purple","bold":true}," ",{"extra":[{"entity":"@s","nbt":"CustomName","interpret":true},{"text":"]","color":"gray"}],"text":"[","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Rüstung"} },"clickEvent":{"action":"run_command","value":"/trigger PZWahlS.1Ausl set 2"} },{"text":" == ","bold":true},{"score":{"name":"@s","objective":"PZWahlS.1Wahl"},"color":"dark_purple","bold":true}]

execute as @e[type=minecraft:armor_stand,tag=EtiWahlS.1Wahl,scores={PZWahlS.1Ausl=3},sort=nearest,limit=1] run tellraw @p ["",{"text":"Nr. ","bold":true},{"score":{"name":"@s","objective":"PZWahlS.1Ausl"},"color":"dark_purple","bold":true}," ",{"extra":[{"entity":"@s","nbt":"CustomName","interpret":true},{"text":"]","color":"gray"}],"text":"[","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Trank"} },"clickEvent":{"action":"run_command","value":"/trigger PZWahlS.1Ausl set 3"} },{"text":" == ","bold":true},{"score":{"name":"@s","objective":"PZWahlS.1Wahl"},"color":"dark_purple","bold":true}]

execute as @e[type=minecraft:armor_stand,tag=EtiWahlS.1Wahl,scores={PZWahlS.1Ausl=4},sort=nearest,limit=1] run tellraw @p ["",{"text":"Nr. ","bold":true},{"score":{"name":"@s","objective":"PZWahlS.1Ausl"},"color":"dark_purple","bold":true}," ",{"extra":[{"entity":"@s","nbt":"CustomName","interpret":true},{"text":"]","color":"gray"}],"text":"[","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Schwert"} },"clickEvent":{"action":"run_command","value":"/trigger PZWahlS.1Ausl set 4"} },{"text":" == ","bold":true},{"score":{"name":"@s","objective":"PZWahlS.1Wahl"},"color":"dark_purple","bold":true}]

execute as @e[type=minecraft:armor_stand,tag=EtiWahlS.1Wahl,scores={PZWahlS.1Ausl=5},sort=nearest,limit=1] run tellraw @p ["",{"text":"Nr. ","bold":true},{"score":{"name":"@s","objective":"PZWahlS.1Ausl"},"color":"dark_purple","bold":true}," ",{"extra":[{"entity":"@s","nbt":"CustomName","interpret":true},{"text":"]","color":"gray"}],"text":"[","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Buch"} },"clickEvent":{"action":"run_command","value":"/trigger PZWahlS.1Ausl set 5"} },{"text":" == ","bold":true},{"score":{"name":"@s","objective":"PZWahlS.1Wahl"},"color":"dark_purple","bold":true}]

# Damit der Spieler nach dem anklicken der Wahl-Möglichkeiten erneut die Berechtigung erhält um nochmals eine Option aktivieren zu können.
scoreboard players enable @s PZWahlS.1Ausl
scoreboard players set @s PZWahlS.1Ausl 0
