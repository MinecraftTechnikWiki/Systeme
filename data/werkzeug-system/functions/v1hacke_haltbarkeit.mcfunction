# Ein Drop wird direkt beim Spieler erzeugt, ohne das er aufgehoben werden kann. Der Drop erhält alle Daten der gehaltenen Hacke.
summon minecraft:item ~ ~ ~ {NoGravity:true,PickupDelay:32767s,Tags:["EtiWerkS.1Drop"],Item:{id:"minecraft:wooden_hoe",Count:1b} }
data modify entity @e[type=minecraft:item,tag=EtiWerkS.1Drop,sort=nearest,limit=1] Item set from entity @s SelectedItem

# Die aktuelle Haltbarkeit wird ausgelesen, in einen Punkte-Wert gespeichert und um eins erhöht. Anschließend wird der Wert wieder in der Hacke gesepichert.
execute as @e[type=minecraft:item,tag=EtiWerkS.1Drop,sort=nearest,limit=1] store result score @s PZWerkS.1Haltb run data get entity @s Item.tag.Damage
execute as @e[type=minecraft:item,tag=EtiWerkS.1Drop,sort=nearest,limit=1] store result entity @s Item.tag.Damage int 1 run scoreboard players add @s PZWerkS.1Haltb 1

# Damit eventuell geerntete Feldfrüchte nicht den Slot der Hacke belegen wird ihre Aufhebezeit verlängert.
execute as @e[distance=..2,type=minecraft:item,tag=!EtiWerkS.1Drop] run data merge entity @s {PickupDelay:2s}

# Damit die neue Hacke an die Inventar-Position kommen kann, werden 35 Boote gegeben (nicht stapelbar), die das Invetar füllen. Anschließend wird die Hacke im Inventarplatz gelöscht und die Drop-Hacke kann dann sofort aufgesammelt werden. Danach werden die Boote gelöscht.
give @s minecraft:oak_boat{EigWerkS.1InventarBelegen:true} 35
kill @e[distance=..2,type=minecraft:item,nbt={Item:{tag:{EigWerkS.1InventarBelegen:true} } }]
item replace entity @s weapon.mainhand with minecraft:air
data merge entity @e[type=minecraft:item,tag=EtiWerkS.1Drop,sort=nearest,limit=1] {PickupDelay:0s}
clear @s minecraft:oak_boat{EigWerkS.1InventarBelegen:true}
