# Das Punkte-Ziel wird wieder entfernt.
scoreboard objectives remove PZKontPS.2Nr

# Allen Spieler die das Etikett besitzen, wird es entfernt.
tag @a[tag=EtiKontPS.2Nummer] remove EtiKontPS.2Nummer

# Der Parcours wird wieder entfernt und dabei droppen die Wägeplatten.
fill ~3 ~ ~-2 ~18 ~10 ~-17 minecraft:air replace

# Alle gedroppten Wägeplatten und Objekte mit dem Etikett werden entfernt
execute as @e[dx=18,dy=15,dz=-18,type=minecraft:item] if items entity @s contents minecraft:light_weighted_pressure_plate run kill @s
kill @e[tag=EtiKontPS.2Alle]
