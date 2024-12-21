# Abhängig davon wie viel Leben die Kreatur in Bezug auf ihr maximales Leben hat, werden die Herzen entsprechend farbig eingefügt.
execute if score VarLebP.1Herzen PZLebP.1Leben < @s PZLebP.1Leben run data modify storage lebenspunkte-system:v1daten "EigLebP.1Herz" set value '{"text":"❤","color":"red"}'
execute if score VarLebP.1Herzen PZLebP.1Leben = @s PZLebP.1Leben run data modify storage lebenspunkte-system:v1daten "EigLebP.1Herz" set value '{"text":"❤","color":"yellow"}'
execute if score VarLebP.1Herzen PZLebP.1Leben > @s PZLebP.1Leben run data modify storage lebenspunkte-system:v1daten "EigLebP.1Herz" set value '{"text":"❤","color":"gray"}'

# Das eingefärbte Herz wird anschließend in die Leisten-Eigenschaft des Datenspeichers ans Ende eingefügt.
data modify storage lebenspunkte-system:v1daten "EigLebP.1Leiste" append from storage lebenspunkte-system:v1daten "EigLebP.1Herz"

# Die Leisten-Funktion ruft sich solange selbst erneut auf, solange noch nicht das Ende der Lebensleiste erreicht wurde.
scoreboard players add VarLebP.1Herzen PZLebP.1Leben 2
execute if score VarLebP.1Herzen PZLebP.1Leben <= VarLebP.1Max PZLebP.1Leben run function lebenspunkte-system:v1leiste