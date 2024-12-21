# Alle Zeichen die die Tastatur anzeigen soll, werden in Form von erstellten Textdarstellern angezeigt.
summon minecraft:text_display ^-1.25 ^ ^ {text:'{"text":"Q","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^-1 ^ ^ {text:'{"text":"W","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^-0.75 ^ ^ {text:'{"text":"E","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^-0.5 ^ ^ {text:'{"text":"R","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^-0.25 ^ ^ {text:'{"text":"T","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^ ^ ^ {text:'{"text":"Z","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^0.25 ^ ^ {text:'{"text":"U","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^0.5 ^ ^ {text:'{"text":"I","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^0.75 ^ ^ {text:'{"text":"O","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^1 ^ ^ {text:'{"text":"P","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^1.25 ^ ^ {text:'{"text":"Ü","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^-1.25 ^-0.25 ^ {text:'{"text":"A","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^-1 ^-0.25 ^ {text:'{"text":"S","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^-0.75 ^-0.25 ^ {text:'{"text":"D","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^-0.5 ^-0.25 ^ {text:'{"text":"F","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^-0.25 ^-0.25 ^ {text:'{"text":"G","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^ ^-0.25 ^ {text:'{"text":"H","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^0.25 ^-0.25 ^ {text:'{"text":"J","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^0.5 ^-0.25 ^ {text:'{"text":"K","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^0.75 ^-0.25 ^ {text:'{"text":"L","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^1 ^-0.25 ^ {text:'{"text":"Ö","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^1.25 ^-0.25 ^ {text:'{"text":"Ä","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^-1.25 ^-0.5 ^ {text:'{"text":"Y","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^-1 ^-0.5 ^ {text:'{"text":"X","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^-0.75 ^-0.5 ^ {text:'{"text":"C","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^-0.5 ^-0.5 ^ {text:'{"text":"V","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^-0.25 ^-0.5 ^ {text:'{"text":"B","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^ ^-0.5 ^ {text:'{"text":"N","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^0.25 ^-0.5 ^ {text:'{"text":"M","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^0.5 ^-0.5 ^ {text:'{"text":", ","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^0.75 ^-0.5 ^ {text:'{"text":". ","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^1 ^-0.5 ^ {text:'{"text":"-","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^1.25 ^-0.5 ^ {text:'{"text":"_","bold":true}',Tags:["EtiZeiEin.2Neu"] }
summon minecraft:text_display ^-1 ^-0.75 ^ {text:'{"text":"Entf","bold":true}',Tags:["EtiZeiEin.2Alle","EtiZeiEin.2Neu","EtiZeiEin.2Taste","EtiZeiEin.2Entfernen"] }
summon minecraft:text_display ^1.25 ^-0.75 ^ {text:'{"text":"⌫","bold":true}',Tags:["EtiZeiEin.2Alle","EtiZeiEin.2Neu","EtiZeiEin.2Taste","EtiZeiEin.2Loeschen"] }

# Jeder Textdarsteller erhält eine separates Interaktionsobjekt, welches auf dem Textdarsteller reitet. Damit kann der Spieler auf die Tastatur klicken.
execute at @e[distance=..5,type=minecraft:text_display,tag=EtiZeiEin.2Neu] run summon minecraft:interaction ~ ~ ~ {width:0.2,height:0.2,Tags:["EtiZeiEin.2Alle","EtiZeiEin.2Klick"]}
execute as @e[distance=..5,type=minecraft:text_display,tag=EtiZeiEin.2Neu] at @s run ride @e[distance=..1,type=minecraft:interaction,tag=EtiZeiEin.2Klick,sort=nearest,limit=1] mount @s

# Für die Ausgabe wird ein zusätzlicher Textdarsteller erzeugt. Auf ihm reitet ein Markierer, der die eingetippten Zeichen in einer Liste speichern kann.
summon minecraft:text_display ^ ^-1 ^ {text:'{"text":"ausgabe == "}',Tags:["EtiZeiEin.2Alle","EtiZeiEin.2Neu","EtiZeiEin.2Ausgabe"],Passengers:[{id:"minecraft:marker",data:{EigZeiEin2Zeichenkette:[]},Tags:["EtiZeiEin.2Alle","EtiZeiEin.2Zeichenkette"]}]}

# Alle Textdarsteller werden so ausgerichtet, wie der platzierte Rüstungsständer.
execute as @e[distance=..5,type=minecraft:text_display,tag=EtiZeiEin.2Neu] positioned as @s run teleport @s ~ ~ ~ ~ ~

# Das Etikett wird beim Ausgabe-Textdarsteller entfernt.
tag @e[distance=..5,type=minecraft:text_display,tag=EtiZeiEin.2Ausgabe,tag=EtiZeiEin.2Neu] remove EtiZeiEin.2Neu

# Alle Textdarsteller bekommen zwei neue Etiketten, wobei das Etikett was sie zuvor besitzen entfernt wird.
tag @e[distance=..5,type=minecraft:text_display,tag=EtiZeiEin.2Neu,tag=EtiZeiEin.2Taste] remove EtiZeiEin.2Neu
execute as @e[distance=..5,type=minecraft:text_display,tag=EtiZeiEin.2Neu] run data merge entity @s {Tags:["EtiZeiEin.2Alle","EtiZeiEin.2Zeichen"]}

# Der platzierte Rüstungsständer wird entfernt.
kill @s
