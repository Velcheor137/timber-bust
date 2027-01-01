scoreboard players add leaf_search_steps timber_bench 1
execute as @a[tag=timber_chopper,limit=1] run function #timber:api/break_leaf
# "Leaves Drop as Blocks": the loot of the leaves is the one of shears
scoreboard players operation shears timber = leaf_blocks timber
function timber:algorithm/tree/fell/break
scoreboard players set shears timber 0
