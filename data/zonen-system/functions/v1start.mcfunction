# Verschiedene Punkte-Ziele für verschiedene Aufgaben werden erstellt.
scoreboard objectives add PZZonS.1Ausl trigger ["Zonen-System.1: ",{"text":"Zonenoption angeklickt","bold":true}]
scoreboard objectives add PZZonS.1Groes dummy ["Zonen-System.1: ",{"text":"Zonen-Größe","bold":true}]
scoreboard objectives add PZZonS.1Nr dummy ["Zonen-System.1: ",{"text":"Spieler-UUID","bold":true}]
scoreboard objectives add PZZonS.1ZonenNr dummy ["Zonen-System.1: ",{"text":"Zonen-Nummer","bold":true}]
scoreboard objectives add PZZonS.1Rang minecraft.custom:minecraft.leave_game ["Zonen-System.1: ",{"text":"Rang und Spiel verlassen","bold":true}]

# Eine Konstante mit dem Wert minus eins wird erstellt und alle Spieler im Umkreis von 15 Blöcken erhalten den Wert fünf für die Größe der Zonen.
scoreboard players set KonstZonS.1MINUSEINS PZZonS.1Ausl -1
scoreboard players set @a[distance=..15] PZZonS.1Groes 5

# Ein Team wird erstellt, welches verwendet wird um Spielern die Spieler-gegen-Spieler-Regel auszuschalten.
team add TMZonS.1KeinPvP ["Zonen-System.1: ",{"text":"Kein PvP","bold":true}]
team modify TMZonS.1KeinPvP friendlyFire false

# Der Spielmodus wird auf Überleben gesetzt.
gamemode survival @a[distance=..15,gamemode=!survival]

# Spieler erhalten 30 Erfahrungslevels.
experience add @a[distance=..15] 30 levels

# Spieler im Umkreis von 15 Blöcken erhalten zwei mal 16 Rüstungsständer, zum Platzieren von Kugel- und Kubus-Zonen.
give @a[distance=..15] minecraft:armor_stand{EigZonS.1Alle:true,display:{Name:'{"text":"Kugel-Zone","color":"gold","bold":true}',Lore:['"Platziere den Rüstungsständer"','"um die Zone zu erzeugen"']},EntityTag:{Small:true,Marker:true,Invisible:true,NoGravity:true,CustomNameVisible:true,CustomName:'{"text":"-Zone","color":"gold","bold":true}',Tags:["EtiZonS.1Alle","EtiZonS.1Zone","EtiZonS.1Kugel"] } } 16
give @a[distance=..15] minecraft:armor_stand{EigZonS.1Alle:true,display:{Name:'{"text":"Kubus-Zone","color":"gold","bold":true}',Lore:['"Platziere den Rüstungsständer"','"um die Zone zu erzeugen"']},EntityTag:{Small:true,Marker:true,Invisible:true,NoGravity:true,CustomNameVisible:true,CustomName:'{"text":"-Zone","color":"gold","bold":true}',Tags:["EtiZonS.1Alle","EtiZonS.1Zone","EtiZonS.1Kubus"] } } 16

# Es wird eine Partikelwolke erzeugt, an deren Position ein Schild aufgestellt wird. Das wird benötigt um den Zonen-Namen zusammen zu fügen und der Zone schlussendlich übergeben zu können.
summon minecraft:area_effect_cloud ~ ~1 ~ {Duration:-1,Age:-2147483648,WaitTime:-2147483648,Particle:"minecraft:block minecraft:air",Tags:["EtiZonS.1Alle","EtiZonS.1Schild"],CustomName:'{"text":"Unbekannt","color":"red","bold":true}'}
execute at @e[tag=EtiZonS.1Schild] run setblock ~ ~ ~ minecraft:oak_sign replace

# Der Chunk wird aktiviert.
forceload add ~ ~
