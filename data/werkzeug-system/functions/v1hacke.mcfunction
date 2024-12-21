# Wenn man eine Hacke in der Haupthand ausgewählt hat, erhält man ein Etikett.
execute if items entity @s weapon.mainhand #minecraft:hoes run tag @s add EtiWerkS.1Hacke

# Bei Spielern die ihre Hacke mit Haltbarkeit verzaubert haben, wird dessen Verzauberungsstufe in einem Punkte-Ziel gespeichert.
execute store result score @s[tag=EtiWerkS.1Hacke] PZWerkS.1Verz run data get entity @s SelectedItem.components.minecraft:enchantments.levels.minecraft:unbreaking

# Nur wenn die Hacke verzaubert ist, wird die Funktion zwei Blöcke vor dem Spieler aufgerufen.
execute if entity @s[tag=EtiWerkS.1Hacke,scores={PZWerkS.1Verz=1..}] at @s rotated ~90 0 positioned ^2 ^1 ^ run function werkzeug-system:v1ernte

# Die Beschädigung wird um eins erhöht, wenn die Hacke verzaubert war, in dem die Hacke-Haltbarkeit-Funktion geladen wird.
item modify entity @s[tag=EtiWerkS.1Hacke,scores={PZWerkS.1Verz=1..}] weapon.mainhand werkzeug-system:v1abnutzung

# Wenn der Spieler eine verzauberte Hacke besaß wird sein Punktestand zurück gesetzt und das Etikett wird entfernt.
scoreboard players set @s[scores={PZWerkS.1Verz=1..}] PZWerkS.1Verz 0
tag @s[tag=EtiWerkS.1Hacke] remove EtiWerkS.1Hacke
