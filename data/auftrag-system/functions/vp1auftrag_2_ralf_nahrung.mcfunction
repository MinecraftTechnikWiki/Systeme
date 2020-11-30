# Die Anzahl der Weizen- und Rote-Bete-Gegenstände wird durch ein Alias ausgelesen und in den Punktestand gespeichert.
execute store result score @s[advancements={auftrag-system:vp1auftrag_2_ralf=true}] PZAufS.p1Ausl run clear @s #auftrag-system:vp1nahrung 0

# Je nach Anzahl, werden genauso viele Kriterien des Fortschrittes freigeschaltet.
advancement grant @s[scores={PZAufS.p1Ausl=1..}] only auftrag-system:vp1auftrag_2_ralf_nahrung Kriterium1
advancement grant @s[scores={PZAufS.p1Ausl=2..}] only auftrag-system:vp1auftrag_2_ralf_nahrung Kriterium2
advancement grant @s[scores={PZAufS.p1Ausl=3..}] only auftrag-system:vp1auftrag_2_ralf_nahrung Kriterium3
advancement grant @s[scores={PZAufS.p1Ausl=4..}] only auftrag-system:vp1auftrag_2_ralf_nahrung Kriterium4
advancement grant @s[scores={PZAufS.p1Ausl=5..}] only auftrag-system:vp1auftrag_2_ralf_nahrung Kriterium5
advancement grant @s[scores={PZAufS.p1Ausl=6..}] only auftrag-system:vp1auftrag_2_ralf_nahrung Kriterium6
advancement grant @s[scores={PZAufS.p1Ausl=7..}] only auftrag-system:vp1auftrag_2_ralf_nahrung Kriterium7
advancement grant @s[scores={PZAufS.p1Ausl=8..}] only auftrag-system:vp1auftrag_2_ralf_nahrung Kriterium8
advancement grant @s[scores={PZAufS.p1Ausl=9..}] only auftrag-system:vp1auftrag_2_ralf_nahrung Kriterium9
advancement grant @s[scores={PZAufS.p1Ausl=10..}] only auftrag-system:vp1auftrag_2_ralf_nahrung Kriterium10
advancement grant @s[scores={PZAufS.p1Ausl=11..}] only auftrag-system:vp1auftrag_2_ralf_nahrung Kriterium11
advancement grant @s[scores={PZAufS.p1Ausl=12..}] only auftrag-system:vp1auftrag_2_ralf_nahrung Kriterium12

# Damit der unsichtbare Fortschritt erneut auslösen kann, wird er wieder entfernt.
advancement revoke @s[scores={PZAufS.p1Ausl=..11}] only auftrag-system:vp1auftrag_2_ralf_unsichtbar
