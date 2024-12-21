# Für das bessere Erkennen im stationären Schild, wird dem Spieler und dem Zonen-Rüstungsständer ein Etikett gegeben.
tag @p add EtiZonS.1Spieler
tag @s add EtiZonS.1Name

# Wenn der Spieler nicht ausreichend Erfahrungspunkte besitzt werden ihm Etiketten und Werte zugewiesen die dafür sorgen, dass die Auslöser-Funktion den Rüstungsständer wieder droppt, den der Spieler gerade platziert hat.
execute unless entity @p[tag=EtiZonS.1Spieler,level=5..,scores={PZZonS.1Groes=5..}] run tag @p[tag=EtiZonS.1Spieler] add EtiZonS.1Loeschen
execute unless entity @p[tag=EtiZonS.1Spieler,level=5..,scores={PZZonS.1Groes=5..}] run tag @p[tag=EtiZonS.1Spieler] add EtiZonS.1Ausgewaehlt
execute unless entity @p[tag=EtiZonS.1Spieler,level=5..,scores={PZZonS.1Groes=5..}] run scoreboard players set @p[tag=EtiZonS.1Spieler] PZZonS.1Ausl -2

# Ebenfalls erhält der Spieler eine Titel-Nachricht, wenn die Erfahrungspunkte nicht ausreichen.
execute unless entity @p[tag=EtiZonS.1Spieler,level=5..,scores={PZZonS.1Groes=5..}] run title @p[tag=EtiZonS.1Spieler] title ["",{"text":"Zu wenig XP","color":"red","bold":true}]

# Wenn der Spieler ausreichend Erfahrungspunkte besitzt, werden ihm fünf Stufen abgezogen.
experience add @p[tag=EtiZonS.1Spieler,level=5..,scores={PZZonS.1Groes=5..}] -5 levels

# Wenn eine Zone in Form eines Rüstungsständers gerade platziert wurde, wird diesem der nächste Wert der Variablen zugewisen.
execute store result score @s PZZonS.1Rang run scoreboard players add VarZonS.1Rangfolge PZZonS.1Rang 1

# Der Zonen-Rüstungsständer erhält den Wert der Größe vom nächstgelegenen Spieler in beiden seiner Punktestände.
execute store result score @s PZZonS.1Groes run scoreboard players operation @s PZZonS.1Ausl = @p[tag=EtiZonS.1Spieler] PZZonS.1Groes

# Für Kugel-Zonen wird der Wert für die Größe quadriert.
scoreboard players operation @s PZZonS.1Groes *= @s PZZonS.1Groes

# Um zu erfassen wem die Zone gehört, wird die Spieler-Nummer in die Zonen-Nummer des Zonen-Rüstungsständers kopiert.
scoreboard players operation @s PZZonS.1ZonenNr = @p[tag=EtiZonS.1Spieler] PZZonS.1Nr

# Damit jede weitere vom selben Spieler platzierte Zone eine fortlaufende Nummer erhält, wird von allen Zonen-Rüstungsständer aus geprüft, ob sie dem Spieler angehören. Jede eigene Zone die bereits exisitert, erhöht den Wert der neusten Zone um eins, sodass diese einen Wert besitzt der um eins höher ist als der aktuelle.
execute as @e[type=minecraft:armor_stand,tag=EtiZonS.1Zone] if score @s PZZonS.1ZonenNr = @p[tag=EtiZonS.1Spieler] PZZonS.1Nr run scoreboard players add @e[type=minecraft:armor_stand,tag=EtiZonS.1Name,sort=nearest,limit=1] PZZonS.1Nr 1

# Von der Position der Partikelwolke bei der ein Schild steht, werden die Daten des Spieler-Namens und des Zonen-Rüstungsständers und der Zonen-Nummer zusammengefügt und als Text gespeichert.
execute at @e[tag=EtiZonS.1Schild,sort=nearest,limit=1] run data merge block ~ ~ ~ {front_text:{messages:['[{"selector":"@p[tag=EtiZonS.1Spieler]","color":"red","bold":true},{"text":"\'s","color":"red","bold":true},{"entity":"@e[tag=EtiZonS.1Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"#","color":"dark_purple","bold":true},{"score":{"name":"@e[tag=EtiZonS.1Name,sort=nearest,limit=1]","objective":"PZZonS.1Nr"},"color":"dark_purple","bold":true}]','""','""','""']} }

# Der zusammengesetzte Namen im Schild, wird in den Namen des Rüstungsständers gespeichert.
execute at @e[tag=EtiZonS.1Schild,sort=nearest,limit=1] run data modify entity @s CustomName set from block ~ ~ ~ front_text.messages[0]

# Die Etiketten werden wieder entfernt.
tag @p[tag=EtiZonS.1Spieler] remove EtiZonS.1Spieler
tag @s remove EtiZonS.1Name
