# Zwei Punkte-Ziele für das Bewegen des Bohrers, werden erstellt.
scoreboard objectives add PZStBrSy.1Wert dummy ["Steinbruch-System.1: ",{"text":"Schritte des Bohrers","bold":true}]
scoreboard objectives add PZStBrSy.1Versetzen dummy ["Steinbruch-System.1: ",{"text":"Versetzen des Bohrers","bold":true}]

# Der Bohrer, der Sammler und das Gerüst werden in Form von Rüstungsständern den Spielern gegeben.
give @a[distance=..15] minecraft:armor_stand{EigStBrSy.1Alle:true,display:{Name:'{"text":"Bohrer","bold":true}',Lore:['"Platziere den Rüstungsständer"','"neben einem Gerüst"','"damit der Bohrer"','"aufgebaut wird."']},EntityTag:{Marker:true,ShowArms:true,NoBasePlate:true,NoGravity:true,DisabledSlots:2039552,ArmorItems:[{},{},{},{id:"minecraft:iron_trapdoor",Count:1b}],Pose:{LeftLeg:[0.0f,0.0f,12.0f],RightLeg:[0.0f,0.0f,-12.0f],LeftArm:[180.0f],RightArm:[180.0f]},Tags:["EtiStBrSy.1Alle","EtiStBrSy.1Bohrer","EtiStBrSy.1Erstellen"] } } 16

give @a[distance=..15] minecraft:armor_stand{EigStBrSy.1Alle:true,display:{Name:'{"text":"Sammler","bold":true}',Lore:['"Platziere den Rüstungsständer"','"damit die Gegenstände"','"vom Bohrer an der Stelle des"','"Sammlers aufgesammelt werden."']},EntityTag:{Small:true,Marker:true,Invisible:true,NoGravity:true,ArmorItems:[{},{},{},{id:"minecraft:chest",Count:1b}],Tags:["EtiStBrSy.1Alle","EtiStBrSy.1Sammler"] } } 16

give @a[distance=..15] minecraft:armor_stand{EigStBrSy.1Alle:true,display:{Name:'{"text":"Gerüst","bold":true}',Lore:['"Platziere den Rüstungsständer"','"um das Gerüst für"','"den Bohrer zu erstellen."','"Ein erneutes Platzieren neben"','"einem vorhandenen Gerüst"','"entfernt dieses samt Bohrer wieder."']},EntityTag:{Marker:true,Invisible:true,Tags:["EtiStBrSy.1Alle","EtiStBrSy.1Geruest","EtiStBrSy.1Erstellen"] } } 16

# Spieler erhalten eine kurze Anleitung wie sie das System nutzen können.
tellraw @a[distance=..15] ["Steinbruch-System.1:\n",{"text":"Begibt dich auf den Granit-Hügel und drücke E um ins Inventar-Menü zu gelangen. Bewege die Maus auf die Gegenstände um zu erfahren wie man sie benutzt.","bold":true}]

# Es wird eine Felswand aus Granit erstellt, die durchbohrt werden kann.
fill ~ ~ ~-20 ~20 ~20 ~-40 minecraft:granite replace minecraft:air
