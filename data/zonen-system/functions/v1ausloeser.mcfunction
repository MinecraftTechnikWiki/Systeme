# Wenn der Spieler auf eine der beiden Optionen im Chat geklickt hat, wird sein Wert um eins erhöht oder erniedrigt. So kann er die Größe der Zone festlegen. Die Zonen können minimal fünf Blöcke groß sein und maximal 64 Blöcke. Hierbei werden auch Erfahrungspunkte abgezogen.
scoreboard players add @s[level=1..,scores={PZZonS.1Ausl=1,PZZonS.1Groes=..63}] PZZonS.1Groes 1
experience add @s[level=1..,scores={PZZonS.1Ausl=1,PZZonS.1Groes=..63}] -1 levels

scoreboard players remove @s[scores={PZZonS.1Ausl=-1,PZZonS.1Groes=6..}] PZZonS.1Groes 1
experience add @s[scores={PZZonS.1Ausl=-1,PZZonS.1Groes=6..}] 10 points

# Wenn der Spieler irgendeine Schaltfläche angeklickt hat, die nichts mit dem Löschen der Zone zu tun hat, wird sein Etikett wieder entfernt.
execute unless entity @s[scores={PZZonS.1Ausl=-2}] run tag @s[tag=EtiZonS.1Loeschen] remove EtiZonS.1Loeschen

# Wenn der Spieler ein zweites mal auf die Löschen-Schaltfläche geklickt hat, bekommt die zu löschende Zone ein Etikett zur Markierung.
execute at @s[tag=EtiZonS.1Loeschen,scores={PZZonS.1Ausl=-2}] as @e[distance=..5,type=minecraft:armor_stand,tag=EtiZonS.1Zone,sort=nearest,limit=1] if score @p PZZonS.1Nr = @s PZZonS.1ZonenNr run tag @s add EtiZonS.1Loeschen

# An der Position der zu löschende Zone wird ein Drop erzeugt, der die Daten des Rüstungsständers inne hat.
execute if entity @s[tag=EtiZonS.1Loeschen,scores={PZZonS.1Ausl=-2}] at @e[distance=..5,type=minecraft:armor_stand,tag=EtiZonS.1Loeschen,sort=nearest,limit=1] run summon minecraft:item ~ ~ ~ {PickupDelay:32767s,Motion:[0.0d,0.3d,0.0d],Tags:["EtiZonS.1Alle","EtiZonS.1Drop"],Item:{id:"minecraft:armor_stand",count:1,components:{"minecraft:custom_data":{EigZonS.1Alle:true},"minecraft:custom_name":'{"text":"Kugel-Zone","color":"gold","bold":true}',"minecraft:lore":['"Platziere den Rüstungsständer"','"um die Zone zu erzeugen"'],"minecraft:entity_data":{id:"minecraft:armor_stand",Small:true,Marker:true,Invisible:true,NoGravity:true,CustomNameVisible:true,CustomName:'{"text":"-Zone","color":"gold","bold":true}',Tags:["EtiZonS.1Alle","EtiZonS.1Zone","EtiZonS.1Kugel"] } } } }

# Falls die zu löschende Zone eine Kubus-Zone war, wird der Drop daran angepasst.
execute if entity @s[tag=EtiZonS.1Loeschen,scores={PZZonS.1Ausl=-2}] as @e[distance=..5,type=minecraft:armor_stand,tag=EtiZonS.1Loeschen,tag=EtiZonS.1Kubus,sort=nearest,limit=1] run data modify entity @e[distance=..5,type=minecraft:item,tag=EtiZonS.1Drop,sort=nearest,limit=1] Item.components set value {"minecraft:custom_data":{EigZonS.1Alle:true},"minecraft:custom_name":'{"text":"Kubus-Zone","color":"gold","bold":true}',"minecraft:lore":['"Platziere den Rüstungsständer"','"um die Zone zu erzeugen"'],"minecraft:entity_data":{id:"minecraft:armor_stand",Small:true,Marker:true,Invisible:true,NoGravity:true,CustomNameVisible:true,CustomName:'{"text":"-Zone","color":"gold","bold":true}',Tags:["EtiZonS.1Alle","EtiZonS.1Zone","EtiZonS.1Kubus"] } }

# Damit der Drop sofort aufgehoben werden kann, wird seine Aufhebe-Zeit auf null gesetzt.
execute if entity @s[tag=EtiZonS.1Loeschen,scores={PZZonS.1Ausl=-2}] as @e[distance=..5,type=minecraft:armor_stand,tag=EtiZonS.1Loeschen,sort=nearest,limit=1] run data merge entity @e[distance=..5,type=minecraft:item,tag=EtiZonS.1Drop,sort=nearest,limit=1] {PickupDelay:0s}

# Wenn der Spieler auf die Löschen-Schaltfläche zweimal zur Bestätigung geklickt hat, wird der Zonen-Rüstungsständer sofern er dem eigenen Spieler angehört gelöscht.
execute if entity @s[tag=EtiZonS.1Loeschen,scores={PZZonS.1Ausl=-2}] run kill @e[distance=..5,type=minecraft:armor_stand,tag=EtiZonS.1Loeschen,sort=nearest,limit=1]

