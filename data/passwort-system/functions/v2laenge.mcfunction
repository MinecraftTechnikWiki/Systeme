# Das Passwort wird geleert.
data merge storage passwort-system:v2daten {EigPasswS.2Passwort:[]}

# Die Passwort-Länge wird in eine separate Variable gespeichert, um diese ändern zu können.
scoreboard players operation VarPasswS.2Laenge PZPasswS.2Laenge = @p PZPasswS.2Laenge
execute summon minecraft:marker run function passwort-system:v2zeichen

# Das Passwort wird vom Datenspeicher in den Text des Schildes kopiert, sodass die Zeichenkette in einen JSON-Text umgewandelt wird.
execute at @e[type=minecraft:marker,tag=EtiPasswS.2Schild,sort=nearest,limit=1] run data modify block ~ ~ ~ Text1 set value '{"storage":"passwort-system:v2daten","nbt":"\\"EigPasswS.2Passwort\\"[]","separator":""}'

# Der Rahmen erhalt ein Namensschild und die Eigenschaften vom gehaltenen Namensschild des Spielers werden in die des Rahmens kopiert.
item replace entity @s container.0 with minecraft:name_tag{EigPasswS.2Alle:true}
data modify entity @s Item.tag set from entity @p SelectedItem.tag

# Der JSON-Text (Passwort) vom Schild wird in die Namens-Eigenschaft des Namensschild kopiert.
execute at @e[type=minecraft:marker,tag=EtiPasswS.2Schild,sort=nearest,limit=1] run data modify entity @s Item.tag.display.Name set from block ~ ~ ~ Text1

# Anschließend wird das Namensschild vom Spieler durch das Namensschild vom Rahmen ersetzt.
item replace entity @p weapon.mainhand from entity @s container.0

# Der Rahmen wird wieder entfernt.
kill @s