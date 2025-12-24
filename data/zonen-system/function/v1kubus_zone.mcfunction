# Die Koordinaten der Zone werden ausgelesen und in jeweils zwei Variablen gespeichert.
execute store result score VarZonS.1XUrsprung PZZonS.1Groes store result score VarZonS.1XDelta PZZonS.1Groes run data get entity @s Pos[0]
execute store result score VarZonS.1YUrsprung PZZonS.1Groes store result score VarZonS.1YDelta PZZonS.1Groes run data get entity @s Pos[1]
execute store result score VarZonS.1ZUrsprung PZZonS.1Groes store result score VarZonS.1ZDelta PZZonS.1Groes run data get entity @s Pos[2]

# Um die komplette Zone abzudecken, werden Variablen für den Ursprung um die Größe der Zone reduziert.
scoreboard players operation VarZonS.1XUrsprung PZZonS.1Groes -= @s PZZonS.1Ausl
scoreboard players operation VarZonS.1YUrsprung PZZonS.1Groes -= @s PZZonS.1Ausl
scoreboard players operation VarZonS.1ZUrsprung PZZonS.1Groes -= @s PZZonS.1Ausl

# Ebenfalls werden die Variablen für das Delta der Zone um die Größe addiert.
scoreboard players operation VarZonS.1XDelta PZZonS.1Groes += @s PZZonS.1Ausl
scoreboard players operation VarZonS.1YDelta PZZonS.1Groes += @s PZZonS.1Ausl
scoreboard players operation VarZonS.1ZDelta PZZonS.1Groes += @s PZZonS.1Ausl

# Von allen Spielern im Umkreis von 100 Blöcken wird die Positions-Spieler-Funktion an deren Position geladen.
execute at @a[distance=..100,tag=!EtiZonS.1InZone] run function zonen-system:v1kubus_spieler

# Um die Zone auch visuell anzuzeigen, wird die Zonen-Funktion geladen.
scoreboard players set VarZonS.1Zahl PZZonS.1Groes 0
function zonen-system:v1kubus_markierung_zone
