# Das Punkte-Ziel wird wieder gelöscht.
scoreboard objectives remove PZZeiEin.1Ausl

# Das eventuell noch vorhandene Etikett wird entfernt.
tag @a[tag=EtiZeiEin.1Auswahl] remove EtiZeiEin.1Auswahl

# Der magische Stock wird entfernt.
clear @a minecraft:stick[minecraft:custom_data~{EigZeiEin.1Alle:true}]

# Der Markierer wird entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigZeiEin.1Alle:true}] run kill @s
kill @e[tag=EtiZeiEin.1Alle]

# Der dauerhaft geladene Chunk wird entladen.
forceload remove ~ ~
