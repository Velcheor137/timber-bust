scoreboard players add leaf_search_steps timber_bench 1
execute as @a[tag=timber_chopper,limit=1] run function #timber:api/break_leaf
function timber:algorithm/tree/fell/break
