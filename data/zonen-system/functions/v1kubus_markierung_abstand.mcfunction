# Die Abstands-Variable wird um eins erhöht.
scoreboard players add VarZonS.1Abstand PZZonS.1Ausl 1

# Sobald die Variable gleich dem Wert der Einstellung entspricht, wird die Partikel-Funktion geladen, ansonsten wird die Abstands-Funktion erneut geladen, sofern der Wert kleiner ist.
execute if score VarZonS.1Abstand PZZonS.1Ausl = @s PZZonS.1Ausl run function zonen-system:v1kubus_markierung_partikel
execute if score VarZonS.1Abstand PZZonS.1Ausl < @s PZZonS.1Ausl positioned ^1 ^ ^-1 run function zonen-system:v1kubus_markierung_abstand
