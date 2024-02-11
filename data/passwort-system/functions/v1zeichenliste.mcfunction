# Das einzelne Zeichen wird in eine separate Eigenschaft kopiert, um nicht das Original beim Vergleichen zu verlieren.
data modify storage passwort-system:v1daten "EigPasswS.1Zeichen" set from storage passwort-system:v1daten "EigPasswS.1Kennzeichen"

# Beim Prüfen, ob das Zeichen im Passwort enthalten ist, wird dieses durch ein Zeichen aus der Zeichenliste ersetzt. Falls es das gleiche Zeichen war, schlägt dieser Vorgang fehl.
execute store success score VarPasswS.1ZeichenUngleich PZPasswS.1Nr run data modify storage passwort-system:v1daten "EigPasswS.1Zeichen" set from storage passwort-system:v1daten "EigPasswS.1Zeichenliste"[0]
data remove storage passwort-system:v1daten "EigPasswS.1Zeichenliste"[0]

# Wenn das Zeichen enthalten ist, dann wird die Variable auf eins gesetzt.
execute if score VarPasswS.1ZeichenUngleich PZPasswS.1Nr matches 0 run scoreboard players set VarPasswS.1Zeichen PZPasswS.1Nr 1

# Wenn das Zeichen noch nicht gefunden wurde und die Funktion noch nicht ans Ende angekommen ist, wird die Funktion erneut aufgerufen.
scoreboard players remove VarPasswS.1Liste PZPasswS.1Nr 1
execute if score VarPasswS.1ZeichenUngleich PZPasswS.1Nr matches 1 if score VarPasswS.1Liste PZPasswS.1Nr matches 1.. run function passwort-system:v1zeichenliste

