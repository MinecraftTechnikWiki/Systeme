# Wenn der Spieler nicht gerade in der Kamerasicht ist (kein Zuschauer), dann wird seine Nummer auf null gesetzt und anschließend wird sein Wert um eins erhöht.
scoreboard players set @s[gamemode=!spectator,scores={PZKamS.1Ausl=1}] PZKamS.1Nr 0
scoreboard players add @s[scores={PZKamS.1Ausl=1}] PZKamS.1Nr 1

# Wenn der Spieler zur nächsten Kamera möchte, es jedoch keine weitere Kamera gibt, wird ihm ein Etikett vergeben.
execute if score @s[gamemode=spectator,scores={PZKamS.1Ausl=1}] PZKamS.1Nr > VarKamS.1Nummer PZKamS.1Nr run tag @s add EtiKamS.1ZumMonitor

# Der Spieler wird zum nächst gelegenen Monitor teleportiert, sein Auslöser-Wert wird geändert und er bekommt die Nachtsicht wieder entfernt und wird in den Überlebensmodus gesetzt.
execute if entity @s[tag=EtiKamS.1ZumMonitor] at @e[type=minecraft:armor_stand,tag=EtiKamS.1Monitor,sort=nearest,limit=1] rotated ~ 0 run teleport @s ^ ^0.4 ^1 facing entity @e[type=minecraft:armor_stand,tag=EtiKamS.1Monitor,sort=nearest,limit=1]
scoreboard players set @s[tag=EtiKamS.1ZumMonitor] PZKamS.1Ausl -99
effect clear @s[tag=EtiKamS.1ZumMonitor] minecraft:night_vision
gamemode survival @s[tag=EtiKamS.1ZumMonitor]

# Das Etikett wird entfernt.
tag @s[tag=EtiKamS.1ZumMonitor] remove EtiKamS.1ZumMonitor

# Wenn der Spieler nicht bereits in der Kamera-Ansicht ist, wird geprüft ob ein Monitor in der Nähe ist und nur dann wird ein Etikett vergeben.
execute at @s[gamemode=!spectator,scores={PZKamS.1Ausl=1}] if entity @e[distance=..5,type=minecraft:armor_stand,tag=EtiKamS.1Monitor] run tag @s add EtiKamS.1BeimMonitor

# Falls der Spieler beim Monitor ist und es Kameras gibt, wird ihm ein weiteres Etikett vergeben.
execute if entity @s[tag=EtiKamS.1BeimMonitor] if entity @e[type=minecraft:armor_stand,tag=EtiKamS.1Kamera] run tag @s add EtiKamS.1KameraVorhanden
gamemode spectator @s[tag=EtiKamS.1KameraVorhanden]

# Der Spieler der bereits im Zuschauermodus ist und zur nächsten Kamera gelangen will, wird zu dieser teleportiert.
execute at @s[gamemode=spectator,scores={PZKamS.1Ausl=1}] as @e[type=minecraft:armor_stand,tag=EtiKamS.1Kamera] if score @s PZKamS.1Nr = @p PZKamS.1Nr run teleport @p @s

# Falls der Spieler zur Kamera-Ansicht kommen möchte, aber kein Monitor in der Nähe ist, wird ihm eine Fehlermeldung ausgegeben.
tellraw @s[gamemode=!spectator,tag=!EtiKamS.1BeimMonitor,scores={PZKamS.1Ausl=1}] ["Kamera-System.1:\n",{"text":"Es konnte nicht zur Sicht der Kamera gewechselt werden, da sich in der Nähe kein Monitor befindet.","color":"red","bold":true}]

# Falls zwar ein Monitor vorhanden ist, aber keine Kameras, wird dem Spieler auch hier eine Fehlermeldung ausgegeben.
tellraw @s[gamemode=!spectator,tag=EtiKamS.1BeimMonitor,tag=!EtiKamS.1KameraVorhanden,scores={PZKamS.1Ausl=1}] ["Kamera-System.1:\n",{"text":"Es existiert noch keine Kamera, um sich deren Sicht anzuschauen.","color":"red","bold":true}]

# Die Etiketten werden wieder entfernt.
tag @s[tag=EtiKamS.1BeimMonitor] remove EtiKamS.1BeimMonitor
tag @s[tag=EtiKamS.1KameraVorhanden] remove EtiKamS.1KameraVorhanden

# Der Spieler erhält im Chat eine anklickbare Nachricht auf die er klicken kann um den Auslöser zu betätigen.
tellraw @s ["Kamera-System.1:\n",{"text":"Drücke T und tippe 'nächste Kamera'","bold":true},"\n",{"text":"Nächste Kamera","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für nächste Kamera"} },"clickEvent":{"action":"run_command","value":"/trigger PZKamS.1Ausl set 1"} }]

# Damit der Spieler den Auslöser immer wieder betätigen kann, wird ihm die Berechtigung gegeben und sein Wert wird auf null gesetzt.
scoreboard players enable @s PZKamS.1Ausl
scoreboard players set @s PZKamS.1Ausl 0
