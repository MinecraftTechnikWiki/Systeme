# Die Punkte-Ziele werden erstellt.
scoreboard objectives add PZLebP.1Leben dummy ["Lebenspunkte-System.1: ",{"text":"Die aktuellen Herzen der Kreaturen","bold":true}]
scoreboard objectives add PZLebP.1Vergl dummy ["Lebenspunkte-System.1: ",{"text":"Die Herzen der Kreaturen vor einem Tick","bold":true}]

# Der Datenspeicher wird angelegt.
data merge storage lebenspunkte-system:v1daten {EigLebP.1Leiste:[],EigLebP.1Herz:""}

# Den Spielern in einem Umkreis von 15 Blöcken werden Spawn-Eier gegeben. Mit denen lassen sich Tiere spawnen die ihre Lebensleiste als Namen tragen werden.
give @a[distance=..15] minecraft:chicken_spawn_egg[minecraft:entity_data={CustomNameVisible:true,DeathLootTable:"minecraft:empty",Tags:["EtiLebP.1Alle","EtiLebP.1Leben"],id:"minecraft:chicken"},minecraft:lore=['"Eine Kreatur mit"','"Lebenspunkten"'],minecraft:custom_data={EigLebP.1Alle:true}]
give @a[distance=..15] minecraft:cow_spawn_egg[minecraft:entity_data={CustomNameVisible:true,DeathLootTable:"minecraft:empty",Tags:["EtiLebP.1Alle","EtiLebP.1Leben"],id:"minecraft:cow"},minecraft:lore=['"Eine Kreatur mit"','"Lebenspunkten"'],minecraft:custom_data={EigLebP.1Alle:true}]
give @a[distance=..15] minecraft:pig_spawn_egg[minecraft:entity_data={CustomNameVisible:true,DeathLootTable:"minecraft:empty",Tags:["EtiLebP.1Alle","EtiLebP.1Leben"],id:"minecraft:pig"},minecraft:lore=['"Eine Kreatur mit"','"Lebenspunkten"'],minecraft:custom_data={EigLebP.1Alle:true}]
give @a[distance=..15] minecraft:sheep_spawn_egg[minecraft:entity_data={CustomNameVisible:true,DeathLootTable:"minecraft:empty",Tags:["EtiLebP.1Alle","EtiLebP.1Leben"],id:"minecraft:sheep"},minecraft:lore=['"Eine Kreatur mit"','"Lebenspunkten"'],minecraft:custom_data={EigLebP.1Alle:true}]
give @a[distance=..15] minecraft:rabbit_spawn_egg[minecraft:entity_data={CustomNameVisible:true,DeathLootTable:"minecraft:empty",Tags:["EtiLebP.1Alle","EtiLebP.1Leben"],id:"minecraft:rabbit"},minecraft:lore=['"Eine Kreatur mit"','"Lebenspunkten"'],minecraft:custom_data={EigLebP.1Alle:true}]
