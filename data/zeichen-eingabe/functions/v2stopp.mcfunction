# Alle Gegenstände die mit der Zeichen-Eingabe zu tun haben, werden entfernt.
clear @a *[minecraft:custom_data~{EigZeiEin.2Alle:true}]

# Das eventuell vorhandene Etikett wird entfernt.
tag @a[tag=EtiZeiEin.2Auswahl] remove EtiZeiEin.2Auswahl

# Alle Gegenstände und Objekte werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigZeiEin.2Alle:true}] run kill @s
kill @e[tag=EtiZeiEin.2Alle]

# Der dauerhafte geladene Chunk wird entladen.
forceload remove ~ ~
