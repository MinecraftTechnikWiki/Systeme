# Wurde ein Kamera-Rüstungsständer platziert, wird von diesem aus die Erstellen-Funktion geladen.
execute as @e[type=minecraft:armor_stand,tag=EtiKamS.1Erstellen] at @s run function kamera-system:v1erstellen

# Wurde der Tisch-Rüstungsständer platziert, wird von ihm aus die Bauwerks-Funktion geladen.
execute as @e[type=minecraft:armor_stand,tag=EtiKamS.1Bauwerk] at @s run function kamera-system:v1bauwerk

# Der Kamera-Rüstungsständer blickt immer zum nächst gelegenen Spieler und damit sich die Kamera auch horizontal nach unten oder oben bewegt, wird die aktuelle Rotation in die Kopf-Rotation übertragen.
execute as @e[type=minecraft:armor_stand,tag=EtiKamS.1Kamera] at @s run teleport @s ~ ~ ~ facing entity @p[distance=..15,gamemode=!spectator] feet
execute as @e[type=minecraft:armor_stand,tag=EtiKamS.1Kamera] run data modify entity @s Pose.Head[0] set from entity @s Rotation[1]

# Wenn Spieler den Stock ausgewählt haben, wird ein Etikett vergeben.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigKamS.1Monitor:true}] run tag @s add EtiKamS.1Ausgewaehlt

# Wenn Spieler gerade erst den Stock ausgewählt haben, wird ihnen der Auslöser-Wert auf einen Wert gesetzt der nicht null ist.
scoreboard players set @a[tag=EtiKamS.1Ausgewaehlt,tag=!EtiKamS.1Auswahl] PZKamS.1Ausl -99

# Wenn Spieler den Stock ausgewählt haben und ihr Auslöser-Wert nicht null ist dann müssen sie den Auslöser betätigt haben und die Auslöser-Funktion wird geladen.
execute as @a[tag=EtiKamS.1Ausgewaehlt] unless entity @s[scores={PZKamS.1Ausl=0}] run function kamera-system:v1ausloeser

# Spieler die die Sicht der Kamera besitzen, bekommen den Nachtischteffekt und schauen aus der Sicht der Kamera auf den Standort.
effect give @a[gamemode=spectator,tag=EtiKamS.1Ausgewaehlt] minecraft:night_vision 1 1 true
execute as @a[gamemode=spectator,tag=EtiKamS.1Ausgewaehlt] at @s run spectate @e[type=minecraft:armor_stand,tag=EtiKamS.1Kamera,sort=nearest,limit=1] @s

# Um zu erfassen ob Spieler gerade erst den Stock ausgewählt haben, wird ihnen ein zusätzliches Etikett gegeben oder entfernt.
tag @a[tag=EtiKamS.1Ausgewaehlt,tag=!EtiKamS.1Auswahl] add EtiKamS.1Auswahl
tag @a[tag=!EtiKamS.1Ausgewaehlt,tag=EtiKamS.1Auswahl] remove EtiKamS.1Auswahl

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiKamS.1Ausgewaehlt] remove EtiKamS.1Ausgewaehlt
