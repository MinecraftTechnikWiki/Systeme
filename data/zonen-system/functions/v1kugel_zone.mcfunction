# Die Koordinaten werden ausgelesen und werden in Variablen gespeichert.
execute store result score VarZonS.1X PZZonS.1Groes run data get entity @s Pos[0]
execute store result score VarZonS.1Y PZZonS.1Groes run data get entity @s Pos[1]
execute store result score VarZonS.1Z PZZonS.1Groes run data get entity @s Pos[2]

# Alle Spieler im Umkreis von 100 Metern, laden von ihrer Position die Positions-Spieler-Funktion.
execute at @a[distance=..100,tag=!EtiZonS.1InZone] run function zonen-system:v1kugel_spieler

# Um die Zone sichtbar zu machen wird die Zonen-Funktion geladen.
scoreboard players set VarZonS.1Zahl PZZonS.1Groes 0
function zonen-system:v1kugel_markierung_zone
