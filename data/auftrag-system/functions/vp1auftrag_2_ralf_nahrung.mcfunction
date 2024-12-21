# Die Anzahl der Weizen- und Rote-Bete-Gegenstände wird durch ein Alias ausgelesen und in den Punktestand gespeichert.
execute store result score @s[advancements={auftrag-system:vp1auftrag_2_ralf=true}] PZAufS.p1Ausl store result bossbar auftrag-system:vp1sammeln value run clear @s #auftrag-system:vp1nahrung 0
bossbar set auftrag-system:vp1sammeln name ["",{"text":"Sammle Weizen und Bete: ","bold":true},{"score":{"name":"@s","objective":"PZAufS.p1Ausl"},"color":"green","bold":true}]

# Je nach Anzahl, werden genauso viele Kriterien des Fortschrittes freigeschaltet.
advancement grant @s[scores={PZAufS.p1Ausl=1..}] only auftrag-system:vp1auftrag_2_ralf_nahrung Feldfruechte1
advancement grant @s[scores={PZAufS.p1Ausl=2..}] only auftrag-system:vp1auftrag_2_ralf_nahrung Feldfruechte2
advancement grant @s[scores={PZAufS.p1Ausl=3..}] only auftrag-system:vp1auftrag_2_ralf_nahrung Feldfruechte3
advancement grant @s[scores={PZAufS.p1Ausl=4..}] only auftrag-system:vp1auftrag_2_ralf_nahrung Feldfruechte4
advancement grant @s[scores={PZAufS.p1Ausl=5..}] only auftrag-system:vp1auftrag_2_ralf_nahrung Feldfruechte5
advancement grant @s[scores={PZAufS.p1Ausl=6..}] only auftrag-system:vp1auftrag_2_ralf_nahrung Feldfruechte6
advancement grant @s[scores={PZAufS.p1Ausl=7..}] only auftrag-system:vp1auftrag_2_ralf_nahrung Feldfruechte7
advancement grant @s[scores={PZAufS.p1Ausl=8..}] only auftrag-system:vp1auftrag_2_ralf_nahrung Feldfruechte8
advancement grant @s[scores={PZAufS.p1Ausl=9..}] only auftrag-system:vp1auftrag_2_ralf_nahrung Feldfruechte9
advancement grant @s[scores={PZAufS.p1Ausl=10..}] only auftrag-system:vp1auftrag_2_ralf_nahrung Feldfruechte10
advancement grant @s[scores={PZAufS.p1Ausl=11..}] only auftrag-system:vp1auftrag_2_ralf_nahrung Feldfruechte11
advancement grant @s[scores={PZAufS.p1Ausl=12..}] only auftrag-system:vp1auftrag_2_ralf_nahrung Feldfruechte12

# Damit der unsichtbare Fortschritt erneut auslösen kann, wird er wieder entfernt.
advancement revoke @s[scores={PZAufS.p1Ausl=..11}] only auftrag-system:vp1auftrag_2_ralf_unsichtbar
