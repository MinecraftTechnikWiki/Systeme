# Jeden Tick werden die Lebenspunkte der Tiere in einen Vergleispunktestand gespeichert und danach wird der aktuelle Lebenspunktewert ermittelt.
execute as @e[tag=EtiLebP.2Leben] run scoreboard players operation @s PZLebP.2Vergl = @s PZLebP.2Leben
execute as @e[tag=EtiLebP.2Leben] store result score @s PZLebP.2Leben run data get entity @s Health

# Alle Tiere die mit den Spawn-Eiern erschaffen wurden und somit das entsprechende Etikett besitzen werden geprüft ob sie noch ihre aktuellen Herzen haben, wenn nicht wird die Funktion für das jeweilige Tier aufgerufen.
execute as @e[tag=EtiLebP.2Leben] unless score @s PZLebP.2Vergl = @s PZLebP.2Leben run function lebenspunkte-system:v2leben
