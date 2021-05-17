# Die Variable für die Meter wie weit die Partikel-Funktion gehen soll, wird auf null gesetzt und im Anschluss wird die Funktion geladen. Dies erfolg ein zweites mal in 180°.
scoreboard players set VarZonS.1Meter PZZonS.1Ausl 0
execute positioned ^ ^ ^1 run function zonen-system:v1kugel_markierung_partikel

scoreboard players set VarZonS.1Meter PZZonS.1Ausl 0
execute rotated ~180 0 positioned ^ ^ ^1 run function zonen-system:v1kugel_markierung_partikel

# Der Rüstungsständer wird um drei Grad im Uhrzeigersinn rotiert.
teleport @s ~ ~ ~ ~3 0
