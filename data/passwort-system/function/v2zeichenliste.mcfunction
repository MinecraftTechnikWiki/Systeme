# Beim Aufurf 1 wird die Länge der gewünschten Zeichenliste ermittelt und in die Auswahl-Variable gespeichert.
$execute if score VarPasswS.2Aufruf PZPasswS.2Ausl matches 1 run return run execute store result score VarPasswS.2Auswahl PZPasswS.2Laenge run data get storage passwort-system:v2daten "EigPasswS.2Zeichenliste"[$(Index)]

# Beim Aufruf 2 wird das zufalls ausgewählte Zeichen in die Argument-Eigenschaft kopiert.
$execute if score VarPasswS.2Aufruf PZPasswS.2Ausl matches 2 run return run data modify storage passwort-system:v2daten "EigPasswS.2Argumente".Zeichen set from storage passwort-system:v2daten "EigPasswS.2Zeichenliste"[$(Index)]

# Beim Aufruf 3 wird der bereits generierte Teil des Passworts mit dem nächsten Zeichen fürs Passwort zusammengefügt.
execute unless score VarPasswS.2Aufruf PZPasswS.2Ausl matches 3 run return 0
$data modify storage passwort-system:v2daten "EigPasswS.2Argumente".Passwort set value "$(Passwort)$(Zeichen)"
