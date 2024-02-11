
execute as @e[type=minecraft:armor_stand,tag=EtiZeiEin.2Erstellen] at @s positioned ~ ~2 ~ run function zeichen-eingabe:v2erstellen

# Wenn der Stock ausgewählt ist, erhält der jenige Spieler ein Etikett.
tag @a[nbt={SelectedItem:{tag:{EigZeiEin.2Stock:true} } }] add EtiZeiEin.2Ausgewaehlt

# Hat der Spieler den Stock ausgewählt und nicht den Wert null, so wird durch ihn die Auslöser-Funktion gestartet.
execute at @a[tag=EtiZeiEin.2Ausgewaehlt] as @e[distance=..5,type=minecraft:interaction,tag=EtiZeiEin.2Klick] if data entity @s attack on vehicle at @e[type=minecraft:marker,tag=EtiZeiEin.2Schild,sort=nearest,limit=1] run function zeichen-eingabe:v2klick

execute at @a as @e[distance=..5,type=minecraft:interaction,tag=EtiZeiEin.2Klick] run data remove entity @s attack

tellraw @a[tag=EtiZeiEin.2Ausgewaehlt,tag=!EtiZeiEin.2Auswahl] ["Zeichen-Eingabe.2:\n",{"text":"eingabe == ","color":"gray","bold":true},{"text":"wahr","color":"green","bold":true}]
tellraw @a[tag=!EtiZeiEin.2Ausgewaehlt,tag=EtiZeiEin.2Auswahl] ["Zeichen-Eingabe.2:\n",{"text":"eingabe == ","color":"gray","bold":true},{"text":"falsch","color":"red","bold":true}]

# Wenn der Spieler den Stock gerade ausgewählt hat oder ihne gerade nicht mehr auswählt bekommt er das Etikett oder es wird entfernt.
tag @a[tag=EtiZeiEin.2Ausgewaehlt,tag=!EtiZeiEin.2Auswahl] add EtiZeiEin.2Auswahl
tag @a[tag=!EtiZeiEin.2Ausgewaehlt,tag=EtiZeiEin.2Auswahl] remove EtiZeiEin.2Auswahl

# Das Etikett für die Auswahl des Stockes wird wieder entfernt.
tag @a[tag=EtiZeiEin.2Ausgewaehlt] remove EtiZeiEin.2Ausgewaehlt

# Nur wenn sich der nächstgelegene Spieler auf dem Esel sitzt, wird die Klick-Funktion gestartet.
#execute at @p[distance=..15,scores={PZZeiEin.2Klick=1..},nbt={RootVehicle:{Entity:{id:"minecraft:donkey",Tags:["EtiZeiEin.2Sitz"]} } }] as @e[type=minecraft:area_effect_cloud,tag=EtiZeiEin.2Zeichen,sort=nearest,limit=1] run function zeichen-eingabe:v2klick

# Wenn der Spieler in der Nähe der Zeichen-Partikelwolke einen Klick-wert von mindestens eins besitzt, wird ihm im Chat die aktuelle Zeichenkette angezeigt.
#execute at @e[type=minecraft:area_effect_cloud,tag=EtiZeiEin.2Zeichen,sort=nearest,limit=1] run tellraw @p[distance=..5,scores={PZZeiEin.2Klick=1..}] ["Zeichen-Eingabe.2:\n",{"text":"zeichenkette == \"","bold":true},{"block":"~ ~ ~","nbt":"Text1","interpret":true},{"text":"\"","bold":true}]

# Falls Spieler den Klick-Wert mindestens bei eins besitzen, wird er wieder auf null gesetzt.
#scoreboard players set @a[scores={PZZeiEin.2Klick=1..}] PZZeiEin.2Klick 0

#execute as @e[type=minecraft:interaction,tag=EtiZeiEin.2Klick] store success score @s PZZeiEin.2Klick if data entity @s attack

#execute if entity @e[type=minecraft:interaction,scores={PZZeiEin.2Klick=1},limit=1] at @e[type=minecraft:marker,tag=EtiZeiEin.2Schild,sort=nearest,limit=1] run data merge block ~ ~ ~ {Text1:'[{"entity":"@e[type=minecraft:text_display,limit=1]","nbt":"text","interpret":true},{"entity":"@e[type=minecraft:interaction,scores={PZZeiEin.2Klick=1},limit=1]","nbt":"CustomName","interpret":true}]'}

#execute if entity @e[type=minecraft:interaction,scores={PZZeiEin.2Klick=1},limit=1] at @e[type=minecraft:marker,tag=EtiZeiEin.2Schild,sort=nearest,limit=1] run data modify entity @e[type=minecraft:text_display,limit=1] text set from block ~ ~ ~ Text1

#execute as @e[type=minecraft:interaction,scores={PZZeiEin.2Klick=1}] at @s run say @e[type=minecraft:text_display,tag=EtiZeiEin.2Ausgabe,sort=nearest,limit=1] 

# Wenn der Stock ausgewählt ist, erhält der jenige Spieler ein Etikett.
#tag @a[nbt={SelectedItem:{tag:{EigZeiEin.2Stock:true} } }] add EtiZeiEin.2Ausgewaehlt

#execute as @a[tag=EtiZeiEin.2Ausgewaehlt,tag=!EtiZeiEin.2Auswahl] at @s run function zeichen-eingabe:v2erstellen

#execute at @a[tag=!EtiZeiEin.2Ausgewaehlt,tag=EtiZeiEin.2Auswahl] at @e[tag=EtiZeiEin.2Mitte,sort=nearest,limit=1] run kill @e[distance=..10,tag=EtiZeiEin.2Zeichen]

# Wenn der Spieler den Stock gerade ausgewählt hat oder ihne gerade nicht mehr auswählt bekommt er das Etikett oder es wird entfernt.
#tag @a[tag=EtiZeiEin.2Ausgewaehlt,tag=!EtiZeiEin.2Auswahl] add EtiZeiEin.2Auswahl
#tag @a[tag=!EtiZeiEin.2Ausgewaehlt,tag=EtiZeiEin.2Auswahl] remove EtiZeiEin.2Auswahl

# Das Etikett für die Auswahl des Stockes wird wieder entfernt.
#tag @a[tag=EtiZeiEin.2Ausgewaehlt] remove EtiZeiEin.2Ausgewaehlt