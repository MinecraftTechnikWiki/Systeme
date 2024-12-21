# Die Liste im Datenspeicher wird geleert.
data modify storage lebenspunkte-system:v1daten "EigLebP.1Leiste" set value []

# Die Leisten-funktion wird aufgerufen und wird rekursiv von eins bis Max der Leben aufgerufen.
scoreboard players set VarLebP.1Herzen PZLebP.1Leben 1
execute store result score VarLebP.1Max PZLebP.1Leben run attribute @s minecraft:generic.max_health get
function lebenspunkte-system:v1leiste

# Der Textdarsteller bekommt die fertige Lebensleiste in seine Text-Eigenschaft gespeichert. Dort wird sie interpretiert und kann dann in den Namen der Kreatur gespeichert werden.
summon minecraft:text_display ~ ~1 ~ {text:'["",{"text":"LP: ","color":"gold"},{"storage":"lebenspunkte-system:v1daten","nbt":"\\"EigLebP.1Leiste\\"[]","separator":"","interpret":true}]',Tags:["EtiLebP.1Alle","EtiLebP.1Leiste"]}
data modify entity @s CustomName set from entity @e[distance=..5,type=minecraft:text_display,tag=EtiLebP.1Leiste,sort=nearest,limit=1] text

# Danach wird der Textdarsteller wieder entfernt.
kill @e[distance=..5,type=minecraft:text_display,tag=EtiLebP.1Leiste,sort=nearest,limit=1]
