# Die Länge des Passwortes wird ausgelesen und in eine Variable gespeichert.
execute store result score VarPasswS.1Laenge PZPasswS.1Nr run data get entity @s SelectedItem.tag.pages[0]

# Ist die Länge zu kurz, wird eine Fehlermeldung ausgegeben.
execute if score VarPasswS.1Laenge PZPasswS.1Nr matches 1..7 run tellraw @s ["Passwort-System.1:\n",{"text":"Bitte tippe ein Passwort mit mindestens 8 Zeichen ein. Das eingetippte Passwort bestand nur aus ","color":"red","bold":true},{"score":{"name":"VarPasswS.1Laenge","objective":"PZPasswS.1Nr"},"color":"dark_purple","bold":true},{"text":" Zeichen und lautete: ","color":"red","bold":true},{"entity":"@s","nbt":"SelectedItem.tag.pages[0]","bold":true}]

# Ist das Passwort lang genug, wird die Passwort-Funktion geladen.
execute if score VarPasswS.1Laenge PZPasswS.1Nr matches 8.. at @s run function passwort-system:v1passwort

# Das Buch mit dem eingetippten Passwort wird entfernt.
clear @s minecraft:writable_book{EigPasswS.1Buch:true}

# Damit der Spieler wieder ein Buch erhält, muss das Buch vollständig ersetzt werden.
item replace entity @s[tag=!EtiPasswS.1Angemeldet] weapon.mainhand with minecraft:writable_book{EigPasswS.1Alle:true,EigPasswS.1Buch:true,Enchantments:[{id:-1}],display:{Name:'{"text":"Passwort-Buch","color":"dark_purple","bold":true}',Lore:['"Wähle das Buch aus"','"um im Chat die"','"Passwort-Eingabe"','"zu tätigen."'] } }
