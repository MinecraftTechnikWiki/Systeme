# Ein 3 * 3 Bereich wird geerntet, wenn sich vor Ort die Ackerpflanzen befinden.
execute if block ~1 ~ ~ #minecraft:crops run setblock ~1 ~ ~ minecraft:air destroy
execute if block ~ ~ ~ #minecraft:crops run setblock ~ ~ ~ minecraft:air destroy
execute if block ~-1 ~ ~ #minecraft:crops run setblock ~-1 ~ ~ minecraft:air destroy

execute if block ~1 ~ ~1 #minecraft:crops run setblock ~1 ~ ~1 minecraft:air destroy
execute if block ~ ~ ~1 #minecraft:crops run setblock ~ ~ ~1 minecraft:air destroy
execute if block ~-1 ~ ~1 #minecraft:crops run setblock ~-1 ~ ~1 minecraft:air destroy

execute if block ~1 ~ ~-1 #minecraft:crops run setblock ~1 ~ ~-1 minecraft:air destroy
execute if block ~ ~ ~-1 #minecraft:crops run setblock ~ ~ ~-1 minecraft:air destroy
execute if block ~-1 ~ ~-1 #minecraft:crops run setblock ~-1 ~ ~-1 minecraft:air destroy
