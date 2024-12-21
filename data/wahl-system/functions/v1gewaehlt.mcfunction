# Die Tick-Variable wird um eins erhöht und wenn sie den Wert 20 erreicht, wird die Sekunden-Variable um eins reduziert.
scoreboard players add #VarWahlS.1Tick PZWahlS.1Wahl 1
execute if score #VarWahlS.1Tick PZWahlS.1Wahl matches 20.. run scoreboard players remove #VarWahlS.1Sekunde PZWahlS.1Wahl 1

# Wenn währenddessen ein Spieler einen Auslöser betätigt hat, somit einen anderen Wert als null besitzt, wird die Tick-Variable auf eins gesetzt und die Sekunden-Variable auf 15.
execute unless entity @p[scores={PZWahlS.1Ausl=0}] store success score #VarWahlS.1Tick PZWahlS.1Wahl run scoreboard players set #VarWahlS.1Sekunde PZWahlS.1Wahl 15

# Wenn die Tick-Variable die 20 erreicht hat, wird sie wieder auf null gesetzt, um von vorne zu beginnen.
execute if score #VarWahlS.1Tick PZWahlS.1Wahl matches 20.. run scoreboard players set #VarWahlS.1Tick PZWahlS.1Wahl 0

# Solange die Sekunden-Variable nicht null erreicht hat, wird den Spielern, die bei der Wahl teilnehmen ein Countdown angezeigt, bis die Wahl entschieden ist.
execute if score #VarWahlS.1Sekunde PZWahlS.1Wahl matches 1.. run title @a[scores={PZWahlS.1Wahl=1..5}] actionbar ["",{"text":"Wahl endet == ","bold":true},{"score":{"name":"VarWahlS.1Sekunde","objective":"PZWahlS.1Wahl"},"color":"dark_purple","bold":true}]

# Erreicht die Sekunden-Variable den Wert null, wird im Chat der Gewinner der Abstimmung bei allen Spielern die an der Wahl teilgenommen haben angezeigt.
execute if score #VarWahlS.1Sekunde PZWahlS.1Wahl matches ..0 as @e[type=minecraft:marker,tag=EtiWahlS.1Wahl] if score @s PZWahlS.1Ausl = VarWahlS.1Gewinner PZWahlS.1Wahl run tellraw @a[scores={PZWahlS.1Wahl=1..5}] ["Wahl-System.1:\n",{"text":"Gewonnen hat ","bold":true},{"entity":"@s","nbt":"CustomName","interpret":true},{"text":" mit ","bold":true},{"score":{"name":"@s","objective":"PZWahlS.1Wahl"},"color":"dark_purple","bold":true},{"text":" Stimme(n)!","bold":true}]

# Wenn die Sekunden-Variable den Wert null erreicht hat, werden die Wahlentscheidungen der Spieler zurückgesetzt und die Sekunden-Variable wird wieder auf 15 gesetzt.
execute if score #VarWahlS.1Sekunde PZWahlS.1Wahl matches ..0 run scoreboard players set @a[scores={PZWahlS.1Wahl=1..5}] PZWahlS.1Wahl 0
execute if score #VarWahlS.1Sekunde PZWahlS.1Wahl matches ..0 run scoreboard players set #VarWahlS.1Sekunde PZWahlS.1Wahl 15
