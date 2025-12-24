# Wenn Spieler das Namensschild ausgewählt haben, erhalten sie ein Etikett.
execute as @a if items entity @s weapon.* minecraft:name_tag[minecraft:custom_data~{EigPasswS.2Passwort:true}] run tag @s add EtiPasswS.2Ausgewaehlt

# Spieler die das Namenschild gerade ausgewählt haben, erhalten einen Wert, der dafür sorgt, dass die Auslöser-Funktion aufgerufen wird und Spieler die noch nicht ihre Passwort-Länge eingestellt haben, erhalten den Wert 12.
scoreboard players set @a[tag=EtiPasswS.2Ausgewaehlt,tag=!EtiPasswS.2Auswahl] PZPasswS.2Ausl -99
execute as @a[tag=EtiPasswS.2Ausgewaehlt,tag=!EtiPasswS.2Auswahl] unless score @s PZPasswS.2Laenge matches 0.. run scoreboard players set @s PZPasswS.2Laenge 12

# Wenn das Namensschild ausgewählt, wird die Längen-Funktion aufgerufen.
execute as @a[tag=EtiPasswS.2Ausgewaehlt] unless entity @s[scores={PZPasswS.2Ausl=0}] run function passwort-system:v2ausloeser

# Es wird ein Etikett gegeben oder genommen, je nach dem ob man gerade das Namensschild ausgewählt hat, oder nicht.
tag @a[tag=EtiPasswS.2Ausgewaehlt,tag=!EtiPasswS.2Auswahl] add EtiPasswS.2Auswahl
tag @a[tag=!EtiPasswS.2Ausgewaehlt,tag=EtiPasswS.2Auswahl] remove EtiPasswS.2Auswahl

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiPasswS.2Ausgewaehlt] remove EtiPasswS.2Ausgewaehlt
