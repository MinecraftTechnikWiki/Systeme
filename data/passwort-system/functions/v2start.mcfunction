# Die Punkte-Ziele für die Nummerierung und für das Verlassen des Spiels werden angelegt.
scoreboard objectives add PZPasswS.2Ausl trigger ["Passwort-System.2: ",{"text":"Auslöser","bold":true}]
scoreboard objectives add PZPasswS.2Laenge dummy ["Passwort-System.2: ",{"text":"Länge und Wert der Variablen","bold":true}]

# Der Datenspeicher für das Generieren des Passwortes wird erstellt.
data merge storage passwort-system:v2daten {EigPasswS.2Bool:'{"text":"wahr","color":"green","bold":true}',EigPasswS.2Zeichenliste:[],EigPasswS.2Ziffern:["0","1","2","3","4","5","6","7","8","9"],EigPasswS.2Kleinbuchstaben:["a","b","c","d","e","f","g","h","i","j","k","l","m","n","o","p","q","r","s","t","u","v","w","x","y","z"],EigPasswS.2Grossbuchstaben:["A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z"],EigPasswS.2Sonderzeichen:["!","#","$","%","&","'","(",")","*","+",",","-",".","/",":",";","<","=",">","?","@","[","]","^","_","´","{","}","~","€","°"],EigPasswS.2Argumente:{Passwort:""},EigPasswS.2Passwort:{"text":"","hoverEvent":{"action":"show_text","contents":{"text":"Tippe um das Passwort in den Chat einzufügen."} },"clickEvent":{"action":"suggest_command","value":""} } }

# Alle Spieler im Umkreis erhalten ein Namensschild dass zum Erzeugen eines Passworts verwendet wird.
give @a[distance=..15] minecraft:name_tag[minecraft:lore=['"Wähle das Namensschild aus"','"um im Chat das"','"Passwort zu generieren."'],minecraft:custom_name='{"text":"Passwort-Generator","color":"dark_purple","bold":true}',minecraft:custom_data={EigPasswS.2Alle:true,EigPasswS.2Passwort:true},minecraft:enchantment_glint_override=true]
