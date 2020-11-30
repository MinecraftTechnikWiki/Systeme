# Auftrag 3
execute if entity @s[tag=EtiAufS.p1Bernd] if entity @p[distance=..3,scores={PZAufS.p1Auftrag=3}] run function auftrag-system:vp1auftrag_3
execute if entity @s[tag=EtiAufS.p1Ralf] if entity @p[distance=..3,scores={PZAufS.p1Auftrag=3}] run function auftrag-system:vp1auftrag_3_ralf
execute if entity @s[tag=EtiAufS.p1Klaus] if entity @p[distance=..3,scores={PZAufS.p1Auftrag=3}] run function auftrag-system:vp1auftrag_3_klaus
execute if entity @s[tag=EtiAufS.p1Martin] if entity @p[distance=..3,scores={PZAufS.p1Auftrag=3}] run function auftrag-system:vp1auftrag_3_martin

# Auftrag 2
execute if entity @s[tag=EtiAufS.p1Klaus] if entity @p[distance=..3,scores={PZAufS.p1Auftrag=2}] run function auftrag-system:vp1auftrag_2
execute if entity @s[tag=EtiAufS.p1Ralf] if entity @p[distance=..3,scores={PZAufS.p1Auftrag=2}] run function auftrag-system:vp1auftrag_2_ralf

# Auftrag 1
execute if entity @s[tag=EtiAufS.p1Ralf] if entity @p[distance=..3,scores={PZAufS.p1Auftrag=1}] run function auftrag-system:vp1auftrag_1
