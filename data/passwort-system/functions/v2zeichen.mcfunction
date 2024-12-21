# Die Eigenschaft im Datenspeicher wird geleert um es anschließend wieder neu befüllen zu können. Dabei hängt es davon welche Zeichen im Passwort enthalten sein sollen. Dabei steht jede Zahl für eine der vier Zeichenlisten.
data merge storage passwort-system:v2daten {EigPasswS.2Zeichenliste:[]}
execute if entity @s[tag=!EtiPasswS.2KeineZiffern] run data modify storage passwort-system:v2daten "EigPasswS.2Zeichenliste" append value 0
execute if entity @s[tag=!EtiPasswS.2KeineKleinbuchstaben] run data modify storage passwort-system:v2daten "EigPasswS.2Zeichenliste" append value 1
execute if entity @s[tag=!EtiPasswS.2KeineGrossbuchstaben] run data modify storage passwort-system:v2daten "EigPasswS.2Zeichenliste" append value 2
execute if entity @s[tag=!EtiPasswS.2KeineSonderzeichen] run data modify storage passwort-system:v2daten "EigPasswS.2Zeichenliste" append value 3

# Es wird eine Zufallszahl erzeugt, welche anschließend mit Hilfe von Modulo auf den Zahlenbreich der Zeichenliste reduziert wird.
execute store result score VarPasswS.2Zufallswert PZPasswS.2Laenge run random value 0..3 passwort-system:v2zufall
execute store result score VarPasswS.2Auswahl PZPasswS.2Laenge run data get storage passwort-system:v2daten "EigPasswS.2Zeichenliste"

# Mit dem Aufruf 1 der Zeichenlisten-Funktion wird die Länge der ausgewählten Zeichenliste ermittelt.
execute store result storage passwort-system:v2daten "EigPasswS.2Argumente".Index int 1 run scoreboard players operation VarPasswS.2Zufallswert PZPasswS.2Laenge %= VarPasswS.2Auswahl PZPasswS.2Laenge
scoreboard players set VarPasswS.2Aufruf PZPasswS.2Ausl 1
function passwort-system:v2zeichenliste with storage passwort-system:v2daten "EigPasswS.2Argumente"

# Je nach dem welchen Wert die Auswahl-Variable hat, wird die entsprechende Zeichenliste herangezogen.
execute if score VarPasswS.2Auswahl PZPasswS.2Laenge matches 0 run data modify storage passwort-system:v2daten "EigPasswS.2Zeichenliste" set from storage passwort-system:v2daten "EigPasswS.2Ziffern"
execute if score VarPasswS.2Auswahl PZPasswS.2Laenge matches 1 run data modify storage passwort-system:v2daten "EigPasswS.2Zeichenliste" set from storage passwort-system:v2daten "EigPasswS.2Kleinbuchstaben"
execute if score VarPasswS.2Auswahl PZPasswS.2Laenge matches 2 run data modify storage passwort-system:v2daten "EigPasswS.2Zeichenliste" set from storage passwort-system:v2daten "EigPasswS.2Grossbuchstaben"
execute if score VarPasswS.2Auswahl PZPasswS.2Laenge matches 3 run data modify storage passwort-system:v2daten "EigPasswS.2Zeichenliste" set from storage passwort-system:v2daten "EigPasswS.2Sonderzeichen"

# Es wird ein weiterer Zufallswert erzeugt, welcher auch wieder auf die Länge der Zeichenliste mit Hilfe von Modulo reduziert wird. Anschließend wird die Zeichenlisten-Funktion mit dem Aufruf 2 aufgerufen um das zufällig ausgewählte Zeichen zu kopieren.
execute store result score VarPasswS.2Zufallswert PZPasswS.2Laenge run random value 0..256 passwort-system:v2zufall
execute store result score VarPasswS.2Liste PZPasswS.2Laenge run data get storage passwort-system:v2daten "EigPasswS.2Zeichenliste"
execute store result storage passwort-system:v2daten "EigPasswS.2Argumente".Index int 1 run scoreboard players operation VarPasswS.2Zufallswert PZPasswS.2Laenge %= VarPasswS.2Liste PZPasswS.2Laenge
scoreboard players set VarPasswS.2Aufruf PZPasswS.2Ausl 2
function passwort-system:v2zeichenliste with storage passwort-system:v2daten "EigPasswS.2Argumente"

# Mit dem Aufruf 3 der Zeichenlisten-Funktion wird das Passwort zusammengefügt.
scoreboard players set VarPasswS.2Aufruf PZPasswS.2Ausl 3
function passwort-system:v2zeichenliste with storage passwort-system:v2daten "EigPasswS.2Argumente"

# Solange das Passwort noch nicht in seiner vollen Länge generiert wurde, wird die Funktion erneut aufgerufen.
scoreboard players remove VarPasswS.2Laenge PZPasswS.2Laenge 1
execute if score VarPasswS.2Laenge PZPasswS.2Laenge matches 1.. run function passwort-system:v2zeichen
