# Wenn man den Befehl Artikel einträgt, erhält man den Wert 1 und erhält eine Nachricht mit Link zu dem Technik-Wiki-Artikel.
execute as @a[tag=EtiBefS.2Schreiben] if items entity @s hotbar.4 minecraft:writable_book[minecraft:writable_book_content={pages:[{raw:"Artikel"} ] } ] run scoreboard players set @s PZBefS.2Befehl 1
execute as @a[tag=EtiBefS.2Schreiben] if items entity @s hotbar.4 minecraft:writable_book[minecraft:writable_book_content={pages:[{raw:"al"} ] } ] run scoreboard players set @s PZBefS.2Befehl 1
tellraw @a[tag=EtiBefS.2Schreiben,scores={PZBefS.2Befehl=1}] ["Befehle-System.2: ",{"text":"Zum Technik-Wiki-Artikel: ","color":"green"},{"text":"Klick Mich!","color":"yellow","hoverEvent":{"action":"show_text","contents":"Klick mich!"},"clickEvent":{"action":"open_url","value":"https://de.minecraft.wiki/w/Technik:Befehle-System_(Befehle)"} }]

# Wenn man den Befehl Excalibur einträgt, erhält man den Wert 2 und man erhält ein Diamantschwert mit der Schärfe-Verzauberung mit der Stufe 255.
execute as @a[tag=EtiBefS.2Schreiben] if items entity @s hotbar.4 minecraft:writable_book[minecraft:writable_book_content={pages:[{raw:"Excalibur"} ] } ] run scoreboard players set @s PZBefS.2Befehl 2
execute as @a[tag=EtiBefS.2Schreiben] if items entity @s hotbar.4 minecraft:writable_book[minecraft:writable_book_content={pages:[{raw:"er"} ] } ] run scoreboard players set @s PZBefS.2Befehl 2
give @a[tag=EtiBefS.2Schreiben,scores={PZBefS.2Befehl=2}] minecraft:diamond_sword[minecraft:enchantments={levels:{"minecraft:sharpness":255} },minecraft:custom_name='{"text":"Excalibur","color":"gold"}',minecraft:custom_data={EigBefS.2Alle:true}]

# Wenn man den Befehl Zaubertrank einträgt, erhält man einen Trank mit den Effekten Resistenz, Stärke, Glück, Feuerschutz, Unterwasseratmung, Eile und Absorption.
execute as @a[tag=EtiBefS.2Schreiben] if items entity @s hotbar.4 minecraft:writable_book[minecraft:writable_book_content={pages:[{raw:"Zaubertrank"} ] } ] run scoreboard players set @s PZBefS.2Befehl 3
execute as @a[tag=EtiBefS.2Schreiben] if items entity @s hotbar.4 minecraft:writable_book[minecraft:writable_book_content={pages:[{raw:"zk"} ] } ] run scoreboard players set @s PZBefS.2Befehl 3
give @a[tag=EtiBefS.2Schreiben,scores={PZBefS.2Befehl=3}] minecraft:potion[minecraft:custom_name='{"color":"gold","text":"Zaubertrank"}',minecraft:custom_data={EigBefS.2Alle:true},minecraft:potion_contents={custom_color:16113920,custom_effects:[{id:"minecraft:haste",amplifier:0,ambient:true,duration:2000,show_particles:true},{id:"minecraft:strength",amplifier:0,ambient:true,duration:2000,show_particles:true},{id:"minecraft:resistance",ambient:true,amplifier:0,ambient:true,duration:2000,show_particles:true},{id:"minecraft:fire_resistance",amplifier:0,ambient:true,duration:2000,show_particles:true},{id:"minecraft:water_breathing",amplifier:0,ambient:true,duration:2000,show_particles:true},{id:"minecraft:absorption",amplifier:5,ambient:true,duration:2000,show_particles:true},{id:"minecraft:luck",amplifier:0,ambient:true,duration:2000,show_particles:true}]}] 1

# Jeder der einen Befehl eintragen kann (Etikett), wird überprüft ob er etwas eingetragen hat, falls er es getan hat wird das Buch ersetzt, sodass es wieder leer ist.
item replace entity @a[tag=EtiBefS.2Schreiben,scores={PZBefS.2Befehl=1..}] hotbar.4 with minecraft:air
tag @a[tag=EtiBefS.2Schreiben,scores={PZBefS.2Befehl=1..}] remove EtiBefS.2Schreiben
item replace entity @a[tag=!EtiBefS.2Schreiben] hotbar.4 with minecraft:writable_book[minecraft:lore=['"Tippe hier Befehle ein"'],minecraft:custom_name='{"text":"Befehlsbuch"}',minecraft:writable_book_content={pages:[{raw:""}]},minecraft:custom_data={EigBefS.2Alle:true}]
scoreboard players set @a[tag=!EtiBefS.2Schreiben] PZBefS.2Befehl 0
execute as @a[tag=!EtiBefS.2Schreiben] if items entity @s hotbar.4 minecraft:writable_book[minecraft:writable_book_content={pages:[{raw:""} ] }] run tag @s add EtiBefS.2Schreiben
execute as @a[scores={PZBefS.2Befehl=1..}] at @s run playsound minecraft:entity.player.levelup voice @s ~ ~ ~ 0.2 2
