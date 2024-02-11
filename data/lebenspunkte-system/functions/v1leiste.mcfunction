
execute if score VarLebP.1Herzen PZLebP.1Leben < @s PZLebP.1Leben run data modify storage lebenspunkte-system:v1daten "EigLebP.1Herz" set value '{"text":"❤","color":"red"}'
execute if score VarLebP.1Herzen PZLebP.1Leben = @s PZLebP.1Leben run data modify storage lebenspunkte-system:v1daten "EigLebP.1Herz" set value '{"text":"❤","color":"yellow"}'
execute if score VarLebP.1Herzen PZLebP.1Leben > @s PZLebP.1Leben run data modify storage lebenspunkte-system:v1daten "EigLebP.1Herz" set value '{"text":"❤","color":"gray"}'

data modify storage lebenspunkte-system:v1daten "EigLebP.1Leiste" append from storage lebenspunkte-system:v1daten "EigLebP.1Herz"

scoreboard players add VarLebP.1Herzen PZLebP.1Leben 2
execute if score VarLebP.1Herzen PZLebP.1Leben <= VarLebP.1Max PZLebP.1Leben run function lebenspunkte-system:v1leiste