# Wurde der Rüstungsständer platziert, wird von ihm aus die Erstellen-Funktion geladen
execute as @e[type=minecraft:armor_stand,tag=EtiZeiEin.2Erstellen] at @s positioned ~ ~2 ~ run function zeichen-eingabe:v2erstellen

# Wenn der Stock ausgewählt ist, erhält der jenige Spieler ein Etikett.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigZeiEin.2Stock:true}] run tag @s add EtiZeiEin.2Ausgewaehlt

# Hat der Spieler den Stock ausgewählt und auf ein Interaktionsobjekt mit der linken Maustste geklickt, so wird die Klick-Funktion aufgerufen.
execute at @a[tag=EtiZeiEin.2Ausgewaehlt] as @e[distance=..5,type=minecraft:interaction,tag=EtiZeiEin.2Klick] if data entity @s attack on vehicle at @s run function zeichen-eingabe:v2klick

# Alle Interaktionsobjekte werden wieder anklickbar gemacht, in dem die Eigenschaft, die den Linksklick erfasst, geleert wird.
execute at @a as @e[distance=..5,type=minecraft:interaction,tag=EtiZeiEin.2Klick] run data remove entity @s attack

# Der Spieler erhält im Chat die Rückmeldung, ob er den magischen stock ausgewählt hat oder nicht.
tellraw @a[tag=EtiZeiEin.2Ausgewaehlt,tag=!EtiZeiEin.2Auswahl] ["Zeichen-Eingabe.2:\n",{"text":"eingabe == ","color":"gray","bold":true},{"text":"wahr","color":"green","bold":true}]
tellraw @a[tag=!EtiZeiEin.2Ausgewaehlt,tag=EtiZeiEin.2Auswahl] ["Zeichen-Eingabe.2:\n",{"text":"eingabe == ","color":"gray","bold":true},{"text":"falsch","color":"red","bold":true}]

# Wenn der Spieler den Stock gerade ausgewählt hat oder ihn gerade nicht mehr auswählt bekommt er das Etikett oder es wird entfernt.
tag @a[tag=EtiZeiEin.2Ausgewaehlt,tag=!EtiZeiEin.2Auswahl] add EtiZeiEin.2Auswahl
tag @a[tag=!EtiZeiEin.2Ausgewaehlt,tag=EtiZeiEin.2Auswahl] remove EtiZeiEin.2Auswahl

# Das Etikett für die Auswahl des Stockes wird wieder entfernt.
tag @a[tag=EtiZeiEin.2Ausgewaehlt] remove EtiZeiEin.2Ausgewaehlt
