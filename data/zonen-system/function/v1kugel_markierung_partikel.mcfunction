# Die Variable wird hochgezählt und anschließend wird geprüft ob sie gleich dem Wert der Reichweite entspricht, sodass Partikel entstehen, ansonsten wird die Partikel-Funktion in Blickrichtung um einen Meter nach vorne erneut aufgerufen.
scoreboard players add VarZonS.1Meter PZZonS.1Ausl 1
execute if score VarZonS.1Meter PZZonS.1Ausl = @s PZZonS.1Ausl run particle minecraft:totem_of_undying ~ ~0.5 ~ 0 0 0 0.1 5 force @a[distance=..50,tag=EtiZonS.1Ausgewaehlt]
execute if score VarZonS.1Meter PZZonS.1Ausl <= @s PZZonS.1Ausl positioned ^ ^ ^1 run function zonen-system:v1kugel_markierung_partikel
