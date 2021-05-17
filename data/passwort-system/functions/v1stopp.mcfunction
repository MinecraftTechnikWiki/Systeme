# Die Punkte-Ziele werden wieder gelöscht.
scoreboard objectives remove PZPasswS.1Bei
scoreboard objectives remove PZPasswS.1Nr

# Der NBT-Speicher wird geleert.
data remove storage passwort-system:v1daten "EigPasswS.1Passwort"

# Das Buch zum Schreiben des Passwortes wird entfernt.
clear @a minecraft:writable_book{EigPasswS.1Alle:true}

# Die Etiketten, die im Verlauf der Passwort-Eingabe vergeben wurden, werden entfernt.
tag @a[tag=EtiPasswS.1Nummer] remove EtiPasswS.1Nummer
tag @a[tag=EtiPasswS.1Auswahl] remove EtiPasswS.1Auswahl
tag @a[tag=EtiPasswS.1Beitritt] remove EtiPasswS.1Beitritt
tag @a[tag=EtiPasswS.1Passwort] remove EtiPasswS.1Passwort
tag @a[tag=EtiPasswS.1Angemeldet] remove EtiPasswS.1Angemeldet

# Das Schild an der Position des Rüstungsständer wird entfernt.
execute at @e[type=minecraft:armor_stand,tag=EtiPasswS.1Schild] run setblock ~ ~ ~ minecraft:air replace

# Falls das Buch auf den Boden geworfen wurde, erhält es ein Etikett und alle Objekte damit werden entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigPasswS.1Alle:true} } }] add EtiPasswS.1Alle
kill @e[tag=EtiPasswS.1Alle]
