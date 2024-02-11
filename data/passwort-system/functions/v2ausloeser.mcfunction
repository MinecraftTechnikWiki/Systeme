# Es wird die Anzahl der angeklickten Zeichenlisten ermittelt.
execute store success score VarPasswS.2Ausgewaehlt PZPasswS.2Ausl if entity @s[tag=!EtiPasswS.2Ziffern]
execute if entity @s[tag=!EtiPasswS.2Kleinbuchstaben] run scoreboard players add VarPasswS.2Ausgewaehlt PZPasswS.2Ausl 1
execute if entity @s[tag=!EtiPasswS.2Grossbuchstaben] run scoreboard players add VarPasswS.2Ausgewaehlt PZPasswS.2Ausl 1
execute if entity @s[tag=!EtiPasswS.2Sonderzeichen] run scoreboard players add VarPasswS.2Ausgewaehlt PZPasswS.2Ausl 1

# Falls der Spieler nur eine Zeichenliste aktiv hat und nun diese auch ausschalten will, so wird ihm eine Fehlermeldung ausgegeben.
execute if score VarPasswS.2Ausgewaehlt PZPasswS.2Ausl matches 1 run tellraw @s[scores={PZPasswS.2Ausl=-4..-1}] ["Passwort-System.2:\n",{"text":"Eine Option muss mindestens wahr sein!","color":"red","bold":true}]

# Der Spieler kann durch einen Klick auf die Schaltfläche die jeweilige Zeichenliste aktivieren oder deaktivieren.
execute if score VarPasswS.2Ausgewaehlt PZPasswS.2Ausl matches 2.. run tag @s[scores={PZPasswS.2Ausl=-1}] add EtiPasswS.2Ziffern
tag @s[scores={PZPasswS.2Ausl=1}] remove EtiPasswS.2Ziffern

execute if score VarPasswS.2Ausgewaehlt PZPasswS.2Ausl matches 2.. run tag @s[scores={PZPasswS.2Ausl=-2}] add EtiPasswS.2Kleinbuchstaben
tag @s[scores={PZPasswS.2Ausl=2}] remove EtiPasswS.2Kleinbuchstaben

execute if score VarPasswS.2Ausgewaehlt PZPasswS.2Ausl matches 2.. run tag @s[scores={PZPasswS.2Ausl=-3}] add EtiPasswS.2Grossbuchstaben
tag @s[scores={PZPasswS.2Ausl=3}] remove EtiPasswS.2Grossbuchstaben

execute if score VarPasswS.2Ausgewaehlt PZPasswS.2Ausl matches 2.. run tag @s[scores={PZPasswS.2Ausl=-4}] add EtiPasswS.2Sonderzeichen
tag @s[scores={PZPasswS.2Ausl=4}] remove EtiPasswS.2Sonderzeichen

# Der Spieler kann die Länge des Passwortes frei festlegen, von zwei bis zum maximalen Zahlenbereich.
scoreboard players add @s[scores={PZPasswS.2Ausl=5,PZPasswS.2Laenge=..63}] PZPasswS.2Laenge 1
scoreboard players remove @s[scores={PZPasswS.2Ausl=-5,PZPasswS.2Laenge=2..}] PZPasswS.2Laenge 1

# Wenn der Spieler auf Passwort generieren getippt hat, wird ein Rahmen an der Position des Spielers erzeugt der die Längen-Funktion aufruft.
execute at @s[scores={PZPasswS.2Ausl=10}] summon minecraft:item_frame run function passwort-system:v2laenge

# Wahrheitswert für entsprechende Zeichenliste, dieser erscheint im tellraw-Befehl.
execute if entity @s[tag=!EtiPasswS.2Ziffern] run data modify storage passwort-system:v2daten "EigPasswS.2Bool" set value '{"text":"wahr","color":"green","bold":true}'
execute if entity @s[tag=EtiPasswS.2Ziffern] run data modify storage passwort-system:v2daten "EigPasswS.2Bool" set value '{"text":"falsch","color":"red","bold":true}'

# Dem Spieler wird im Chat die Auswahl für die vier Zeichenlisten und der Länge engezeit. Er kann dabei auf die Schaltflächen klicken um die Einstellungen zu ändern.
tellraw @s ["Passwort-System.2:\n",{"text":"ziffern (","bold":true},{"text":"=wahr","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für wahr"} },"clickEvent":{"action":"run_command","value":"/trigger PZPasswS.2Ausl set 1"} },{"text":",","bold":true},{"text":"=falsch","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für falsch"} },"clickEvent":{"action":"run_command","value":"/trigger PZPasswS.2Ausl set -1"} },{"text":") == ","bold":true},{"storage":"passwort-system:v2daten","nbt":"\"EigPasswS.2Bool\"","interpret":true}]

