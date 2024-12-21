# Das Punkte-Ziel wird wieder gelöscht.
scoreboard objectives remove PZPasswS.2Ausl
scoreboard objectives remove PZPasswS.2Laenge

# Der Datenspeicher wird geleert.
data remove storage passwort-system:v2daten "EigPasswS.2Bool"
data remove storage passwort-system:v2daten "EigPasswS.2Passwort"
data remove storage passwort-system:v2daten "EigPasswS.2Argumente"
data remove storage passwort-system:v2daten "EigPasswS.2Zeichenliste"
data remove storage passwort-system:v2daten "EigPasswS.2Ziffern"
data remove storage passwort-system:v2daten "EigPasswS.2Kleinbuchstaben"
data remove storage passwort-system:v2daten "EigPasswS.2Grossbuchstaben"
data remove storage passwort-system:v2daten "EigPasswS.2Sonderzeichen"

# Das Buch zum Schreiben des Passwortes wird entfernt.
clear @a minecraft:name_tag[minecraft:custom_data~{EigPasswS.2Alle:true}]

# Die Etiketten, die im Verlauf der Passwort-Eingabe vergeben wurden, werden entfernt.
tag @a[tag=EtiPasswS.2Auswahl] remove EtiPasswS.2Auswahl
tag @a[tag=EtiPasswS.2KeineZiffern] remove EtiPasswS.2KeineZiffern
tag @a[tag=EtiPasswS.2KeineKleinbuchstaben] remove EtiPasswS.2KeineKleinbuchstaben
tag @a[tag=EtiPasswS.2KeineGrossbuchstaben] remove EtiPasswS.2KeineGrossbuchstaben
tag @a[tag=EtiPasswS.2KeineSonderzeichen] remove EtiPasswS.2KeineSonderzeichen

# Falls das Buch auf den Boden geworfen wurde, wird es samt mit allen Objekte entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigPasswS.2Alle:true}] run kill @s
kill @e[tag=EtiPasswS.2Alle]
