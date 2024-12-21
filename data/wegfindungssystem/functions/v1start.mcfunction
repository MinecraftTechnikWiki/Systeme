# Zwei Punkte-Ziele für die Berechnung des Weges werden erstellt.
scoreboard objectives add PZWegFS.1Wert dummy ["Wegfindungssystem.1: ",{"text":"Wert","bold":true}]
scoreboard objectives add PZWegFS.1Vergl dummy ["Wegfindungssystem.1: ",{"text":"Temporärer Wert","bold":true}]

# Die Variable Vorgänger wird angelegt und mit dem Wert eins belegt.
scoreboard players set VarWegFS.1Vorgaenger PZWegFS.1Wert 1

# Dem nächstgelegenen Spieler in einem Umkreis von 15 Metern werden zwei Rüstungsständer ins Inventar gelegt. Welche den Startpunkt und den Zielpunkt darstellen.
give @p[distance=..15] minecraft:armor_stand[minecraft:entity_data={CustomName:'{"text":"Startpunkt","color":"red","bold":true}',CustomNameVisible:true,Invisible:true,Small:true,Tags:["EtiWegFS.1Alle","EtiWegFS.1Knoten"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um den Startpunkt zu markieren"'],minecraft:custom_name='{"text":"Startpunkt","color":"red","bold":true}',minecraft:custom_data={EigWegFS.1Alle:true}]

give @p[distance=..15] minecraft:armor_stand[minecraft:entity_data={CustomName:'{"text":"Zielpunkt","color":"green","bold":true}',CustomNameVisible:true,Invisible:true,Small:true,Tags:["EtiWegFS.1Alle","EtiWegFS.1Ziel"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um den Zielpunkt zu markieren"'],minecraft:custom_name='{"text":"Zielpunkt","color":"green","bold":true}',minecraft:custom_data={EigWegFS.1Alle:true}]

give @p[distance=..15] minecraft:armor_stand[minecraft:entity_data={Invisible:true,Tags:["EtiWegFS.1Alle","EtiWegFS.1Entfernen"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um alle Objekte zu löschen"'],minecraft:custom_name='{"text":"Löschen","color":"yellow","bold":true}',minecraft:custom_data={EigWegFS.1Alle:true}]
