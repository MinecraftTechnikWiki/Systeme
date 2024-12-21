# Wenn man dem Spiel beigetreten ist, wird einem das Etikett entfernt. Allgemein wird die Beitritt-Funktion aufgerufen, wenn man noch nicht das Etikett besitzt.
tag @a[tag=EtiPasswS.1Beitritt,scores={PZPasswS.1Bei=1..}] remove EtiPasswS.1Beitritt
execute if data storage passwort-system:v1daten "EigPasswS.1Passwort" as @a[tag=!EtiPasswS.1Beitritt] run function passwort-system:v1beitritt

# Solange man nicht angemeldet ist, wird man stehts zum festen Punkt teleportiert, falls man versucht zu entkommen.
execute positioned ~ ~-0.5 ~3 run tellraw @a[distance=1..,tag=!EtiPasswS.1Angemeldet] ["Passwort-System.1:\n",{"text":"Du kommst erst frei, nach dem du dich mit dem richtigen Passwort angemeldet hast!","color":"red","bold":true}]
execute positioned ~ ~-0.5 ~3 run teleport @a[distance=1..,tag=!EtiPasswS.1Angemeldet] ~ ~ ~

# Wenn Spieler das Buch ausgewählt haben, erhalten sie ein Etikett.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigPasswS.1Buch:true}] run tag @s add EtiPasswS.1Ausgewaehlt

# Wenn das Buch ausgewählt ist und sie ins Buch etwas geschrieben haben, wird die Längen-Funktion aufgerufen.
execute as @a[tag=EtiPasswS.1Ausgewaehlt] if data entity @s SelectedItem.components.minecraft:writable_book_content.pages run function passwort-system:v1laenge

# Wenn Spieler das Buch gerade auswählen, wird ihnen noch eine Nachricht geschickt.
tellraw @a[tag=EtiPasswS.1Ausgewaehlt,tag=!EtiPasswS.1Auswahl] ["Passwort-System.1:\n",{"text":"Öffne das Buch und tippe in ihm das Passwort ein. Achte darauf dass sowohl Ziffern, Kleinbuchstaben, Großsbuchstaben und Sonderzeichen enthalten sind. Ebenso muss es mindestens 12 Zeichen lang sein.","color":"yellow","bold":true}]

# Es wird ein Etikett gegeben oder genommen, je nach dem ob man gerade das Buch ausgewählt hat, oder nicht.
tag @a[tag=EtiPasswS.1Ausgewaehlt,tag=!EtiPasswS.1Auswahl] add EtiPasswS.1Auswahl
tag @a[tag=!EtiPasswS.1Ausgewaehlt,tag=EtiPasswS.1Auswahl] remove EtiPasswS.1Auswahl

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiPasswS.1Ausgewaehlt] remove EtiPasswS.1Ausgewaehlt
