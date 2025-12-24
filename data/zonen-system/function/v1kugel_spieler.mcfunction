# Die Koordinaten des Spielers werden ausgelesen und in Variablen gespeichert.
execute store result score VarZonS.1SpielerX PZZonS.1Groes run data get entity @p Pos[0]
execute store result score VarZonS.1SpielerY PZZonS.1Groes run data get entity @p Pos[1]
execute store result score VarZonS.1SpielerZ PZZonS.1Groes run data get entity @p Pos[2]

# Um die drei Katheten zu erhalten, wird von der Spieler-Koordinate die Zonen-Koordinate abgezogen und gespeichert.
scoreboard players operation VarZonS.1SpielerX PZZonS.1Groes -= VarZonS.1X PZZonS.1Groes
scoreboard players operation VarZonS.1SpielerY PZZonS.1Groes -= VarZonS.1Y PZZonS.1Groes
scoreboard players operation VarZonS.1SpielerZ PZZonS.1Groes -= VarZonS.1Z PZZonS.1Groes

# Nach Pythagoras (a^2 + b^2 = c^2) werden die Katheten quadriert.
scoreboard players operation VarZonS.1SpielerX PZZonS.1Groes *= VarZonS.1SpielerX PZZonS.1Groes
scoreboard players operation VarZonS.1SpielerY PZZonS.1Groes *= VarZonS.1SpielerY PZZonS.1Groes
scoreboard players operation VarZonS.1SpielerZ PZZonS.1Groes *= VarZonS.1SpielerZ PZZonS.1Groes

# Nach der Quadrierung werden alle Quadrate aufsummiert und in den Punktestand des Spielers gespeichert.
scoreboard players operation @p PZZonS.1Ausl = VarZonS.1SpielerX PZZonS.1Groes
scoreboard players operation @p PZZonS.1Ausl += VarZonS.1SpielerY PZZonS.1Groes
scoreboard players operation @p PZZonS.1Ausl += VarZonS.1SpielerZ PZZonS.1Groes

# Bei der Distanz müsste die Wurzel gezogen werden, stattdessen wurde der Wert für Distanz der Zone quadriert und nun verglichen. Wenn die Distanz kleiner ist, wird der Spieler in der Zone sein und erhält ein Etikett.
execute if score @p PZZonS.1Ausl <= @s PZZonS.1Groes run tag @p add EtiZonS.1InZone
scoreboard players set @p PZZonS.1Ausl 0

# Der Rang der Zone wird nur dann in den Punktestand des Spielers gespeichert, wenn dieser kleiner ist als der vom Spieler.
scoreboard players operation @p[distance=..0.1,tag=EtiZonS.1InZone] PZZonS.1Rang < @s PZZonS.1Rang

# Wenn die Zonen-Nummer nicht mit der Spieler-Nummer übereinstimmt, ist der Spieler ein Fremder und bekommt dafür ein Etikett.
execute unless score @s PZZonS.1ZonenNr = @p[distance=..0.1,tag=EtiZonS.1InZone] PZZonS.1Nr run tag @p[distance=..0.1,tag=EtiZonS.1InZone] add EtiZonS.1Fremder

# Fremde werden in den Abenteuermodus gesetzt und erhalten den Effekt Abbaulähmung und Schwäche, damit sie absolut nichts abbauen oder beschädigen können.
gamemode adventure @p[distance=..0.1,gamemode=survival,tag=EtiZonS.1Fremder]
effect give @p[distance=..0.1,tag=EtiZonS.1Fremder] minecraft:mining_fatigue 1 255 true
effect give @p[distance=..0.1,tag=EtiZonS.1Fremder] minecraft:weakness 1 255 true

# Falls die Zone die Einstellung Sperrzone besitzt, werden Fremde der Zone verwiesen, in dem sie in entgegengesetzter Richtung des Zonen-Zentrum teleportiert werden.
execute facing entity @s[tag=EtiZonS.1Sperrzone] eyes as @p[distance=..0.1,tag=EtiZonS.1Fremder] positioned as @s run teleport @s ^ ^ ^-0.3

# Das Etikett wird anschließend wieder entfernt.
tag @p[distance=..0.1,tag=EtiZonS.1Fremder] remove EtiZonS.1Fremder
