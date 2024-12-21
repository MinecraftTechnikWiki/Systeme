# Die beiden Teams werden entfernt.
team remove TMKontPS.4ROT
team remove TMKontPS.4BLAU

# Die vier Punkte-Ziele werden entfernt.
scoreboard objectives remove PZKontPS.4Wert
scoreboard objectives remove PZKontPS.4Dreh

scoreboard objectives remove PZKontPS.4ROT
scoreboard objectives remove PZKontPS.4BLAU

# Die Rüstungsständer mit entsprechenden Eigenschaft werden aus dem Inventar gelöscht.
clear @a minecraft:armor_stand[minecraft:custom_data~{EigKontPS.4Alle:Alle}]

# Die Kontrollpunkte werden durch Luft ersetzt.
execute at @e[type=minecraft:armor_stand,tag=EtiKontPS.4Kontrollpunkt] run fill ~-4 ~ ~-4 ~4 ~ ~4 minecraft:air replace

# Gegenstände die auf dem Boden geworfen wurden, erhalten ein Etikett und alle Objekte mit diesem Etikett werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents minecraft:armor_stand[minecraft:custom_data~{EigKontPS.4Alle:Alle}] run kill @s
kill @e[tag=EtiKontPS.4Alle]
