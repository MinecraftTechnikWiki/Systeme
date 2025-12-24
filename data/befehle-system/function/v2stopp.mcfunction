# Das Punkte-Ziel wird gelöscht.
scoreboard objectives remove PZBefS.2Befehl

# Alle Gegenstände die durch das Befehle-System gegeben wurden, werden entfernt.
clear @a *[minecraft:custom_data~{EigBefS.2Alle:true}]

# Eventuell noch vorhandene Effekte werden entfernt.
effect clear @a[distance=..25,nbt={active_effects:[{}]}]

# Das Etikett für das Schreiben wird wieder entfernt.
tag @a[tag=EtiBefS.2Schreiben] remove EtiBefS.2Schreiben

# Gegenstände die auf den Boden geworfen sind, werden mit einem Etikett ausgestattet und alle Objekte mit diesem Etikett werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigBefS.2Alle:true}] run kill @s
kill @e[tag=EtiBefS.2Alle]
