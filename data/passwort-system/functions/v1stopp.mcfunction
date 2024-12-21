# Die Punkte-Ziele werden wieder gelöscht.
scoreboard objectives remove PZPasswS.1Bei
scoreboard objectives remove PZPasswS.1Nr

# Der Datenspeicher wird geleert.
data remove storage passwort-system:v1daten "EigPasswS.1Passwort"
data remove storage passwort-system:v1daten "EigPasswS.1Kennzeichen"
data remove storage passwort-system:v1daten "EigPasswS.1Zeichen"
data remove storage passwort-system:v1daten "EigPasswS.1Zeichenliste"
data remove storage passwort-system:v1daten "EigPasswS.1Ziffern"
data remove storage passwort-system:v1daten "EigPasswS.1Kleinbuchstaben"
data remove storage passwort-system:v1daten "EigPasswS.1Grossbuchstaben"
data remove storage passwort-system:v1daten "EigPasswS.1Sonderzeichen"

# Das Buch zum Schreiben des Passwortes wird entfernt.
clear @a minecraft:writable_book[minecraft:custom_data~{EigPasswS.1Alle:true}]

# Die Etiketten, die im Verlauf der Passwort-Eingabe vergeben wurden, werden entfernt.
tag @a[tag=EtiPasswS.1Nummer] remove EtiPasswS.1Nummer
tag @a[tag=EtiPasswS.1Auswahl] remove EtiPasswS.1Auswahl
tag @a[tag=EtiPasswS.1Beitritt] remove EtiPasswS.1Beitritt
tag @a[tag=EtiPasswS.1Passwort] remove EtiPasswS.1Passwort
tag @a[tag=EtiPasswS.1Angemeldet] remove EtiPasswS.1Angemeldet

# Falls das Buch auf den Boden geworfen wurde, erhält es ein Etikett und alle Objekte damit werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigPasswS.1Alle:true}] run kill @s
kill @e[tag=EtiPasswS.1Alle]
