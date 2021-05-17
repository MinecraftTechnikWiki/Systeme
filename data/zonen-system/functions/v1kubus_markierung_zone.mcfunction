# Die Variable für den Selbstaufruf wird um eins erhöht.
scoreboard players add VarZonS.1Zahl PZZonS.1Groes 1

# Bevor die Zonen-Abstands-Funktion geladen wird, werden die Variablen dafür vorbereitet.
scoreboard players set VarZonS.1Abstand PZZonS.1Ausl 0
scoreboard players operation VarZonS.1Laenge PZZonS.1Ausl = @s PZZonS.1Ausl
scoreboard players operation VarZonS.1Laenge PZZonS.1Ausl *= KonstZonS.1MINUSEINS PZZonS.1Ausl
execute positioned ^1 ^ ^-1 run function zonen-system:v1kubus_markierung_abstand

# Diese Funktion wird dreimal sich selbst aufrufen und dabei die Rotion jeweils um 90° drehen.
execute if score VarZonS.1Zahl PZZonS.1Groes matches 1..3 rotated ~90 0 run function zonen-system:v1kubus_markierung_zone
