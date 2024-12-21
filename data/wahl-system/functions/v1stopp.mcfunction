# Die zwei Punkte-Ziele werden entfernt.
scoreboard objectives remove PZWahlS.1Ausl
scoreboard objectives remove PZWahlS.1Wahl

# Das Buch wird aus den Inventaren gelöscht.
clear @a minecraft:book[minecraft:custom_data~{EigWahlS.1Alle:true}]

# Falls das Etikett noch vorhanden sein sollte, wird es entfernt.
tag @a[tag=EtiWahlS.1Auswahl] remove EtiWahlS.1Auswahl

# Gedroppte Gegenstände und alle Markierer werden gelöscht.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigWahlS.1Alle:true}] run kill @s
kill @e[tag=EtiWahlS.1Alle]
