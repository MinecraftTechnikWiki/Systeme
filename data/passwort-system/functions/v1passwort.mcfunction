# Der JSON-Text von der Buchseite wird in den Datenspeicher kopiert, da dort der Vergleich stattfinden kann.
data modify storage passwort-system:v1daten "EigPasswS.1Passwort" set from entity @s SelectedItem.components.minecraft:writable_book_content.pages[0].raw

# Wenn das Passwort noch nicht gesetzt wurde, wird in dem Markierer mit der gleichen Nummer wie der Spieler das Passwort vom Datenspeicher im Datenbereich des Markierers gespeichert.
execute if entity @s[tag=!EtiPasswS.1Passwort] as @e[type=minecraft:marker,tag=EtiPasswS.1Passwort] if score @s PZPasswS.1Nr = @p PZPasswS.1Nr run data modify entity @s data."EigPasswS.1Passwort" set from storage passwort-system:v1daten "EigPasswS.1Passwort"

# Falls der Spieler sein Passwort bereits festgelegt hat, wird nun geprüft ob sein eingegebenes Passwort mit diesem übereinstimmt. Wenn es übereinstimmt, wird der Wert der Erfolgs-Variable auf null gesetzt, ansonsten auf eins.
execute if entity @s[tag=EtiPasswS.1Passwort] as @e[type=minecraft:marker,tag=EtiPasswS.1Passwort] if score @s PZPasswS.1Nr = @p PZPasswS.1Nr store success score VarPasswS.1PasswortUngleich PZPasswS.1Nr run data modify storage passwort-system:v1daten "EigPasswS.1Passwort" set from entity @s data."EigPasswS.1Passwort"

# Falls das Passwort nicht gestimmt hat, wird eine Fehlermeldung ausgegeben.
execute if score VarPasswS.1PasswortUngleich PZPasswS.1Nr matches 1 run tellraw @s[tag=EtiPasswS.1Passwort,tag=!EtiPasswS.1Angemeldet] ["Passwort-System.1:\n",{"text":"Dein eingetipptes Passwort stimmt nicht mit dem festgelegten Passwort überein!","color":"red","bold":true}]

# Wenn das Passwort richtig war, bekommt der Spieler eine Erfolgsmeldung und ein Etikett.
execute if score VarPasswS.1PasswortUngleich PZPasswS.1Nr matches 0 run tellraw @s[tag=EtiPasswS.1Passwort,tag=!EtiPasswS.1Angemeldet] ["Passwort-System.1:\n",{"text":"Du hast dich erfolgreich angemeldet. Du kannst dich nun frei bewegen.","color":"green","bold":true}]
execute if score VarPasswS.1PasswortUngleich PZPasswS.1Nr matches 0 run tag @s[tag=EtiPasswS.1Passwort,tag=!EtiPasswS.1Angemeldet] add EtiPasswS.1Angemeldet

# Wenn das Passwort noch nicht gesetzt wurde, wird nun eine Erfolgsmeldung ausgegeben, dass es gesetzt wurde und der Spieler bekommt das Etikett.
tellraw @s[tag=!EtiPasswS.1Passwort] ["Passwort-System.1:\n",{"text":"Dein Passwort wurde festgelegt, bestätige es um dich anzumelden. Es lautet: ","color":"yellow","bold":true},{"entity":"@s","nbt":"SelectedItem.components.minecraft:writable_book_content.pages[0].raw","bold":true}]
tag @s[tag=!EtiPasswS.1Passwort] add EtiPasswS.1Passwort
