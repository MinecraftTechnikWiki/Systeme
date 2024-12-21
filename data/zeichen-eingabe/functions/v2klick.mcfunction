# Der angeklickte Textdarsteller überträgt seinen Text in die Liste des Markierers.
execute if entity @s[tag=!EtiZeiEin.2Bearbeitungstaste] run data modify entity @e[type=minecraft:marker,tag=EtiZeiEin.2Zeichenkette,sort=nearest,limit=1] data."EigZeiEin.2Zeichenkette" append from entity @s text

# Falls die Entfernen-Taste angeklickt wurde, wird die gesamte Zeichenkette entfernt und somit gelöscht.
execute if entity @s[tag=EtiZeiEin.2Entfernen] run data remove entity @e[type=minecraft:marker,tag=EtiZeiEin.2Zeichenkette,sort=nearest,limit=1] data."EigZeiEin.2Zeichenkette"

# Falls die Löschen-Taste angeklickt wurde, wird das letzte Zeichen in der Liste der Zeichenkette entfernt.
execute if entity @s[tag=EtiZeiEin.2Loeschen] run data remove entity @e[type=minecraft:marker,tag=EtiZeiEin.2Zeichenkette,sort=nearest,limit=1] data."EigZeiEin.2Zeichenkette"[-1]

# Die angepasste Liste der Zeichenkette wird in dem Ausgabe-Textdarsteller angezeigt.
data modify entity @e[type=minecraft:text_display,tag=EtiZeiEin.2Ausgabe,sort=nearest,limit=1] text set value '{"text":"ausgabe == ","extra":[{"entity":"@e[type=minecraft:marker,tag=EtiZeiEin.2Zeichenkette,sort=nearest,limit=1]","nbt":"data.\\"EigZeiEin.2Zeichenkette\\"[]","separator":"","interpret":true}]}'
