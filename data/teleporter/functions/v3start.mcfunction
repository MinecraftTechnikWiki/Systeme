# Das Punkte-Ziel für den Auslöser wird hinzugefügt, damit der Spieler auf Textnachrichten klicken kann.
scoreboard objectives add PZTeleP.3Nr trigger ["Teleporter.3: ",{"text":"Portalnummer","bold":true}]

# Ein Rüstungsständer mit der Funktion Teleporter zu erschaffen beim Platzieren, wird dem Spieler gegeben.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={CustomName:'{"text":"Teleporter","color":"dark_purple","bold":true}',CustomNameVisible:true,Invisible:true,NoGravity:true,Tags:["EtiTeleP.3Alle","EtiTeleP.3Teleporter"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um einen Teleporter zu bauen"','"und um zwischen"','"diesen zu wechseln"'],minecraft:custom_name='{"text":"Teleporter","color":"dark_purple","bold":true}',minecraft:custom_data={EigTeleP.3Alle:true,EigTeleP.3Teleporter:true},minecraft:enchantment_glint_override=true] 16

# Eine Nachricht mit Anleitung für den Spieler.
tellraw @a[distance=..15] ["Teleporter.3: ",{"text":"Platziere mindestens zwei Teleporter um zwischen beiden wechseln zu können. Um einen Teleporter wieder entfernen zu können, wirf einen Teleporter als Gegenstand auf einen platzierten und du erhälst beide als Drop zurück.","bold":true}]

# Der Chunk wird aktiviert.
forceload add ~ ~
