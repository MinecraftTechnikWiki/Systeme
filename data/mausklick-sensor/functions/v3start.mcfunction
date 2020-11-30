# Das Punkte-Ziel wird erstellt.
scoreboard objectives add PZMausKS.3Klick dummy ["Mausklick-Sensor.3: ",{"text":"Mausklick auf den Rüstungsständer","bold":true}]

# Spielern im Umkreis von 15 Blöcken werden drei verschiedene Farbstoffe mit bestimmten Eigenschaften gegeben.
give @a[distance=..15] minecraft:lime_dye{EigMausKS.3Alle:true,display:{Lore:['"Mausklick-Gegenstand"']} }
give @a[distance=..15] minecraft:orange_dye{EigMausKS.3Alle:true,display:{Lore:['"Mausklick-Gegenstand"']} }
give @a[distance=..15] minecraft:red_dye{EigMausKS.3Alle:true,display:{Lore:['"Mausklick-Gegenstand"']} }
