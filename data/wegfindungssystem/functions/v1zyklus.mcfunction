# Wenn der Startpunkt-Rüstungsständer platziert wurde, wird von seiner Position zentrisch aus die Erstellen-Funktion geladen
#execute as @e[tag=EtiWegFS.1Erstellen] at @s align xyz positioned ~0.5 ~ ~0.5 run function wegfindungssystem:v1erstellen

# Solange noch nicht der Zielpunkt gefunden wurde, wird von Knoten-Rüstungsständern aus die Knoten-Funktion aufgerufen.
#execute unless entity @e[tag=EtiWegFS.1Fertig] if entity @e[tag=EtiWegFS.1Ziel] as @e[tag=EtiWegFS.1Knoten] at @s align xyz positioned ~0.5 ~ ~0.5 run function wegfindungssystem:v1knoten



scoreboard players add VarWegFS.1Tick PZWegFS.1Wert 1

execute if score VarWegFS.1Tick PZWegFS.1Wert matches 50.. if entity @e[type=minecraft:armor_stand,tag=EtiWegFS.1Ziel,tag=!EtiWegFS.1Erreicht] as @e[type=minecraft:armor_stand,tag=EtiWegFS.1Knoten] at @s run function wegfindungssystem:v1knoten

execute if score VarWegFS.1Tick PZWegFS.1Wert matches 50.. run scoreboard players set VarWegFS.1Tick PZWegFS.1Wert 0

#kill @e[tag=EtiWegFS.1Alle]







