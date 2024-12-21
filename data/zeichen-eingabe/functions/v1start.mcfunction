# Das Punkte-Ziel für den Auslöser wird erstellt.
scoreboard objectives add PZZeiEin.1Ausl trigger ["Zeichen-Eingabe.1: ",{"text":"Tastenklick","bold":true}]

# Spieler im Umkreis von 15 Blöcken erhalten einen magischen Stock, mit dem sie sich eine Tastatur anzeigen lassen können.
give @a[distance=..15] minecraft:stick[minecraft:lore=['"Wähle den Stock aus"','"um die Zeichen-"','"Eingabe im Chat"','"anzeigen zu lassen."'],minecraft:custom_name='{"text":"Zeichen-Eingabe","color":"dark_purple","bold":true}',minecraft:custom_data={EigZeiEin.1Alle:true,EigZeiEin.1Stock:true},minecraft:enchantment_glint_override=true]

# Der Markierer, der die eingetippten Zeichen speichert, wird erzeugt.
summon minecraft:marker ~ ~1 ~ {Tags:["EtiZeiEin.1Alle","EtiZeiEin.1Zeichenkette"],data:{EigZeiEin.1Zeichenkette:[] } }

# Der Chunk in dem sich die Technik befindet, wird dauerhaft geladen.
forceload add ~ ~
