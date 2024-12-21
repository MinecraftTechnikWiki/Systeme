# Wenn der Stock ausgewählt ist, erhält der jenige Spieler ein Etikett.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigZeiEin.1Stock:true}] run tag @s add EtiZeiEin.1Ausgewaehlt

# Wenn der Spieler gerade zum Slot mit dem Stock gewechselt hat, wird ihm ein Wert gegeben, sodass im Anschluss die Funktion geladen wird.
scoreboard players set @a[tag=EtiZeiEin.1Ausgewaehlt,tag=!EtiZeiEin.1Auswahl] PZZeiEin.1Ausl -99

# Hat der Spieler den Stock ausgewählt und nicht den Wert null, so wird durch ihn die Auslöser-Funktion gestartet.
execute as @a[tag=EtiZeiEin.1Ausgewaehlt] unless entity @s[scores={PZZeiEin.1Ausl=0}] at @s as @e[type=minecraft:marker,tag=EtiZeiEin.1Zeichenkette,sort=nearest,limit=1] run function zeichen-eingabe:v1ausloeser

# Wenn der Spieler den Stock gerade ausgewählt hat oder ihn gerade nicht mehr auswählt bekommt er das Etikett oder es wird entfernt.
tag @a[tag=EtiZeiEin.1Ausgewaehlt,tag=!EtiZeiEin.1Auswahl] add EtiZeiEin.1Auswahl
tag @a[tag=!EtiZeiEin.1Ausgewaehlt,tag=EtiZeiEin.1Auswahl] remove EtiZeiEin.1Auswahl

# Das Etikett für die Auswahl des Stockes wird wieder entfernt.
tag @a[tag=EtiZeiEin.1Ausgewaehlt] remove EtiZeiEin.1Ausgewaehlt
