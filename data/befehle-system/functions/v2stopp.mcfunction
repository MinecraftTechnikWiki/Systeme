# Das Punkte-Ziel wird gelöscht.
scoreboard objectives remove PZBefS.2Befehl

# Alle Gegenstände die durch das Befehle-System gegeben wurden, werden entfernt.
clear @a minecraft:writable_book{EigBefS.2Alle:true}
clear @a minecraft:diamond_sword{EigBefS.2Alle:true}
clear @a minecraft:potion{EigBefS.2Alle:true}

# Eventuell noch vorhandene Effekte werden entfernt.
effect clear @a[distance=..25,nbt={ActiveEffects:[{}]}]

# Das Etikett für das Schreiben wird wieder entfernt.
tag @a[tag=EtiBefS.2Schreiben] remove EtiBefS.2Schreiben

# Gegenstände die auf den Boden geworfen sind, werden mit einem Etikett ausgestattet und alle Objekte mit diesem Etikett werden entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigBefS.2Alle:true} } }] add EtiBefS.2Alle
kill @e[tag=EtiBefS.2Alle]
