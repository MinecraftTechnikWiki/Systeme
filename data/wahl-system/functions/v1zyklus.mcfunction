# Wenn mindestens ein Spieler eine Wahlentscheidung getroffen hat, wird die Gewählt-Funktion ausgelöst.
execute if entity @p[scores={PZWahlS.1Wahl=1..5}] run function wahl-system:v1gewaehlt

# Wenn Spieler das Buch ausgewählt haben, bekommen sie das entsprechende Etikett.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigWahlS.1Wahl:true}] run tag @s add EtiWahlS.1Ausgewaehlt

# Spieler schalten die Auslöser-Funktion frei, in dem sie das Buch auswählen oder wenn sie eine Option vom Auslöser angeklickt haben.
scoreboard players set @a[tag=EtiWahlS.1Ausgewaehlt,tag=!EtiWahlS.1Auswahl] PZWahlS.1Ausl -99
execute as @a[tag=EtiWahlS.1Ausgewaehlt] unless entity @s[scores={PZWahlS.1Ausl=0}] at @s run function wahl-system:v1ausloeser

# Wenn Spieler gerade erst zum Buch wechseln oder es abwählen wird das Etikett vergeben oder entfernt.
tag @a[tag=EtiWahlS.1Ausgewaehlt,tag=!EtiWahlS.1Auswahl] add EtiWahlS.1Auswahl
tag @a[tag=!EtiWahlS.1Ausgewaehlt,tag=EtiWahlS.1Auswahl] remove EtiWahlS.1Auswahl

# Das Etikett wird wieder entfernt, sodass es nur aktiv bei der Auswahl des Buches vorhanden ist.
tag @a[tag=EtiWahlS.1Ausgewaehlt] remove EtiWahlS.1Ausgewaehlt