# Es erscheint eine Titel-Nachricht, wenn man die Zone erfolgreich gelöscht hat.
title @s[tag=EtiZonS.1Loeschen,level=5..,scores={PZZonS.1Ausl=-2}] title ["",{"text":"Zone gelöscht","color":"red","bold":true}]

# Wenn der Spieler zweimal auf die Löschen-Schaltfläche geklickt hat, wird ihm das Etikett wieder entfernt und sein Auslöse-Wert wird auf eins gesetzt, sodass er den nachfolgenden Befehl nicht mehr aktiviert.
execute store success score @s[tag=EtiZonS.1Loeschen,scores={PZZonS.1Ausl=-2}] PZZonS.1Ausl run tag @s remove EtiZonS.1Loeschen

# Wenn der Spieler das erste mal auf die Löschen-Schaltfläche klickt (Kein Etikett vorhanden), wird geprüft ob sich ein Zonen-Rüstungsständer mit seiner Nummer in der Nähe aufhält. Wenn das der Fall ist, wird dem Spieler ein Etikett gegeben.
execute if score @s[tag=!EtiZonS.1Loeschen,scores={PZZonS.1Ausl=-2}] PZZonS.1Nr = @e[distance=..5,type=minecraft:armor_stand,tag=EtiZonS.1Zone,sort=nearest,limit=1] PZZonS.1ZonenNr run tag @s add EtiZonS.1Loeschen

# Der Spieler hat die Auswahl, die Sperrzone zu aktivieren oder zu deaktivieren, je nach dem wird dem Zonen-Rüstungsständer dann das Etikett dafür gegeben oder entfernt. Hierbei wird auch eine Titel-Nachricht kurz angezeigt.
execute if entity @s[scores={PZZonS.1Ausl=3}] run tag @e[distance=..5,type=minecraft:armor_stand,tag=EtiZonS.1Zone,sort=nearest,limit=1] add EtiZonS.1Sperrzone
execute if entity @s[scores={PZZonS.1Ausl=3}] if entity @e[distance=..5,type=minecraft:armor_stand,tag=EtiZonS.1Zone,tag=EtiZonS.1Sperrzone,sort=nearest,limit=1] run title @s title ["",{"text":"Zone gesperrt","color":"red","bold":true}]

execute if entity @s[scores={PZZonS.1Ausl=-3}] run tag @e[distance=..5,type=minecraft:armor_stand,tag=EtiZonS.1Zone,sort=nearest,limit=1] remove EtiZonS.1Sperrzone
execute if entity @s[scores={PZZonS.1Ausl=-3}] if entity @e[distance=..5,type=minecraft:armor_stand,tag=EtiZonS.1Zone,tag=!EtiZonS.1Sperrzone,sort=nearest,limit=1] run title @s title ["",{"text":"Zone entsperrt","color":"green","bold":true}]

# Der Spieler erhält im Chat zwei Schaltflächen zur Auswahl und kann auf diese klicken um die Größe der Zone einzustellen.
tellraw @s ["Zonen-System.1: ",{"text":"\ngroesse = ","bold":true},{"text":"groesse + 1","color":"gray","underlined":true,"bold":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für den Größe + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZonS.1Ausl set 1"} },{"text":"\ngroesse = ","bold":true},{"text":"groesse - 1","color":"gray","underlined":true,"bold":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für den Größe - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZonS.1Ausl set -1"} },{"text":"\ngroesse == ","bold":true},{"score":{"name":"@s","objective":"PZZonS.1Groes"},"color":"dark_purple","bold":true}]

# Nur wenn der Spieler den Zonen-Rüstungsständer im Inventar ausgewählt hat und dabei ganz nah am Zonen-Zentrum steht, erhält er eine zusätzliche Option, die Zone wieder zu löschen.
execute if entity @e[distance=..5,type=minecraft:armor_stand,tag=EtiZonS.1Zone,sort=nearest,limit=1] run tellraw @s ["",{"text":"zone == ","bold":true},{"entity":"@e[distance=..5,type=minecraft:armor_stand,tag=EtiZonS.1Zone,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"text":"\nzone","bold":true},{"text":".löschen(2)","color":"gray","underlined":true,"bold":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe zweimal um Zone zu löschen."} },"clickEvent":{"action":"run_command","value":"/trigger PZZonS.1Ausl set -2"} },{"text":"\nzone.sperren() == ","bold":true},{"text":"wahr","color":"gray","underlined":true,"bold":true,"hoverEvent":{"action":"show_text","contents":{"text":"Zone für Fremde sperren."} },"clickEvent":{"action":"run_command","value":"/trigger PZZonS.1Ausl set 3"} },{"text":"\nzone.sperren() == ","bold":true},{"text":"falsch","color":"gray","underlined":true,"bold":true,"hoverEvent":{"action":"show_text","contents":{"text":"Sperre aufheben."} },"clickEvent":{"action":"run_command","value":"/trigger PZZonS.1Ausl set -3"} } ]

# Der Spieler erhält die Berechtigung den Auslöser erneut zu betätigen und sein Wert wird wieder auf null gesetzt.
scoreboard players enable @s PZZonS.1Ausl
scoreboard players set @s PZZonS.1Ausl 0
