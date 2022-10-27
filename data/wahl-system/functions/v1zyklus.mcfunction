
#execute as @a if data entity @s SelectedItem.tag.pages run function wahl-system:v1wahl

#tellraw @s ["Wahl-System.1:\n",{"text":"Neue Wahlmöglichkeit hinzugefügt: ","color":"red","bold":true},{"entity":"@s","nbt":"SelectedItem.tag.pages[0]","bold":true}]
#clear @s minecraft:writable_book{EigWahlS.1Buch:true}
#item replace entity @s weapon.mainhand with minecraft:writable_book{EigWahlS.1Alle:true,EigWahlS.1Buch:true,display:{Name:'{"text":"Wahlmöglichkeiten","color":"dark_purple","bold":true}',Lore:['"Tippe in das Buch"','"einen Eintrag der zur"','"Wahl hinzugefügt werden soll."'] } }

# Wenn mindestens ein Spieler eine Wahlentscheidung getroffen hat, wird die Gewählt-Funktion ausgelöst.
execute if entity @p[scores={PZWahlS.1Wahl=1..5}] run function wahl-system:v1gewaehlt

# Wenn Spieler das Buch ausgewählt haben, bekommen sie das entsprechende Etikett.
tag @a[nbt={SelectedItem:{tag:{EigWahlS.1Wahl:true} } }] add EtiWahlS.1Ausgewaehlt

# Spieler schalten die Auslöser-Funktion frei, in dem sie das Buch auswählen oder wenn sie eine Option vom Auslöser angeklickt haben.
scoreboard players set @a[tag=EtiWahlS.1Ausgewaehlt,tag=!EtiWahlS.1Auswahl] PZWahlS.1Ausl -99
execute as @a[tag=EtiWahlS.1Ausgewaehlt] unless entity @s[scores={PZWahlS.1Ausl=0}] at @s run function wahl-system:v1ausloeser

# Wenn Spieler gerade erst zum Buch wechseln oder es abwählen wird das Etikett vergeben oder entfernt.
tag @a[tag=EtiWahlS.1Ausgewaehlt,tag=!EtiWahlS.1Auswahl] add EtiWahlS.1Auswahl
tag @a[tag=!EtiWahlS.1Ausgewaehlt,tag=EtiWahlS.1Auswahl] remove EtiWahlS.1Auswahl

# Das Etikett wird wieder entfernt, sodass es nur aktiv bei der Auswahl des Buches vorhanden ist.
tag @a[tag=EtiWahlS.1Ausgewaehlt] remove EtiWahlS.1Ausgewaehlt
