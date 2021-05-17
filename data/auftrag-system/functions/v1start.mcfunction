# Punkte-Ziele werden erstellt.
scoreboard objectives add PZAufS.1Reden minecraft.custom:minecraft.talked_to_villager ["Auftrag-System.1: ",{"text":"Mit Dorfbewohner sprechen","bold":true}]
scoreboard objectives add PZAufS.1Handel minecraft.custom:minecraft.traded_with_villager ["Auftrag-System.1: ",{"text":"Mit Dorfbewohner gehandelt","bold":true}]
scoreboard objectives add PZAufS.1Nachr dummy ["Auftrag-System.1: ",{"text":"Nachricht mit Dorfbewohnern","bold":true}]
scoreboard objectives add PZAufS.1Auftrag dummy ["Auftrag-System.1: ",{"text":"Auftragsnummer","bold":true}]

# Die Auftragsnummer und der Fortschritt werden für den Spieler gesetzt.
scoreboard players set @p[distance=..25] PZAufS.1Auftrag 1
advancement grant @p[distance=..25] only auftrag-system:v1auftrag

# Der Spieler wird in den Abenteuermodus gesetzt.
gamemode adventure @p[distance=..25,gamemode=!adventure]

# Die Dorfbewohner Jonas und Bill werden erschaffen.
summon minecraft:villager ~-5 ~-0.5 ~ {Silent:true,Invulnerable:true,CanPickUpLoot:false,PersistenceRequired:true,CustomName:'{"text":"wahr","color":"green","bold":true}"',Offers:{Recipes:[]},Tags:["EtiAufS.1Alle","EtiAufS.1Jonas"],Attributes:[{Name:"minecraft:generic.knockback_resistance",Base:"1f"},{Name:"minecraft:generic.movement_speed",Base:"0f"}],Passengers:[{id:"minecraft:armor_stand",Small:true,Invisible:true,CustomNameVisible:true,CustomName:'{"text":"Jonas","bold":true}',Tags:["EtiAufS.1Alle","EtiAufS.1Name"],Passengers:[{id:"minecraft:armor_stand",Small:true,Invisible:true,CustomNameVisible:true,CustomName:'{"text":"Auftrag!","underlined":true,"color":"green","bold":true}',Tags:["EtiAufS.1Alle","EtiAufS.1Auftrag"]}]}]}

summon minecraft:villager ~-10 ~-0.5 ~ {Silent:true,Invulnerable:true,CanPickUpLoot:false,PersistenceRequired:true,CustomName:'{"text":"falsch","color":"red","bold":true}"',Offers:{Recipes:[]},Tags:["EtiAufS.1Alle","EtiAufS.1Bill"],Attributes:[{Name:"minecraft:generic.knockback_resistance",Base:"1f"},{Name:"minecraft:generic.movement_speed",Base:"0f"}],Passengers:[{id:"minecraft:armor_stand",Small:true,Invisible:true,CustomNameVisible:true,CustomName:'{"text":"Bill","bold":true}',Tags:["EtiAufS.1Alle","EtiAufS.1Name"],Passengers:[{id:"minecraft:armor_stand",Small:true,Invisible:true,CustomNameVisible:true,CustomName:'{"text":"Nichts!","underlined":true,"color":"red","bold":true}',Tags:["EtiAufS.1Alle","EtiAufS.1Auftrag"]}]}]}

# Der Chunk wird aktiviert.
forceload add ~ ~
