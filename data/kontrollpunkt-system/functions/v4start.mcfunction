# Spielern im Umkreis von 15 Metern werden 16 Rüstungsständer ins Inventar gelegt. Diese können platziert werden um Kontrollpunkte zu erstellen.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={CustomName:'{"text":"Kontrollpunkt","bold":true}',CustomNameVisible:true,Invisible:true,NoGravity:true,Passengers:[{Invisible:true,NoGravity:true,Small:true,Tags:["EtiKontPS.4Alle","EtiKontPS.4TeamROT"],id:"minecraft:armor_stand"},{Invisible:true,NoGravity:true,Small:true,Tags:["EtiKontPS.4Alle","EtiKontPS.4TeamBLAU"],id:"minecraft:armor_stand"}],Small:true,Tags:["EtiKontPS.4Alle","EtiKontPS.4Kontrollpunkt","EtiKontPS.4Plattform"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um einen Kontrollpunkt zu bauen"','"und um zwischen"','"diesen zu wechseln"'],minecraft:custom_name='{"text":"Kontrollpunkt","bold":true}',minecraft:custom_data={EigKontPS.4Alle:Alle},minecraft:enchantment_glint_override=true] 16

# Zwei Teams werden erstellt. Für rot und blau.
team add TMKontPS.4ROT ["Kontrollpunkt-System.4: ",{"text":"Team Rot","bold":true}]
team add TMKontPS.4BLAU ["Kontrollpunkt-System.4: ",{"text":"Team Blau","bold":true}]

# Die Teams bekommen ihre entsprechende Farbe.
team modify TMKontPS.4ROT color red
team modify TMKontPS.4BLAU color blue

# Vier Punkte-Ziele für den Auslöser, die Drehung und die Spieleranzahl der Teams.
scoreboard objectives add PZKontPS.4Wert trigger ["Kontrollpunkt-System.4: ",{"text":"Werte der Variablen","bold":true}]
scoreboard objectives add PZKontPS.4Dreh dummy ["Kontrollpunkt-System.4: ",{"text":"Drehung","bold":true}]

scoreboard objectives add PZKontPS.4ROT dummy ["Kontrollpunkt-System.4: ",{"text":"Spieler Team Rot","bold":true}]
scoreboard objectives add PZKontPS.4BLAU dummy ["Kontrollpunkt-System.4: ",{"text":"Spieler Team Blau","bold":true}]
