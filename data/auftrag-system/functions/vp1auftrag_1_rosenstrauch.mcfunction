# Die aktuelle Anzahl der Rosensträucher wird ausgelesen und in einen Punktestand gespeichert.
execute store result score @s[advancements={auftrag-system:vp1auftrag_1=true}] PZAufS.p1Ausl store result bossbar auftrag-system:vp1sammeln value run clear @s minecraft:rose_bush 0
bossbar set auftrag-system:vp1sammeln name ["",{"text":"Sammle 12 Rosensträuscher: ","bold":true},{"score":{"name":"@s","objective":"PZAufS.p1Ausl"},"color":"green","bold":true}]

# Je nach Anzahl der Rosensträucher werden genauso viele Fortschritts-Kriterien freigeschaltet. Nur bei zwölf wird der Fortschritt vergeben.
advancement grant @s[scores={PZAufS.p1Ausl=1..}] only auftrag-system:vp1auftrag_1_rosenstrauch Rosenstrauch1
advancement grant @s[scores={PZAufS.p1Ausl=2..}] only auftrag-system:vp1auftrag_1_rosenstrauch Rosenstrauch2
advancement grant @s[scores={PZAufS.p1Ausl=3..}] only auftrag-system:vp1auftrag_1_rosenstrauch Rosenstrauch3
advancement grant @s[scores={PZAufS.p1Ausl=4..}] only auftrag-system:vp1auftrag_1_rosenstrauch Rosenstrauch4
advancement grant @s[scores={PZAufS.p1Ausl=5..}] only auftrag-system:vp1auftrag_1_rosenstrauch Rosenstrauch5
advancement grant @s[scores={PZAufS.p1Ausl=6..}] only auftrag-system:vp1auftrag_1_rosenstrauch Rosenstrauch6
advancement grant @s[scores={PZAufS.p1Ausl=7..}] only auftrag-system:vp1auftrag_1_rosenstrauch Rosenstrauch7
advancement grant @s[scores={PZAufS.p1Ausl=8..}] only auftrag-system:vp1auftrag_1_rosenstrauch Rosenstrauch8
advancement grant @s[scores={PZAufS.p1Ausl=9..}] only auftrag-system:vp1auftrag_1_rosenstrauch Rosenstrauch9
advancement grant @s[scores={PZAufS.p1Ausl=10..}] only auftrag-system:vp1auftrag_1_rosenstrauch Rosenstrauch10
advancement grant @s[scores={PZAufS.p1Ausl=11..}] only auftrag-system:vp1auftrag_1_rosenstrauch Rosenstrauch11
advancement grant @s[scores={PZAufS.p1Ausl=12..}] only auftrag-system:vp1auftrag_1_rosenstrauch Rosenstrauch12

# Damit diese Funktion erneut durch den unsichtbaren Fortschritt ausgelöst werden kann, wird er wieder dem Spieler genommen.
advancement revoke @s[scores={PZAufS.p1Ausl=..11}] only auftrag-system:vp1auftrag_1_unsichtbar
