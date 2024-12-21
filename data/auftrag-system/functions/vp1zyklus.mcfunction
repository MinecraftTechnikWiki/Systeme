# Partikel beim Teleporter
execute at @e[type=minecraft:text_display,tag=EtiAufS.p1Teleporter,sort=nearest,limit=1] run particle minecraft:portal ~ ~-3 ~ 0 1 0 0.7 35 force @a[distance=..15]

# Wenn ein Spieler auf den Teleporter geht, wird die Beitreten-Funktion aktiviert.
execute at @e[type=minecraft:text_display,tag=EtiAufS.p1Teleporter,tag=EtiAufS.p1Voll,sort=nearest,limit=1] positioned ~ ~-3 ~ run title @a[distance=..2] actionbar ["",{"text":"Spiel belegt!","color":"red","bold":true}]
execute at @e[type=minecraft:text_display,tag=EtiAufS.p1Teleporter,tag=!EtiAufS.p1Voll,sort=nearest,limit=1] positioned ~ ~-3 ~ as @p[distance=..2,gamemode=!spectator] run function auftrag-system:vp1beitreten

# Je nach dem ob ein Dorfbewohner einen Auftrag vergibt, wird die schwebende Schrift über ihn dazu aktualisiert.
execute at @e[type=minecraft:villager,tag=EtiAufS.p1Alle,name="wahr"] run data merge entity @e[distance=..5,type=minecraft:armor_stand,tag=EtiAufS.p1Auftrag,name=!"Auftrag!",sort=nearest,limit=1] {CustomName:'{"text":"Auftrag!","underlined":true,"color":"green","bold":true}'}
execute at @e[type=minecraft:villager,tag=EtiAufS.p1Alle,name="falsch"] run data merge entity @e[distance=..5,type=minecraft:armor_stand,tag=EtiAufS.p1Auftrag,name=!"Nichts!",sort=nearest,limit=1] {CustomName:'{"text":"Nichts!","underlined":true,"color":"red","bold":true}'}
execute at @e[type=minecraft:villager,tag=EtiAufS.p1Alle,name="undefiniert"] run data merge entity @e[distance=..5,type=minecraft:armor_stand,tag=EtiAufS.p1Auftrag,name=!"Wartet!",sort=nearest,limit=1] {CustomName:'{"text":"Wartet!","underlined":true,"color":"yellow","bold":true}'}

# Dorfbewohner, die Aufträge anbieten, werden mit grünen Partikeln umgeben.
execute at @e[type=minecraft:villager,tag=EtiAufS.p1Alle,name="wahr"] run particle minecraft:happy_villager ~ ~1 ~ 0.2 0.2 0.2 0.1 1 force @p[distance=..10]

# Jedesmal wenn man einen Dorfbewohner anklickt, gibt er Sprechlaute von sich.
execute as @a[scores={PZAufS.p1Reden=1..}] at @e[type=minecraft:villager,tag=EtiAufS.p1Alle] run playsound minecraft:entity.villager.ambient master @s[distance=..3] ~ ~ ~ 1 0.5 1

# Jeder Dorfbewohner der einen Auftrag hat, oder wartet und um ihn ein Spieler ist, wird die Auftrag-Funktion aufrufen.
execute as @e[type=minecraft:villager,tag=EtiAufS.p1Alle,name=!"falsch"] at @s if entity @p[distance=..3] run function auftrag-system:vp1auftrag

# Wenn der Spieler mit einem Dorfbewohner gehandelt hat, erklingt ein fröhliches Dorfbewohner-Geräusch.
execute as @a[scores={PZAufS.p1Handel=1..}] at @e[type=minecraft:villager,tag=EtiAufS.p1Alle] run playsound minecraft:entity.villager.yes master @s[distance=..3] ~ ~ ~ 1 0.5 1
scoreboard players set @a[scores={PZAufS.p1Handel=1..}] PZAufS.p1Handel 0

# Wenn Spieler mit Dorfbewohnern reden, wird deren Wert wieder auf null gesetzt.
scoreboard players set @a[scores={PZAufS.p1Reden=1..}] PZAufS.p1Reden 0
