# Das erste Zeichen vom möglichen Passwort wird geholt.
data modify storage passwort-system:v1daten "EigPasswS.1Kennzeichen" set string storage passwort-system:v1daten "EigPasswS.1Passwort" 0 1
data modify storage passwort-system:v1daten "EigPasswS.1Passwort" set string storage passwort-system:v1daten "EigPasswS.1Passwort" 1

# Die Zeichenlisten-Funktion wird mit allen vier Zeichenlisten geladen um zu überprüfen ob das jeweilige Zeichen im Passwort enthalten ist.
scoreboard players set VarPasswS.1Zeichen PZPasswS.1Nr 0
data modify storage passwort-system:v1daten "EigPasswS.1Zeichenliste" set from storage passwort-system:v1daten "EigPasswS.1Ziffern"
execute store result score VarPasswS.1Liste PZPasswS.1Nr run data get storage passwort-system:v1daten "EigPasswS.1Zeichenliste"
function passwort-system:v1zeichenliste
execute if score VarPasswS.1Zeichen PZPasswS.1Nr matches 1 run scoreboard players add VarPasswS.1Ziffer PZPasswS.1Nr 1

scoreboard players set VarPasswS.1Zeichen PZPasswS.1Nr 0
data modify storage passwort-system:v1daten "EigPasswS.1Zeichenliste" set from storage passwort-system:v1daten "EigPasswS.1Kleinbuchstaben"
execute store result score VarPasswS.1Liste PZPasswS.1Nr run data get storage passwort-system:v1daten "EigPasswS.1Zeichenliste"
function passwort-system:v1zeichenliste
execute if score VarPasswS.1Zeichen PZPasswS.1Nr matches 1 run scoreboard players add VarPasswS.1Kleinbuchstabe PZPasswS.1Nr 1

scoreboard players set VarPasswS.1Zeichen PZPasswS.1Nr 0
data modify storage passwort-system:v1daten "EigPasswS.1Zeichenliste" set from storage passwort-system:v1daten "EigPasswS.1Grossbuchstaben"
execute store result score VarPasswS.1Liste PZPasswS.1Nr run data get storage passwort-system:v1daten "EigPasswS.1Zeichenliste"
function passwort-system:v1zeichenliste
execute if score VarPasswS.1Zeichen PZPasswS.1Nr matches 1 run scoreboard players add VarPasswS.1Grossbuchstabe PZPasswS.1Nr 1

scoreboard players set VarPasswS.1Zeichen PZPasswS.1Nr 0
data modify storage passwort-system:v1daten "EigPasswS.1Zeichenliste" set from storage passwort-system:v1daten "EigPasswS.1Sonderzeichen"
execute store result score VarPasswS.1Liste PZPasswS.1Nr run data get storage passwort-system:v1daten "EigPasswS.1Zeichenliste"
function passwort-system:v1zeichenliste
execute if score VarPasswS.1Zeichen PZPasswS.1Nr matches 1 run scoreboard players add VarPasswS.1Sonderzeichen PZPasswS.1Nr 1

# Diese Funktion wird erneut aufgerufen, bis alle Zeichen des Passworts durchgegangen sind.
scoreboard players remove VarPasswS.1Laenge PZPasswS.1Nr 1
execute if score VarPasswS.1Laenge PZPasswS.1Nr matches 1.. run function passwort-system:v1zeichen