execute if entity @s[tag=!EtiPasswS.2Kleinbuchstaben] run data modify storage passwort-system:v2daten "EigPasswS.2Bool" set value '{"text":"wahr","color":"green","bold":true}'
execute if entity @s[tag=EtiPasswS.2Kleinbuchstaben] run data modify storage passwort-system:v2daten "EigPasswS.2Bool" set value '{"text":"falsch","color":"red","bold":true}'

tellraw @s ["",{"text":"kleinbuchstaben (","bold":true},{"text":"=wahr","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für wahr"} },"clickEvent":{"action":"run_command","value":"/trigger PZPasswS.2Ausl set 2"} },{"text":",","bold":true},{"text":"=falsch","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für falsch"} },"clickEvent":{"action":"run_command","value":"/trigger PZPasswS.2Ausl set -2"} },{"text":") == ","bold":true},{"storage":"passwort-system:v2daten","nbt":"\"EigPasswS.2Bool\"","interpret":true}]

execute if entity @s[tag=!EtiPasswS.2Grossbuchstaben] run data modify storage passwort-system:v2daten "EigPasswS.2Bool" set value '{"text":"wahr","color":"green","bold":true}'
execute if entity @s[tag=EtiPasswS.2Grossbuchstaben] run data modify storage passwort-system:v2daten "EigPasswS.2Bool" set value '{"text":"falsch","color":"red","bold":true}'

tellraw @s ["",{"text":"grossbuchstaben (","bold":true},{"text":"=wahr","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für wahr"} },"clickEvent":{"action":"run_command","value":"/trigger PZPasswS.2Ausl set 3"} },{"text":",","bold":true},{"text":"=falsch","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für falsch"} },"clickEvent":{"action":"run_command","value":"/trigger PZPasswS.2Ausl set -3"} },{"text":") == ","bold":true},{"storage":"passwort-system:v2daten","nbt":"\"EigPasswS.2Bool\"","interpret":true}]

execute if entity @s[tag=!EtiPasswS.2Sonderzeichen] run data modify storage passwort-system:v2daten "EigPasswS.2Bool" set value '{"text":"wahr","color":"green","bold":true}'
execute if entity @s[tag=EtiPasswS.2Sonderzeichen] run data modify storage passwort-system:v2daten "EigPasswS.2Bool" set value '{"text":"falsch","color":"red","bold":true}'

tellraw @s ["",{"text":"sonderzeichen (","bold":true},{"text":"=wahr","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für wahr"} },"clickEvent":{"action":"run_command","value":"/trigger PZPasswS.2Ausl set 4"} },{"text":",","bold":true},{"text":"=falsch","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für falsch"} },"clickEvent":{"action":"run_command","value":"/trigger PZPasswS.2Ausl set -4"} },{"text":") == ","bold":true},{"storage":"passwort-system:v2daten","nbt":"\"EigPasswS.2Bool\"","interpret":true},"\n",{"text":"laenge (","bold":true},{"text":"=laenge + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Länge + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZPasswS.2Ausl set 5"} },{"text":",","bold":true},{"text":"=laenge - 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Länge - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZPasswS.2Ausl set -5"} },{"text":") == ","bold":true},{"score":{"name":"@s","objective":"PZPasswS.2Laenge"},"color":"dark_purple","bold":true},"\n",{"text":"passwort = ","color":"gold","bold":true},{"text":"erstellen()","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe um das Passwort zu erstellen"} },"clickEvent":{"action":"run_command","value":"/trigger PZPasswS.2Ausl set 10"} },"\n",{"text":"passwort == ","color":"gold","bold":true},{"storage":"passwort-system:v2daten","nbt":"\"EigPasswS.2Passwort\"[]","separator":"","color":"dark_purple","bold":true}]

# Damit der Spieler nach dem Anklicken der Schaltflächen erneut die Berechtigung erhält um nochmals eine Schaltfläche aktivieren zu können.
scoreboard players enable @s PZPasswS.2Ausl
scoreboard players set @s PZPasswS.2Ausl 0
