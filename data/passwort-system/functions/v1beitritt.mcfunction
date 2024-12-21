# Wenn der Spieler wieder beigetreten ist, werden ihm die Etiketten entfernt und der Wert auf null gesetzt.
tag @s[tag=EtiPasswS.1Auswahl] remove EtiPasswS.1Auswahl
tag @s[tag=EtiPasswS.1Passwort,tag=!EtiPasswS.1Angemeldet] remove EtiPasswS.1Passwort
tag @s[tag=EtiPasswS.1Angemeldet] remove EtiPasswS.1Angemeldet
scoreboard players set @s PZPasswS.1Bei 0

# Der Spieler bekommt, sofern er noch kein Buch besitzt, dass Passwort-Buch ausgehändigt. Ebenfalls bekommt er eine Benachrichtigung wie er es benutzen kann.
give @s[nbt=!{Inventory:[{components:{"minecraft:custom_data":{EigPasswS.1Buch:true} } } ] }] minecraft:writable_book[minecraft:lore=['"Wähle das Buch aus"','"und öffne es"','"um in diesem die"','"Passwort-Eingabe"','"zu tätigen."'],minecraft:custom_name='{"text":"Passwort-Buch","color":"dark_purple","bold":true}',minecraft:custom_data={EigPasswS.1Alle:true,EigPasswS.1Buch:true},minecraft:enchantment_glint_override=true]
tellraw @s ["Passwort-System.1:\n",{"text":"Wähle das Buch in der Schnellleiste aus und tätige einen Rechtsklick um das Passwort dort einzutippen.","color":"gray","bold":true}]

# Das Etikett für den Beitritt wird vergeben.
tag @s add EtiPasswS.1Beitritt

# Falls der Spieler noch keine Nummer besitzt, wird ein Markierer erzeugt.
execute if entity @s[tag=!EtiPasswS.1Nummer] run summon minecraft:marker ~ ~ ~ {Tags:["EtiPasswS.1Alle","EtiPasswS.1Passwort","EtiPasswS.1NummerFehlt"]}

# Der Spieler und sein dazugehöriger Markierer bekommen die gleiche Nummer zugewiesen.
execute store result score @s[tag=!EtiPasswS.1Nummer] PZPasswS.1Nr store result score @e[type=minecraft:marker,tag=EtiPasswS.1NummerFehlt,sort=nearest,limit=1] PZPasswS.1Nr run scoreboard players add VarPasswS.1Nummer PZPasswS.1Nr 1

# Dem Markierer wird das Etikett entfernt, da er die Nummer nun besitzt.
execute if entity @s[tag=!EtiPasswS.1Nummer] run tag @e[type=minecraft:marker,tag=EtiPasswS.1NummerFehlt,sort=nearest,limit=1] remove EtiPasswS.1NummerFehlt

# Dem Spieler wird das Etikett gegeben.
tag @s[tag=!EtiPasswS.1Nummer] add EtiPasswS.1Nummer
