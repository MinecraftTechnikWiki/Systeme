
# Jeden Tick werden die Lebenspunkte der Tiere in einen Vergleichspunktestand gespeichert und danach wird der aktuelle Lebenspunktewert ermittelt.
execute as @e[tag=EtiLebP.1Leben] run scoreboard players operation @s PZLebP.1Vergl = @s PZLebP.1Leben
execute as @e[tag=EtiLebP.1Leben] store result score @s PZLebP.1Leben run data get entity @s Health

# Alle Tiere die mit den Spawn-Eiern erschaffen wurden (entsprechendes Etikett) werden geprüft ob sie noch ihre aktuellen Herzen haben, wenn nicht wird deren Vergleichswert auf eins gesetzt und darauf hin die Funktion für das Tier aufgerufen.
execute as @e[tag=EtiLebP.1Leben] unless score @s PZLebP.1Vergl = @s PZLebP.1Leben at @e[type=minecraft:marker,tag=EtiLebP.1Schild,limit=1] run function lebenspunkte-system:v1leben
