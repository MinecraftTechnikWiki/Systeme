# Das Punkte-Ziel für den Auslöser wird erstellt.
scoreboard objectives add PZZeiEin.1Ausl trigger ["Zeichen-Eingabe.1: ",{"text":"Tastenklick","bold":true}]

give @a[distance=..15] minecraft:stick{EigZeiEin.1Alle:true,EigZeiEin.1Stock:true,Enchantments:[{id:-1}],display:{Name:'{"text":"Zeichen-Eingabe","color":"dark_purple","bold":true}',Lore:['"Wähle den Stock aus"','"um die Zeichen-"','"Eingabe im Chat"','"anzeigen zu lassen."'] } }

summon minecraft:marker ~ ~1 ~ {Tags:["EtiZeiEin.1Alle","EtiZeiEin.1Zeichenkette"],data:{EigZeiEin.1Zeichenkette:[] } }

forceload add ~ ~