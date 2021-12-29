# Die Punktestand-Ziele werden erstellt
scoreboard objectives add PZLebP.1Leben dummy ["Lebenspunkte-System.1: ",{"text":"Die aktuellen Herzen der Kreaturen","bold":true}]
scoreboard objectives add PZLebP.1Vergl dummy ["Lebenspunkte-System.1: ",{"text":"Die Herzen der Kreaturen vor einem Tick","bold":true}]
scoreboard objectives add PZLebP.1MaxLeb dummy ["Lebenspunkte-System.1: ",{"text":"Das maximale Leben einer Kreatur","bold":true}]

# Den Spielern in einem Umkreis von 25 Blöcken werden Spawn-Eier gegeben. Mit denen lassen sich Tiere spawnen die ihre Lebensleiste als Namen tragen werden
give @a[distance=..25] minecraft:chicken_spawn_egg{EigLebP.1Alle:true,display:{Lore:['"Eine Kreatur mit"','"Lebenspunkten"'] },EntityTag:{CustomNameVisible:true,Tags:["EtiLebP.1Alle","EtiLebP.1Herzen"],DeathLootTable:"minecraft:empty"} }
give @a[distance=..25] minecraft:cow_spawn_egg{EigLebP.1Alle:true,display:{Lore:['"Eine Kreatur mit"','"Lebenspunkten"'] },EntityTag:{CustomNameVisible:true,Tags:["EtiLebP.1Alle","EtiLebP.1Herzen"],DeathLootTable:"minecraft:empty"} }
give @a[distance=..25] minecraft:pig_spawn_egg{EigLebP.1Alle:true,display:{Lore:['"Eine Kreatur mit"','"Lebenspunkten"'] },EntityTag:{CustomNameVisible:true,Tags:["EtiLebP.1Alle","EtiLebP.1Herzen"],DeathLootTable:"minecraft:empty"} }
give @a[distance=..25] minecraft:sheep_spawn_egg{EigLebP.1Alle:true,display:{Lore:['"Eine Kreatur mit"','"Lebenspunkten"'] },EntityTag:{CustomNameVisible:true,Tags:["EtiLebP.1Alle","EtiLebP.1Herzen"],DeathLootTable:"minecraft:empty"} }
give @a[distance=..25] minecraft:rabbit_spawn_egg{EigLebP.1Alle:true,display:{Lore:['"Eine Kreatur mit"','"Lebenspunkten"'] },EntityTag:{CustomNameVisible:true,Tags:["EtiLebP.1Alle","EtiLebP.1Herzen"],DeathLootTable:"minecraft:empty"} }
give @a[distance=..25] minecraft:horse_spawn_egg{EigLebP.1Alle:true,display:{Lore:['"Eine Kreatur mit"','"Lebenspunkten"'] },EntityTag:{CustomNameVisible:true,Tags:["EtiLebP.1Alle","EtiLebP.1Herzen"],DeathLootTable:"minecraft:empty"} }

# Partikelwolken mit Herz-Zeichen im Namen werden gespawnt und ein Schild wird platziert dass die Zeichen kombinieren kann
summon minecraft:marker ~ ~1 ~ {Tags:["EtiLebP.1Alle","EtiLebP.1Schild"]}
execute at @e[tag=EtiLebP.1Schild] run setblock ~ ~ ~ minecraft:oak_sign replace
