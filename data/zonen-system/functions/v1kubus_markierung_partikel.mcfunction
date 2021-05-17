# Das Lagerfeuer-Partikel wird erzeugt.
particle minecraft:totem_of_undying ~ ~ ~ 0 0 0 0.1 5 force @a[distance=..50,tag=EtiZonS.1Ausgewaehlt]

# Die Längen-Variable wird um eins erhöht und anschließend wird geprüft ob diese kleiner als die maximale Länge ist. Solange das der Fall ist, wird die Partikel-Funktion erneut um einen Meter in Blickrichtung versetzt selbst aufgerufen.
scoreboard players add VarZonS.1Laenge PZZonS.1Ausl 1
execute if score VarZonS.1Laenge PZZonS.1Ausl < @s PZZonS.1Ausl positioned ^ ^ ^1 run function zonen-system:v1kubus_markierung_partikel
