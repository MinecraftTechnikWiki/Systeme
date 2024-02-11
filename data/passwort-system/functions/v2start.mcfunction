# Die Punkte-Ziele für die Nummerierung und für das Verlassen des Spiels werden angelegt.
scoreboard objectives add PZPasswS.2Ausl trigger ["Passwort-System.2: ",{"text":"Auslöser","bold":true}]
scoreboard objectives add PZPasswS.2Laenge dummy ["Passwort-System.2: ",{"text":"Länge und Wert der Variablen","bold":true}]

# Der Datenspeicher für das Generieren des Passwortes wird erstellt.
data merge storage passwort-system:v2daten {EigPasswS.2Bool:'{"text":"wahr","color":"green","bold":true}',EigPasswS.2Passwort:["null"],EigPasswS.2Zeichenliste:[],EigPasswS.2Ziffern:["0","1","2","3","4","5","6","7","8","9"],EigPasswS.2Kleinbuchstaben:["a","b","c","d","e","f","g","h","i","j","k","l","m","n","o","p","q","r","s","t","u","v","w","x","y","z"],EigPasswS.2Grossbuchstaben:["A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z"],EigPasswS.2Sonderzeichen:["!","\"","#","$","%","&","'","(",")","*","+",",","-",".","/",":",";","<","=",">","?","@","[","\\","]","^","_","´","{","}","~","€","°"]}

# An der Position des Markierers wird ein Amboss und ein Schild aufgestellt.
summon minecraft:marker ~ ~1 ~2 {Tags:["EtiPasswS.2Alle","EtiPasswS.2Schild"]}
execute at @e[type=minecraft:marker,tag=EtiPasswS.2Schild,sort=nearest,limit=1] run setblock ~ ~-1 ~ minecraft:anvil replace
execute at @e[type=minecraft:marker,tag=EtiPasswS.2Schild,sort=nearest,limit=1] run setblock ~ ~ ~ minecraft:oak_sign replace

# Alle Spieler im Umkreis erhalten ein Namensschild dass das generierte Passwort im Namen tragen wird.
give @a[distance=..15] minecraft:name_tag{EigPasswS.2Alle:true,EigPasswS.2Generator:true,Enchantments:[{id:-1}],display:{Name:'{"text":"Passwort-Generator","color":"dark_purple","bold":true}',Lore:['"Wähle das Namensschild aus"','"um im Chat das"','"Passwort zu generieren."','"Ist es generiert, so"','"lege das Namensschild in"','"den Amboss um es mit"','"STRG und C zu kopieren."'] } }
