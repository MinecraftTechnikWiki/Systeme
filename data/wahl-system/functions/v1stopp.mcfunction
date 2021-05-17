# Die zwei Punkte-Ziele werden entfernt.
scoreboard objectives remove PZWahlS.1Ausl
scoreboard objectives remove PZWahlS.1Wahl

# Das Buch wird aus den Inventaren gelöscht.
clear @a minecraft:book{EigWahlS.1Alle:true}

# Falls das Etikett noch vorhanden sein sollte, wird es entfernt.
tag @a[tag=EtiWahlS.1Auswahl] remove EtiWahlS.1Auswahl

# Gedroppte Gegenstände bekommen ein Etikett und anschließend werden alle Drops und Rüstungsständer gelöscht.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigWahlS.1Alle:true} } }] add EtiWahlS.1Alle
kill @e[tag=EtiWahlS.1Alle]
