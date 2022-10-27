# Die Punkte-Ziele für die Nummerierung und für das Verlassen des Spiels werden angelegt.
scoreboard objectives add PZPasswS.1Nr dummy ["Passwort-System.1: ",{"text":"Nummer","bold":true}]
scoreboard objectives add PZPasswS.1Bei minecraft.custom:minecraft.leave_game ["Passwort-System.1: ",{"text":"Spiel verlassen","bold":true}]

# Ein NBT-Speicher für das Überprüfen des Passwortes wird erstellt.
data merge storage passwort-system:v1daten {EigPasswS.1Passwort:""}
