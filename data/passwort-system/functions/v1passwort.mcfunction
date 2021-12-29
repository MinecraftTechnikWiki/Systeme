# Da der Selektor im Schild kein @s unterstützt wird dem Spieler ein Etikett gegeben.
#tag @s add EtiPasswS.1Selbst

# Der Text des Buches wird in das Schild übertragen, welches den normalen Text in einen JSON-Text umwandelt.
#execute at @e[type=minecraft:armor_stand,tag=EtiPasswS.1Schild,sort=nearest,limit=1] run data merge block ~ ~ ~ {Text1:'{"entity":"@p[tag=EtiPasswS.1Selbst]","nbt":"SelectedItem.tag.pages[0]"}'}

# Der JSON-Text vom Schild wird in den NBT-Speicher kopiert, da dort der Vergleich stattfinden kann.
#execute at @e[type=minecraft:armor_stand,tag=EtiPasswS.1Schild,sort=nearest,limit=1] run data modify storage passwort-system:v1daten "EigPasswS.1Passwort" set from block ~ ~ ~ Text1

data modify storage passwort-system:v1daten "EigPasswS.1Passwort" set from entity @s SelectedItem.tag.pages[0]

execute if entity @s[tag=!EtiPasswS.1Passwort] as @e[type=minecraft:marker,tag=EtiPasswS.1Passwort] if score @s PZPasswS.1Nr = @p PZPasswS.1Nr run data modify entity @s data."EigPasswS.1Passwort" set from storage passwort-system:v1daten "EigPasswS.1Passwort"

execute if entity @s[tag=EtiPasswS.1Passwort] as @e[type=minecraft:marker,tag=EtiPasswS.1Passwort] if score @s PZPasswS.1Nr = @p PZPasswS.1Nr store success score VarPasswS.1PasswortUngleich PZPasswS.1Nr run data modify storage passwort-system:v1daten "EigPasswS.1Passwort" set from entity @s data."EigPasswS.1Passwort"

# Falls der Spieler sein Passwort bereits festgelegt hat, wird nun geprüft ob sein eingegebenes Passwort mit diesem übereinstimmt. Wenn es übereinstimmt, wird der Wert der Erfolgs-Variable auf null sein, ansonsten auf eins.
#execute if entity @s[tag=EtiPasswS.1Passwort] as @e[type=minecraft:marker,tag=EtiPasswS.1Passwort] if score @s PZPasswS.1Nr = @p[tag=EtiPasswS.1Selbst] PZPasswS.1Nr store success score VarPasswS.1PasswortUngleich PZPasswS.1Nr run data modify storage passwort-system:v1daten "EigPasswS.1Passwort" set from entity @s CustomName

# Wenn das Passwort noch nicht gesetzt wurde, wird in dem Rüstungsständer mit der gleichen Nummer wie der Spieler das Passwort vom NBT-Speicher im Namen gespeichert.
#execute if entity @s[tag=!EtiPasswS.1Passwort] as @e[type=minecraft:marker,tag=EtiPasswS.1Passwort] if score @s PZPasswS.1Nr = @p[tag=EtiPasswS.1Selbst] PZPasswS.1Nr run data modify entity @s CustomName set from storage passwort-system:v1daten "EigPasswS.1Passwort"

# Das Etikett wird nicht mehr gebraucht und entfernt.
#tag @s[tag=EtiPasswS.1Selbst] remove EtiPasswS.1Selbst

# Falls das Passwort nicht gestimmt hat, wird eine Fehlermeldung ausgegeben.
execute if score VarPasswS.1PasswortUngleich PZPasswS.1Nr matches 1 run tellraw @s[tag=EtiPasswS.1Passwort,tag=!EtiPasswS.1Angemeldet] ["Passwort-System.1:\n",{"text":"Dein eingetipptes Passwort stimmt nicht mit dem Passwort überein!","color":"red","bold":true}]

# Wenn das Passwort richtig war, bekommt der Spieler eine Erfolgsmeldung und ein Etikett.
execute if score VarPasswS.1PasswortUngleich PZPasswS.1Nr matches 0 run tellraw @s[tag=EtiPasswS.1Passwort,tag=!EtiPasswS.1Angemeldet] ["Passwort-System.1:\n",{"text":"Du hast dich erfolgreich angemeldet. Du kannst dich nun frei bewegen.","color":"green","bold":true}]
#execute if score VarPasswS.1PasswortUngleich PZPasswS.1Nr matches 0 run clear @s[tag=EtiPasswS.1Passwort,tag=!EtiPasswS.1Angemeldet] minecraft:writable_book{EigPasswS.1Buch:true}
execute if score VarPasswS.1PasswortUngleich PZPasswS.1Nr matches 0 run tag @s[tag=EtiPasswS.1Passwort,tag=!EtiPasswS.1Angemeldet] add EtiPasswS.1Angemeldet

# Wenn das Passwort noch nicht gesetzt wurde, wird nun eine Erfolgsmeldung ausgegeben, dass es gesetzt wurde und der Spieler bekommt das Etikett.
tellraw @s[tag=!EtiPasswS.1Passwort] ["Passwort-System.1:\n",{"text":"Dein Passwort wurde gesetzt, bestätige es um dich anzumelden. Es lautet: ","color":"yellow","bold":true},{"entity":"@s","nbt":"SelectedItem.tag.pages[0]","bold":true}]
tag @s[tag=!EtiPasswS.1Passwort] add EtiPasswS.1Passwort
