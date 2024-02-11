# Das Punkte-Ziel wird wieder gelöscht.
scoreboard objectives remove PZPasswS.2Ausl
scoreboard objectives remove PZPasswS.2Laenge

# Der Datenspeicher wird geleert.
data remove storage passwort-system:v2daten "EigPasswS.2Bool"
data remove storage passwort-system:v2daten "EigPasswS.2Passwort"
data remove storage passwort-system:v2daten "EigPasswS.2Zeichenliste"
data remove storage passwort-system:v2daten "EigPasswS.2Ziffern"
data remove storage passwort-system:v2daten "EigPasswS.2Kleinbuchstaben"
data remove storage passwort-system:v2daten "EigPasswS.2Grossbuchstaben"
data remove storage passwort-system:v2daten "EigPasswS.2Sonderzeichen"

# Das Buch zum Schreiben des Passwortes wird entfernt.
clear @a minecraft:name_tag{EigPasswS.2Alle:true}

# Die Etiketten, die im Verlauf der Passwort-Eingabe vergeben wurden, werden entfernt.
tag @a[tag=EtiPasswS.2Auswahl] remove EtiPasswS.2Auswahl
tag @a[tag=EtiPasswS.2Ziffern] remove EtiPasswS.2Ziffern
tag @a[tag=EtiPasswS.2Kleinbuchstaben] remove EtiPasswS.2Kleinbuchstaben
tag @a[tag=EtiPasswS.2Grossbuchstaben] remove EtiPasswS.2Grossbuchstaben
tag @a[tag=EtiPasswS.2Sonderzeichen] remove EtiPasswS.2Sonderzeichen

# Der Amboss und das Schild werden entfernt.
execute at @e[type=minecraft:marker,tag=EtiPasswS.2Schild,sort=nearest,limit=1] run setblock ~ ~ ~ minecraft:air replace
execute at @e[type=minecraft:marker,tag=EtiPasswS.2Schild,sort=nearest,limit=1] run setblock ~ ~-1 ~ minecraft:air replace

# Falls das Buch auf den Boden geworfen wurde, erhält es ein Etikett und alle Objekte damit werden entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigPasswS.2Alle:true} } }] add EtiPasswS.2Alle
kill @e[tag=EtiPasswS.2Alle]