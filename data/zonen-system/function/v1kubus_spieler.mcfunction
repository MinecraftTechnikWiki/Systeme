# Die Koordinaten des Spielers werden ausgelesen und jeweils in eine Variable gespeichert.
execute store result score VarZonS.1SpielerX PZZonS.1Groes run data get entity @p Pos[0]
execute store result score VarZonS.1SpielerY PZZonS.1Groes run data get entity @p Pos[1]
execute store result score VarZonS.1SpielerZ PZZonS.1Groes run data get entity @p Pos[2]

# Wenn die Spieler-Koordinate größer als der Ursprung und kleiner als das Delta sind, wird dem Spieler der Wert um eins erhöht.
execute if score VarZonS.1SpielerX PZZonS.1Groes >= VarZonS.1XUrsprung PZZonS.1Groes if score VarZonS.1SpielerX PZZonS.1Groes <= VarZonS.1XDelta PZZonS.1Groes run scoreboard players add @p PZZonS.1Ausl 1
execute if score VarZonS.1SpielerY PZZonS.1Groes >= VarZonS.1YUrsprung PZZonS.1Groes if score VarZonS.1SpielerY PZZonS.1Groes <= VarZonS.1YDelta PZZonS.1Groes run scoreboard players add @p PZZonS.1Ausl 1
execute if score VarZonS.1SpielerZ PZZonS.1Groes >= VarZonS.1ZUrsprung PZZonS.1Groes if score VarZonS.1SpielerZ PZZonS.1Groes <= VarZonS.1ZDelta PZZonS.1Groes run scoreboard players add @p PZZonS.1Ausl 1

# Nur wenn der Spieler den Wert drei besitzt, befindet er sich in der Zone und erhält ein Etikett dafür.
tag @p[distance=..0.1,scores={PZZonS.1Ausl=3}] add EtiZonS.1InZone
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
