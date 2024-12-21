# Die Passwort-Länge wird in eine separate Variable gespeichert, um diese in der Zeichen-Funktion runter zählen zu können. Gleichzeitig werden die Makro-Argumente geleert.
scoreboard players operation VarPasswS.2Laenge PZPasswS.2Laenge = @s PZPasswS.2Laenge
data modify storage passwort-system:v2daten "EigPasswS.2Argumente".Zeichen set value ""
data modify storage passwort-system:v2daten "EigPasswS.2Argumente".Passwort set value ""
function passwort-system:v2zeichen

# Das Passwort wird in die Text-Eigenschaft geschrieben, wie auch in die Klick-Eigenschaft, damit man das Passwort in die Chat-Eingabe bekommen kann.
data modify storage passwort-system:v2daten "EigPasswS.2Passwort".text set from storage passwort-system:v2daten "EigPasswS.2Argumente".Passwort
data modify storage passwort-system:v2daten "EigPasswS.2Passwort".clickEvent.value set from storage passwort-system:v2daten "EigPasswS.2Argumente".Passwort

# Das Passwort wird in den Chat ausgegeben. Dort kann man auf das generierte Passwort klicken um es in der Chat-Eingabe zu erhalten.
tellraw @s ["",{"text":"passwort == ","color":"gold","bold":true},{"storage":"passwort-system:v2daten","nbt":"\"EigPasswS.2Passwort\"","color":"dark_purple","bold":true,"interpret":true}]
