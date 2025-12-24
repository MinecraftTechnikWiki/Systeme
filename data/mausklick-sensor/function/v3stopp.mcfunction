# Das Punkte-Ziel wird entfernt.
scoreboard objectives remove PZMausKS.3Klick

# Die Farbstoffe mit den speziellen Eigenschaften werden entfernt.
clear @a *[minecraft:custom_data~{EigMausKS.3Alle:true}]

# Falls die Farbstoffe auf den Boden geworfen wurden, werden sie entfernt. Ebenso werden alle Objekte mit dem Etikett entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigMausKS.3Alle:true}] run kill @s
kill @e[tag=EtiMausKS.3Alle]