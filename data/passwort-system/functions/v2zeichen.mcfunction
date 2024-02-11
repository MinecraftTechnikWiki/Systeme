# Für die vereinfachte Selektor-Auswahl werden einfach alle Etiketten des Spielers in den Markierer kopiert.
data modify entity @s Tags set from entity @p Tags

# Die Eigenschaft im Datenspeicher wird geleert und anschließend wieder befüllt. Abhängig davon welche Zeichen im Passwort enthalten sein sollen. Dabei steht jede Zahl für eine der vier Zeichenlisten.
data merge storage passwort-system:v2daten {EigPasswS.2Zeichenliste:[]}
execute if entity @s[tag=!EtiPasswS.2Ziffern] run data modify storage passwort-system:v2daten "EigPasswS.2Zeichenliste" append value 0
execute if entity @s[tag=!EtiPasswS.2Kleinbuchstaben] run data modify storage passwort-system:v2daten "EigPasswS.2Zeichenliste" append value 1
execute if entity @s[tag=!EtiPasswS.2Grossbuchstaben] run data modify storage passwort-system:v2daten "EigPasswS.2Zeichenliste" append value 2
execute if entity @s[tag=!EtiPasswS.2Sonderzeichen] run data modify storage passwort-system:v2daten "EigPasswS.2Zeichenliste" append value 3

# Von dem Markierer wird die UUID verwendet um eine Zufallszahl zu erhalten, anschließend wird diese Zahl mit Hilfe von Modulo auf den Zahlenbreich der Zeichenliste reduziert.
execute store result score VarPasswS.2Zufallswert PZPasswS.2Laenge run data get entity @s UUID[0]
execute store result score VarPasswS.2Auswahl PZPasswS.2Laenge run data get storage passwort-system:v2daten "EigPasswS.2Zeichenliste"
scoreboard players operation VarPasswS.2Zufallswert PZPasswS.2Laenge %= VarPasswS.2Auswahl PZPasswS.2Laenge

# In die Auswahl-Variable wird mit einer zufälligen Zahl bestückt, die in der Liste ist.
execute if score VarPasswS.2Zufallswert PZPasswS.2Laenge matches 0 store result score VarPasswS.2Auswahl PZPasswS.2Laenge run data get storage passwort-system:v2daten "EigPasswS.2Zeichenliste"[0]
execute if score VarPasswS.2Zufallswert PZPasswS.2Laenge matches 1 store result score VarPasswS.2Auswahl PZPasswS.2Laenge run data get storage passwort-system:v2daten "EigPasswS.2Zeichenliste"[1]
execute if score VarPasswS.2Zufallswert PZPasswS.2Laenge matches 2 store result score VarPasswS.2Auswahl PZPasswS.2Laenge run data get storage passwort-system:v2daten "EigPasswS.2Zeichenliste"[2]
execute if score VarPasswS.2Zufallswert PZPasswS.2Laenge matches 3 store result score VarPasswS.2Auswahl PZPasswS.2Laenge run data get storage passwort-system:v2daten "EigPasswS.2Zeichenliste"[3]

# Je nach dem welchen Wert die Auswahl-Variable hat, wird die entsprechende Zeichenliste herangezogen.
execute if score VarPasswS.2Auswahl PZPasswS.2Laenge matches 0 run data modify storage passwort-system:v2daten "EigPasswS.2Zeichenliste" set from storage passwort-system:v2daten "EigPasswS.2Ziffern"
execute if score VarPasswS.2Auswahl PZPasswS.2Laenge matches 1 run data modify storage passwort-system:v2daten "EigPasswS.2Zeichenliste" set from storage passwort-system:v2daten "EigPasswS.2Kleinbuchstaben"
execute if score VarPasswS.2Auswahl PZPasswS.2Laenge matches 2 run data modify storage passwort-system:v2daten "EigPasswS.2Zeichenliste" set from storage passwort-system:v2daten "EigPasswS.2Grossbuchstaben"
execute if score VarPasswS.2Auswahl PZPasswS.2Laenge matches 3 run data modify storage passwort-system:v2daten "EigPasswS.2Zeichenliste" set from storage passwort-system:v2daten "EigPasswS.2Sonderzeichen"

# Vom Markierer wird erneut die UUID verwendet um einen weiteren Zufallswert zu erhalten, dieser wird auch wieder auf die Länge der Zeichenliste reduziert. Anschließend wird die Zeichenlisten-Funktion geladen. Der Markierer wird danach nicht mehr gebraucht und entfernt.
execute store result score VarPasswS.2Zufallswert PZPasswS.2Laenge run data get entity @s UUID[1]
execute store result score VarPasswS.2Liste PZPasswS.2Laenge run data get storage passwort-system:v2daten "EigPasswS.2Zeichenliste"
scoreboard players operation VarPasswS.2Zufallswert PZPasswS.2Laenge %= VarPasswS.2Liste PZPasswS.2Laenge
kill @s
function passwort-system:v2zeichenliste

# Solange das Passwort noch nicht in seiner vollen Länge generiert wurde, wird die Funktion erneut aufgerufen, dabei immer mit einem weiteren Markierer.
scoreboard players remove VarPasswS.2Laenge PZPasswS.2Laenge 1
execute if score VarPasswS.2Laenge PZPasswS.2Laenge matches 1.. summon minecraft:marker run function passwort-system:v2zeichen
