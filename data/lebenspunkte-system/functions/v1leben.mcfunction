
data merge storage lebenspunkte-system:v1daten {EigLebP.1Leiste:[]}
scoreboard players set VarLebP.1Herzen PZLebP.1Leben 1
execute store result score VarLebP.1Max PZLebP.1Leben run attribute @s minecraft:generic.max_health get
function lebenspunkte-system:v1leiste

data merge block ~ ~ ~ {Text1:'[{"text":"LP: ","color":"gold"},{"storage":"lebenspunkte-system:v1daten","nbt":"\\"EigLebP.1Leiste\\"[]","separator":"","interpret":true}]'}

data modify entity @s CustomName set from block ~ ~ ~ Text1
