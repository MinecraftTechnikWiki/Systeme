# Spieler im Umkreis von 15 Blöcken erhalten einen Rüstungsständer und einen magischen Stock.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={Invisible:true,Marker:true,Small:true,Tags:["EtiZeiEin.2Alle","EtiZeiEin.2Erstellen"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um eine Zeichen-Eingabe"','"zu erstellen."'],minecraft:custom_name='{"text":"Zeichen-Eingabe","color":"dark_purple","bold":true}',minecraft:custom_data={EigZeiEin.2Alle:true},minecraft:enchantment_glint_override=true]

give @a[distance=..15] minecraft:stick[minecraft:lore=['"Wähle den Stock aus"','"um in der Zeichen-"','"Eingabe klicken zu können."'],minecraft:custom_name='{"text":"Zeichen-Eingabe","color":"dark_purple","bold":true}',minecraft:custom_data={EigZeiEin.2Alle:true,EigZeiEin.2Stock:true},minecraft:enchantment_glint_override=true]

# Der Chunk in dem sich die Technik befindet, wird dauerhaft geladen.
forceload add ~ ~
