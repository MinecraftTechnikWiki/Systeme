
#give @a[distance=..15] minecraft:writable_book{EigWahlS.1Alle:true,EigWahlS.1Buch:true,display:{Name:'{"text":"Wahlmöglichkeiten","color":"dark_purple","bold":true}',Lore:['"Tippe in das Buch"','"einen Eintrag der zur"','"Wahl hinzugefügt werden soll."'] } }

# Es werden zwei Punkte-Ziele erstellt, welche für den Auslöser und das Wahl-Ergebnis genutzt werden.
scoreboard objectives add PZWahlS.1Ausl trigger ["Wahl-System.1: ",{"text":"Auslöser für Nachrichten","bold":true}]
scoreboard objectives add PZWahlS.1Wahl dummy ["Wahl-System.1: ",{"text":"Wahl abgestimmt","bold":true}]

# Die Variable für das Anzeigen von Sekunden wird auf 15 gesetzt.
scoreboard players set VarWahlS.1Sekunde PZWahlS.1Wahl 15

# Spieler im Umkreis von 15 Blöcken erhalten ein Buch mit Verzauberungsschimmer.
give @a[distance=..15] minecraft:book{EigWahlS.1Alle:true,EigWahlS.1Wahl:true,Enchantments:[{id:-1}],display:{Name:'{"text":"Wahl","color":"dark_purple","bold":true}',Lore:['"Wähle das Buch aus"','"um die Stimme"','"für die Wahl zu vergeben."'] } }

# Es werden fünf Rüstungsständer ezeugt die die zu wählenden Objekte darstellen. Hierbei bekommen alle einen Wert aufsteigend von eins bis fünf.
summon minecraft:armor_stand ~ ~1 ~ {Small:true,NoGravity:true,CustomNameVisible:true,CustomName:'{"text":"Buch","color":"gray","bold":true}',Tags:["EtiWahlS.1Alle","EtiWahlS.1Wahl"]}
scoreboard players add @e[type=minecraft:armor_stand,tag=EtiWahlS.1Wahl] PZWahlS.1Ausl 1

summon minecraft:armor_stand ~ ~2 ~ {Small:true,NoGravity:true,CustomNameVisible:true,CustomName:'{"text":"Schwert","color":"aqua","bold":true}',Tags:["EtiWahlS.1Alle","EtiWahlS.1Wahl"]}
scoreboard players add @e[type=minecraft:armor_stand,tag=EtiWahlS.1Wahl] PZWahlS.1Ausl 1

summon minecraft:armor_stand ~ ~3 ~ {Small:true,NoGravity:true,CustomNameVisible:true,CustomName:'{"text":"Trank","color":"red","bold":true}',Tags:["EtiWahlS.1Alle","EtiWahlS.1Wahl"]}
scoreboard players add @e[type=minecraft:armor_stand,tag=EtiWahlS.1Wahl] PZWahlS.1Ausl 1

summon minecraft:armor_stand ~ ~4 ~ {Small:true,NoGravity:true,CustomNameVisible:true,CustomName:'{"text":"Rüstung","color":"light_purple","bold":true}',Tags:["EtiWahlS.1Alle","EtiWahlS.1Wahl"]}
scoreboard players add @e[type=minecraft:armor_stand,tag=EtiWahlS.1Wahl] PZWahlS.1Ausl 1

summon minecraft:armor_stand ~ ~5 ~ {Small:true,NoGravity:true,CustomNameVisible:true,CustomName:'{"text":"Truhe","color":"gold","bold":true}',Tags:["EtiWahlS.1Alle","EtiWahlS.1Wahl"]}
scoreboard players add @e[type=minecraft:armor_stand,tag=EtiWahlS.1Wahl] PZWahlS.1Ausl 1
