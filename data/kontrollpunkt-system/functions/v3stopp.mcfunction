# Die beiden Teams werden wieder entfernt
team remove TMKontPS.3ROT
team remove TMKontPS.3BLAU

# Das Punkte-Ziel wird entfernt
scoreboard objectives remove PZKontPS.3Wurf

# Das Totem mit bestimmter Eigenschaft wird entfernt.
clear @a minecraft:totem_of_undying[minecraft:custom_data~{EigKontPS.3Alle:Alle}]

# Der Parcours wird wieder entfernt und die dabei droppen Wägeplatten.
fill ~3 ~ ~-2 ~21 ~10 ~-19 minecraft:air replace

# Falls Gegenstände mit entsprechender Eigenschaft auf dem Boden liegen werden diese und alle Objekte mit einem bestimmten Etikett gelöscht.
execute as @e[dx=20,dy=20,dz=-20,type=minecraft:item] if items entity @s contents minecraft:light_weighted_pressure_plate run kill @s
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigKontPS.3Alle:Alle}] run kill @s
kill @e[tag=EtiKontPS.3Alle]
