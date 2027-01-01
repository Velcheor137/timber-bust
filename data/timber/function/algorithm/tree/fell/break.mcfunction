scoreboard players remove budget timber 1
execute if score effects timber matches 1.. run return run function timber:algorithm/tree/fell/break_visible
# minecraft:block_drops stays on: blocks that hang on the tree (cocoa, torches, lanterns, ...) break with it and drop like in vanilla
execute if score buffer timber matches 1 run function timber:algorithm/tree/fell/loot_buffer with storage timber:job buffer
execute unless score buffer timber matches 1 run function timber:algorithm/tree/fell/loot
setblock ~ ~ ~ minecraft:air
