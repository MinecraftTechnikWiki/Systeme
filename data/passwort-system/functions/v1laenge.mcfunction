# Die Länge des Passwortes wird ausgelesen und in eine Variable gespeichert.
execute store result score VarPasswS.1Laenge PZPasswS.1Nr run data get entity @s SelectedItem.components.minecraft:writable_book_content.pages[0].raw

# Ist die Länge zu kurz, wird eine Fehlermeldung ausgegeben.
execute if score VarPasswS.1Laenge PZPasswS.1Nr matches 1..11 run tellraw @s ["Passwort-System.1:\n",{"text":"Bitte tippe das Passwort mit mindestens 12 Zeichen ein. Das eingetippte Passwort besteht nur aus ","color":"red","bold":true},{"score":{"name":"VarPasswS.1Laenge","objective":"PZPasswS.1Nr"},"color":"dark_purple","bold":true},{"text":" Zeichen und sieht aktuell so aus: ","color":"red","bold":true},{"entity":"@s","nbt":"SelectedItem.components.minecraft:writable_book_content.pages[0].raw","bold":true}]

# Vier Variablen für die vier Zeichentypen.
scoreboard players set VarPasswS.1Ziffer PZPasswS.1Nr 0
scoreboard players set VarPasswS.1Kleinbuchstabe PZPasswS.1Nr 0
scoreboard players set VarPasswS.1Grossbuchstabe PZPasswS.1Nr 0
scoreboard players set VarPasswS.1Sonderzeichen PZPasswS.1Nr 0

# Wenn die Länge stimmt wird das mögliche Passwort in den Datenspeicher gespeichert um es anschließend in der Zeichen-Funktion weiter zu prüfen.
execute if score VarPasswS.1Laenge PZPasswS.1Nr matches 12.. run tag @s add EtiPasswS.1LaengeStimmt
execute if score VarPasswS.1Laenge PZPasswS.1Nr matches 12.. run data modify storage passwort-system:v1daten "EigPasswS.1Passwort" set from entity @s SelectedItem.components.minecraft:writable_book_content.pages[0].raw
execute if score VarPasswS.1Laenge PZPasswS.1Nr matches 12.. if entity @s[tag=!EtiPasswS.1Passwort] run function passwort-system:v1zeichen

# Enthält das Passwort von allen vier Zeichen mindestens eins, so erhälkt der Spieler ein Etikett.
execute if score VarPasswS.1Ziffer PZPasswS.1Nr matches 1.. if score VarPasswS.1Kleinbuchstabe PZPasswS.1Nr matches 1.. if score VarPasswS.1Grossbuchstabe PZPasswS.1Nr matches 1.. if score VarPasswS.1Sonderzeichen PZPasswS.1Nr matches 1.. run tag @s[tag=EtiPasswS.1LaengeStimmt] add EtiPasswS.1AlleZeichenVorhanden

# Falls der Spieler bereits ein Passwort erfolgreich gesetzt hat, so muss keine erneute Prüfung stattfinden.
tag @s[tag=EtiPasswS.1Passwort] add EtiPasswS.1AlleZeichenVorhanden

# Falls von den vier Zeichen-Mengen mindestens eins nicht enthalten ist, so wird dem Spieler eine Fehlermeldung ausgegeben, bei der die fehlenden Zeichen aufgelistet werden.
tellraw @s[tag=EtiPasswS.1LaengeStimmt,tag=!EtiPasswS.1AlleZeichenVorhanden] ["Passwort-System.1:\n",{"text":"Bitte tippe ein Passwort ein, mit mindestens","color":"red","bold":true}]

execute if score VarPasswS.1Ziffer PZPasswS.1Nr matches 0 run tellraw @s[tag=EtiPasswS.1LaengeStimmt,tag=!EtiPasswS.1AlleZeichenVorhanden] ["",{"text":"einer Ziffer:","color":"red","bold":true},"\n",{"text":"[","color":"gray","bold":true},{"storage":"passwort-system:v1daten","nbt":"\"EigPasswS.1Ziffern\"[]","separator":{"text":",","color":"gray","bold":true},"color":"dark_purple","bold":true},{"text":"]","color":"gray","bold":true}]

execute if score VarPasswS.1Kleinbuchstabe PZPasswS.1Nr matches 0 run tellraw @s[tag=EtiPasswS.1LaengeStimmt,tag=!EtiPasswS.1AlleZeichenVorhanden] ["",{"text":"einem Kleinbuchstaben:","color":"red","bold":true},"\n",{"text":"[","color":"gray","bold":true},{"storage":"passwort-system:v1daten","nbt":"\"EigPasswS.1Kleinbuchstaben\"[]","separator":{"text":",","color":"gray","bold":true},"color":"dark_purple","bold":true},{"text":"]","color":"gray","bold":true}]

execute if score VarPasswS.1Grossbuchstabe PZPasswS.1Nr matches 0 run tellraw @s[tag=EtiPasswS.1LaengeStimmt,tag=!EtiPasswS.1AlleZeichenVorhanden] ["",{"text":"einem Großbuchstaben:","color":"red","bold":true},"\n",{"text":"[","color":"gray","bold":true},{"storage":"passwort-system:v1daten","nbt":"\"EigPasswS.1Grossbuchstaben\"[]","separator":{"text":",","color":"gray","bold":true},"color":"dark_purple","bold":true},{"text":"]","color":"gray","bold":true}]

execute if score VarPasswS.1Sonderzeichen PZPasswS.1Nr matches 0 run tellraw @s[tag=EtiPasswS.1LaengeStimmt,tag=!EtiPasswS.1AlleZeichenVorhanden] ["",{"text":"einem Sonderzeichen:","color":"red","bold":true},"\n",{"text":"[","color":"gray","bold":true},{"storage":"passwort-system:v1daten","nbt":"\"EigPasswS.1Sonderzeichen\"[]","separator":{"text":",","color":"gray","bold":true},"color":"dark_purple","bold":true},{"text":"]","color":"gray","bold":true}]

tellraw @s[tag=EtiPasswS.1LaengeStimmt,tag=!EtiPasswS.1AlleZeichenVorhanden] ["",{"text":"Es sieht aber aktuell so aus: ","color":"red","bold":true},{"entity":"@s","nbt":"SelectedItem.components.minecraft:writable_book_content.pages[0].raw","bold":true}]

# Erfüllt das Passwort alle Kriterien, so wird die Passwort-Funktion geladen.
execute at @s[tag=EtiPasswS.1LaengeStimmt,tag=EtiPasswS.1AlleZeichenVorhanden] run function passwort-system:v1passwort
tag @s[tag=EtiPasswS.1AlleZeichenVorhanden] remove EtiPasswS.1AlleZeichenVorhanden
tag @s[tag=EtiPasswS.1LaengeStimmt] remove EtiPasswS.1LaengeStimmt

# Das eingetippten Passwort wird entfernt, in dem das Buch vollständig ersetzt wird.
clear @s minecraft:writable_book[minecraft:custom_data~{EigPasswS.1Buch:true}]
item replace entity @s[tag=!EtiPasswS.1Angemeldet] weapon.mainhand with minecraft:writable_book[minecraft:lore=['"Wähle das Buch aus"','"um im Chat die"','"Passwort-Eingabe"','"zu tätigen."'],minecraft:custom_name='{"text":"Passwort-Buch","color":"dark_purple","bold":true}',minecraft:custom_data={EigPasswS.1Alle:true,EigPasswS.1Buch:true},minecraft:enchantment_glint_override=true]
