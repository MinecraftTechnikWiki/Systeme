# Alle Spieler die noch nicht ihre UUID in einen Punktestand übertragen haben, übertragen von der UUID nur den Wert des ersten Feldes in den Punktestand.
execute as @a unless score @s PZZonS.1Nr = @s PZZonS.1Nr store result score @s PZZonS.1Nr run data get entity @s UUID[0]

# Alle Zonen-Rüstungsständer die augenblicklich platziert wurden, besitzen noch nicht den Spielernamen im Namen, weshalb genau diese die Zonen-Namen-Funktion aufrufen.
execute as @e[type=minecraft:armor_stand,tag=EtiZonS.1Zone,name="-Zone"] at @s run function zonen-system:v1zone_name

# Wenn der Spieler den Rüstungsständer ausgewählt hat, erhält er ein Etikett.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigZonS.1Alle:true}] run tag @s add EtiZonS.1Ausgewaehlt

# Wenn der Spieler gerade den Rüstungsständer ausgewählt hat, wird sein Auslöser-Wert gesetzt, damit er die Funktion lädt.
scoreboard players set @a[tag=EtiZonS.1Ausgewaehlt,tag=!EtiZonS.1Auswahl] PZZonS.1Ausl -99

# Wenn der Spieler gerade erst die Auswahl getroffen hat, erhält er ein Etikett. Es wird entfernt sobald er den Rüstungsständer nicht mehr ausgewählt hat.
tag @a[tag=EtiZonS.1Ausgewaehlt,tag=!EtiZonS.1Auswahl] add EtiZonS.1Auswahl
tag @a[tag=!EtiZonS.1Ausgewaehlt,tag=EtiZonS.1Auswahl] remove EtiZonS.1Auswahl

# Wenn der Spieler den Rüstungsständer ausgewählt hat und einen Auslöser-Wert besitzt, der nicht null ist, so wird die Auslöser-Funktion geladen.
execute as @a[tag=EtiZonS.1Ausgewaehlt] unless entity @s[scores={PZZonS.1Ausl=0}] at @s run function zonen-system:v1ausloeser

# Die Zonen-Namen werden unsichtbar gemacht, sofern kein Spieler der gleichen Zone in der Nähe ist, der einen Zonen-Rüstungsständer im Inventar ausgewählt hat.
execute as @e[type=minecraft:armor_stand,tag=EtiZonS.1Zone,nbt={CustomNameVisible:true}] run data merge entity @s {CustomNameVisible:false}
execute as @e[type=minecraft:armor_stand,tag=EtiZonS.1Zone] at @s at @a[distance=..100,tag=EtiZonS.1Ausgewaehlt] if score @s PZZonS.1ZonenNr = @p PZZonS.1Nr run data merge entity @s {CustomNameVisible:true}

# Spieler die das Spiel verlassen haben, bekommen das Etikett entfernt, damit sie beim Beitreten innerhalb einer Zone erneut die Nachricht für das Betreten der Zone erhalten.
tag @a[tag=EtiZonS.1Nachricht,scores={PZZonS.1Rang=1..}] remove EtiZonS.1Nachricht
scoreboard players set @a PZZonS.1Rang 2147483647

# Kugel-Zonen-Rüstungsständer laden die Kugel-Zonen-Funktion und Kubus-Zonen-Rüstungsständer laden die Kubus-Zonen-Funktion.
execute as @e[type=minecraft:armor_stand,tag=EtiZonS.1Zone,tag=EtiZonS.1Kugel] at @s run function zonen-system:v1kugel_zone
execute as @e[type=minecraft:armor_stand,tag=EtiZonS.1Zone,tag=EtiZonS.1Kubus] at @s run function zonen-system:v1kubus_zone

# Wenn der Spieler innerhalb einer Zone sich befindet, die mit einer anderen Zone überlappt, wird geprüft welche der beiden Zonen zuerst platziert wurde und falls der Spieler nicht die gleiche Nummer besitzt, wird ihm das Etikett für die Nachricht entfernt, damit er eine Nachricht für das Betreten einer anderen Zone erhält.
execute as @e[type=minecraft:armor_stand,tag=EtiZonS.1Zone] at @s at @a[distance=..100,tag=EtiZonS.1Nachricht] if score @s PZZonS.1Rang = @p PZZonS.1Rang unless score @p PZZonS.1ZonenNr = @s PZZonS.1ZonenNr run tag @p remove EtiZonS.1Nachricht
execute as @e[type=minecraft:armor_stand,tag=EtiZonS.1Zone] at @s at @a[distance=..100] if score @s PZZonS.1Rang = @p PZZonS.1Rang run scoreboard players operation @p PZZonS.1ZonenNr = @s PZZonS.1ZonenNr

# Von der Position der Zone aus, wird geprüft ob die Spieler noch nicht die Nachricht erhalten haben und einen Wert der kleiner als die größte Ganzzahl besitzen. Und nur wenn die Spieler den gleichen Wert wie die Zone besitzen, erhalten sie von dieser Zone eine Nachricht für das Betreten.
execute as @e[type=minecraft:armor_stand,tag=EtiZonS.1Zone] at @s at @a[distance=..100,tag=!EtiZonS.1Nachricht,scores={PZZonS.1Rang=..2147483646}] if score @s PZZonS.1Rang = @p PZZonS.1Rang run tellraw @p ["Zonen-System.1:\n",{"text":"Sie betreten [","color":"gray","bold":true},{"entity":"@s","nbt":"CustomName","interpret":true},{"text":"]","color":"gray","bold":true}]

