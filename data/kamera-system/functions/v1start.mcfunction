# Es werden zwei Punkte-Ziele erstellt, das erste für das Auslösen und das zweite speichert die Nummern der Kameras.
scoreboard objectives add PZKamS.1Ausl trigger ["Kamera-System.1: ",{"text":"Auslöser","bold":true}]
scoreboard objectives add PZKamS.1Nr dummy ["Kamera-System.1: ",{"text":"Nummer der Kamera","bold":true}]

# Ein Hebel, der an die Wand platziert werden kann um die Kamera zu halten.
give @a[distance=..15] minecraft:lever{EigKamS.1Alle:true,display:{Name:'{"text":"Kamera-Ständer","color":"aqua","bold":true}',Lore:['"Platziere den Hebel an die Wand"','"um anschließend die Kamera"','"daran zu befestigen."'] } } 16

# Die Kamera die man per Rüstungsständer an einem Halter platzieren kann.
give @a[distance=..15] minecraft:armor_stand{EigKamS.1Alle:true,Enchantments:[{id:-1}],display:{Name:'{"text":"Kamera","color":"aqua","bold":true}',Lore:['"Platziere den Rüstungsständer"','"unter einem Kamera-Ständer"','"um die Kamera zu erzeugen."']},EntityTag:{Invisible:true,NoGravity:true,Tags:["EtiKamS.1Alle","EtiKamS.1Erstellen"] } } 16

# Der Kamera-Tisch, den man ebenfalls per Rüstungsständer platzieren kann.
give @a[distance=..15] minecraft:armor_stand{EigKamS.1Alle:true,display:{Name:'{"text":"Kamera-Tisch","color":"aqua","bold":true}',Lore:['"Platziere den Rüstungsständer"','"unter einem Kamera-Ständer"','"um die Kamera zu erzeugen."']},EntityTag:{Invisible:true,NoGravity:true,Tags:["EtiKamS.1Alle","EtiKamS.1Bauwerk"] } } 16
