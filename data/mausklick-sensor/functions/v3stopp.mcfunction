# Das Punkte-Ziel wird entfernt.
scoreboard objectives remove PZMausKS.3Klick

# Die Farbstoffe mit den speziellen Eigenschaften werden entfernt.
clear @a minecraft:lime_dye{EigMausKS.3Alle:true}
clear @a minecraft:orange_dye{EigMausKS.3Alle:true}
clear @a minecraft:red_dye{EigMausKS.3Alle:true}

# Falls die Farbstoffe auf den Boden geworfen wurden, erhalten sie ein Etikett und alle Objekte mit diesem, werden entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigMausKS.3Alle:true} } }] add EtiMausKS.3Alle
kill @e[tag=EtiMausKS.3Alle]
