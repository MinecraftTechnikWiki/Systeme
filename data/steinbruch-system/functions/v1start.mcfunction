# Zwei Punkte-Ziele für das Bewegen des Bohrers, werden erstellt.
scoreboard objectives add PZStBrSy.1Wert dummy ["Steinbruch-System.1: ",{"text":"Schritte des Bohrers","bold":true}]
scoreboard objectives add PZStBrSy.1Versetzen dummy ["Steinbruch-System.1: ",{"text":"Versetzen des Bohrers","bold":true}]

# Der Bohrer, der Sammler und das Gerüst werden in Form von Rüstungsständern den Spielern gegeben.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={ArmorItems:[{},{},{},{count:1,id:"minecraft:iron_trapdoor"}],DisabledSlots:2039552,Marker:true,NoBasePlate:true,NoGravity:true,Pose:{LeftArm:[0.0f,0.0f,180.0f],LeftLeg:[0.0f,0.0f,12.0f],RightArm:[0.0f,0.0f,180.0f],RightLeg:[0.0f,0.0f,-12.0f]},ShowArms:true,Tags:["EtiStBrSy.1Alle","EtiStBrSy.1Bohrer","EtiStBrSy.1Erstellen"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"neben einem Gerüst"','"damit der Bohrer"','"aufgebaut wird."'],minecraft:custom_name='{"text":"Bohrer","bold":true}',minecraft:custom_data={EigStBrSy.1Alle:true}] 16

give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={ArmorItems:[{},{},{},{count:1,id:"minecraft:chest"}],Invisible:true,Marker:true,NoGravity:true,Small:true,Tags:["EtiStBrSy.1Alle","EtiStBrSy.1Sammler"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"damit die Gegenstände"','"vom Bohrer an der Stelle des"','"Sammlers aufgesammelt werden."'],minecraft:custom_name='{"text":"Sammler","bold":true}',minecraft:custom_data={EigStBrSy.1Alle:true}] 16

give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={Invisible:true,Marker:true,Tags:["EtiStBrSy.1Alle","EtiStBrSy.1Geruest","EtiStBrSy.1Erstellen"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um das Gerüst für"','"den Bohrer zu erstellen."','"Ein erneutes Platzieren neben"','"einem vorhandenen Gerüst"','"entfernt dieses samt Bohrer wieder."'],minecraft:custom_name='{"text":"Gerüst","bold":true}',minecraft:custom_data={EigStBrSy.1Alle:true}] 16

# Spieler erhalten eine kurze Anleitung wie sie das System nutzen können.
tellraw @a[distance=..15] ["Steinbruch-System.1:\n",{"text":"Begibt dich auf den Granit-Hügel und drücke E um ins Inventar-Menü zu gelangen. Bewege die Maus auf die Gegenstände um zu erfahren wie man sie benutzt.","bold":true}]

# Es wird eine Felswand aus Granit erstellt, die durchbohrt werden kann.
fill ~ ~ ~-20 ~20 ~20 ~-40 minecraft:granite replace minecraft:air
