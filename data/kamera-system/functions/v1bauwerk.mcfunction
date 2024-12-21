# Es wird geprüft ob der Rüstungsständer in Richtung der Himmelsrichtungen die in Richtung des Äquators liegen schaut und dann bekommt der Rüstungsständer ein Etikett.
execute if entity @s[y_rotation=-135..135] unless entity @s[y_rotation=-45..45] run tag @s add EtiKamS.1Aequator

# Die Holztreppen werden entsprechend der Richtung des Rüstungsständers platziert.
execute if entity @s[tag=EtiKamS.1Aequator] run setblock ~ ~ ~-1 minecraft:oak_stairs[half=top,facing=north] replace
execute if entity @s[tag=EtiKamS.1Aequator] run setblock ~ ~ ~1 minecraft:oak_stairs[half=top,facing=south] replace

execute if entity @s[tag=!EtiKamS.1Aequator] run setblock ~-1 ~ ~ minecraft:oak_stairs[half=top,facing=west] replace
execute if entity @s[tag=!EtiKamS.1Aequator] run setblock ~1 ~ ~ minecraft:oak_stairs[half=top,facing=east] replace

# In der Mitte des Tischs, wird eine Holzstufe gebaut.
setblock ~ ~ ~ minecraft:oak_slab[type=top] replace

# Der Rüstungsständer bekommt in seinen Kopfslot einen Spielerkopf mit der Textur eines Monitors.
item replace entity @s armor.head with minecraft:player_head[minecraft:custom_name='{"text":"Monitor"}',minecraft:profile={properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvOTg0MmRjM2I5MTdiMWE3OTZjMzAzZTE1MTA1NDc0YThlMzE1ZGU3OTgyYjZjYTU0ZmVhZmI1YTRkMTNkNGU5NSJ9fX0="}]}]

# Damit der Spieler die Kameras ansteuern kann, bekommt er einen Stock, den er dazu auswählen muss.
give @p[distance=..5] minecraft:stick[minecraft:lore=['"Wähle den Stock aus"','"um die Sicht der Kameras"','"zu übernehmen."'],minecraft:custom_name='{"text":"Kamera-Sicht","color":"dark_purple","bold":true}',minecraft:custom_data={EigKamS.1Alle:true,EigKamS.1Monitor:true},minecraft:enchantment_glint_override=true]

# Der Monitor wird noch etwas nach unten teleportiert und blickt dabei zum Spieler.
teleport @s ~ ~-0.4 ~ facing entity @p

# Etiketten werden entfernt und gegeben.
tag @s remove EtiKamS.1Bauwerk
tag @s add EtiKamS.1Monitor
