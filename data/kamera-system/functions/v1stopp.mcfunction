# Die Punkte-Ziele werden entfernt.
scoreboard objectives remove PZKamS.1Ausl
scoreboard objectives remove PZKamS.1Nr

# Die einzelnen Gegenstände die für die Kameras benötigt werden, werden entfernt.
clear @a *[minecraft:custom_data~{EigKamS.1Alle:true}]

# Das eventuell noch vorhandene Etikett wird entfernt.
tag @a[tag=EtiKamS.1Auswahl] remove EtiKamS.1Auswahl

# Die Kamera-Halter und die Tische werden entfernt.
execute at @e[type=minecraft:armor_stand,tag=EtiKamS.1Kamera] align y run setblock ~ ~1 ~ minecraft:air replace
execute at @e[type=minecraft:armor_stand,tag=EtiKamS.1Monitor] align y run fill ~-1 ~1 ~-1 ~1 ~1 ~1 minecraft:air replace

# Eventuell auf den Boden gedroppte Gegenstände werden etikettiert und alle Objekte mit dem Etikett werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigKamS.1Alle:true}] run kill @s
kill @e[tag=EtiKamS.1Alle]