# Die gleichen Spieler die für das Betreten der Zone eine Nachricht erhalten, bekommen auch Regenerations-, Sättigkeits- und Resistenz-Effekte.
execute as @e[type=minecraft:armor_stand,tag=EtiZonS.1Zone] at @s at @a[distance=..100,tag=!EtiZonS.1Nachricht,level=1..,scores={PZZonS.1Rang=..2147483646}] if score @s PZZonS.1Rang = @p PZZonS.1Rang if score @s PZZonS.1ZonenNr = @p PZZonS.1Nr run effect give @p minecraft:regeneration 10 255 true
execute as @e[type=minecraft:armor_stand,tag=EtiZonS.1Zone] at @s at @a[distance=..100,tag=!EtiZonS.1Nachricht,level=1..,scores={PZZonS.1Rang=..2147483646}] if score @s PZZonS.1Rang = @p PZZonS.1Rang if score @s PZZonS.1ZonenNr = @p PZZonS.1Nr run effect give @p minecraft:saturation 10 255 true
execute as @e[type=minecraft:armor_stand,tag=EtiZonS.1Zone] at @s at @a[distance=..100,tag=!EtiZonS.1Nachricht,level=1..,scores={PZZonS.1Rang=..2147483646}] if score @s PZZonS.1Rang = @p PZZonS.1Rang if score @s PZZonS.1ZonenNr = @p PZZonS.1Nr run effect give @p minecraft:resistance 10 255 true

# Damit der Spieler die Effekte nicht komplett kostenlos erhält, wird íhm ein Erfahrungspunkt abgezogen.
execute as @e[type=minecraft:armor_stand,tag=EtiZonS.1Zone] at @s at @a[distance=..100,tag=!EtiZonS.1Nachricht,level=1..,scores={PZZonS.1Rang=..2147483646}] if score @s PZZonS.1Rang = @p PZZonS.1Rang if score @s PZZonS.1ZonenNr = @p PZZonS.1Nr run experience add @p -1 points

# Wenn Spieler im Inventar einen Zonen-Rüstungsständer ausgewählt haben, wird ihnen über der Schnellleiste eine Titel-Nachricht von der Zone angezeigt in der sie sich befinden. Und das auch, wenn das ein überlappender Teil einer Zone ist.
execute as @e[type=minecraft:armor_stand,tag=EtiZonS.1Zone] at @s at @a[distance=..100,tag=EtiZonS.1Ausgewaehlt,scores={PZZonS.1Rang=..2147483646}] if score @s PZZonS.1Rang = @p PZZonS.1Rang run title @p actionbar ["",{"text":"[","color":"gray","bold":true},{"entity":"@s","nbt":"CustomName","interpret":true},{"text":"]","color":"gray","bold":true}]

# Alle Spieler die eine Zone betreten haben (Wert kleiner als größte Ganzzahl) und das Etikett für die Nachricht nicht besitzen, erhalten das Etikett.
tag @a[tag=!EtiZonS.1Nachricht,scores={PZZonS.1Rang=..2147483646}] add EtiZonS.1Nachricht

# Spieler die das Etikett für die Nachricht besitzen und auf keiner Zone mehr sind, erhalten die Nachricht. Anschließend wird das Etikett entfernt.
tellraw @a[tag=EtiZonS.1Nachricht,scores={PZZonS.1Rang=2147483647}] ["Zonen-System.1:\n",{"text":"Sie verlassen die Zone","color":"gray","bold":true}]
title @a[tag=EtiZonS.1Ausgewaehlt,scores={PZZonS.1Rang=2147483647}] actionbar ["",{"text":"Keine Zone","color":"gray","bold":true}]
tag @a[tag=EtiZonS.1Nachricht,scores={PZZonS.1Rang=2147483647}] remove EtiZonS.1Nachricht

# Damit beim erneuten Durchlauf das Verlassen des Spiels erkannt werden kann, wird der Wert wieder auf null gesetzt.
scoreboard players set @a[scores={PZZonS.1Rang=1..}] PZZonS.1Rang 0

# Spieler die im Abenteuermodus sind und in keiner Zone sich mehr aufhalten, werden wieder in den Überlebensmodus gesetzt.
gamemode survival @a[gamemode=adventure,tag=!EtiZonS.1InZone]

# Spieler die sich in einer Zone aufhalten werden in das Team gesteckt, während die die sich nicht in einer Zone befinden das Team wieder verlassen.
team join TMZonS.1KeinPvP @a[tag=EtiZonS.1InZone]
team leave @a[tag=!EtiZonS.1InZone,team=TMZonS.1KeinPvP]

# Etiketten der Spieler werden entfernt.
tag @a[tag=EtiZonS.1Ausgewaehlt] remove EtiZonS.1Ausgewaehlt
tag @a[tag=EtiZonS.1InZone] remove EtiZonS.1InZone
