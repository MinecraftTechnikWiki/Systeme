# Die Punkte-Ziele werden erstellt.
scoreboard objectives add PZLebP.1Leben dummy ["Lebenspunkte-System.1: ",{"text":"Die aktuellen Herzen der Kreaturen","bold":true}]
scoreboard objectives add PZLebP.1Vergl dummy ["Lebenspunkte-System.1: ",{"text":"Die Herzen der Kreaturen vor einem Tick","bold":true}]

# Der Datenspeicher wird angelegt.
data merge storage lebenspunkte-system:v1daten {EigLebP.1Leiste:[],EigLebP.1Herz:""}

# Den Spielern in einem Umkreis von 15 Blöcken werden Spawn-Eier gegeben. Mit denen lassen sich Tiere spawnen die ihre Lebensleiste als Namen tragen werden.
give @a[distance=..15] minecraft:chicken_spawn_egg{EigLebP.1Alle:true,display:{Lore:['"Eine Kreatur mit"','"Lebenspunkten"'] },EntityTag:{CustomNameVisible:true,Tags:["EtiLebP.1Alle","EtiLebP.1Leben"],DeathLootTable:"minecraft:empty"} }
give @a[distance=..15] minecraft:cow_spawn_egg{EigLebP.1Alle:true,display:{Lore:['"Eine Kreatur mit"','"Lebenspunkten"'] },EntityTag:{CustomNameVisible:true,Tags:["EtiLebP.1Alle","EtiLebP.1Leben"],DeathLootTable:"minecraft:empty"} }
give @a[distance=..15] minecraft:pig_spawn_egg{EigLebP.1Alle:true,display:{Lore:['"Eine Kreatur mit"','"Lebenspunkten"'] },EntityTag:{CustomNameVisible:true,Tags:["EtiLebP.1Alle","EtiLebP.1Leben"],DeathLootTable:"minecraft:empty"} }
give @a[distance=..15] minecraft:sheep_spawn_egg{EigLebP.1Alle:true,display:{Lore:['"Eine Kreatur mit"','"Lebenspunkten"'] },EntityTag:{CustomNameVisible:true,Tags:["EtiLebP.1Alle","EtiLebP.1Leben"],DeathLootTable:"minecraft:empty"} }
give @a[distance=..15] minecraft:rabbit_spawn_egg{EigLebP.1Alle:true,display:{Lore:['"Eine Kreatur mit"','"Lebenspunkten"'] },EntityTag:{CustomNameVisible:true,Tags:["EtiLebP.1Alle","EtiLebP.1Leben"],DeathLootTable:"minecraft:empty"} }

# An der Stelle des Markierers wird ein Schild platziert, das dazu benutzt wird die Herzen im Namen darzustellen.
summon minecraft:marker ~ ~1 ~ {Tags:["EtiLebP.1Alle","EtiLebP.1Schild"]}
execute at @e[type=minecraft:marker,tag=EtiLebP.1Schild,limit=1] run setblock ~ ~ ~ minecraft:oak_sign replace
