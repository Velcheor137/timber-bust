# Another tree is still being chopped. The place has to be marked now, the dropped item is only recognizable in this tick. job/next goes on with it.
execute unless score @s timber_wait matches 1.. store result score @s timber_wait run scoreboard players add tickets timber 1
scoreboard players operation #ticket timber = @s timber_wait
function timber:job/tool_now
execute at @e[type=minecraft:item,distance=..7,nbt={Age:0s}] summon minecraft:marker run function timber:job/mark_wait
