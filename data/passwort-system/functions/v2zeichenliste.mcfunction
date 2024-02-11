# Die Listen-Längen-Variable wird um eins reduziert.
scoreboard players remove VarPasswS.2Liste PZPasswS.2Laenge 1

# Wenn die Funktion an der richtigen Position in der Liste angekommen ist, wird das Zeichen aus der Zeichenliste in das Passwort übertragen.
execute if score VarPasswS.2Zufallswert PZPasswS.2Laenge = VarPasswS.2Liste PZPasswS.2Laenge run data modify storage passwort-system:v2daten "EigPasswS.2Passwort" append from storage passwort-system:v2daten "EigPasswS.2Zeichenliste"[-1]
data remove storage passwort-system:v2daten "EigPasswS.2Zeichenliste"[-1]

# Solange die Listen-Längen-Variable größer oder gleich dem Zufallswert ist, wird diese Funktion erneut aufgerufen.
execute if score VarPasswS.2Liste PZPasswS.2Laenge >= VarPasswS.2Zufallswert PZPasswS.2Laenge run function passwort-system:v2zeichenliste
