execute if score job timber matches 2 run return run function timber:algorithm/tree/fell/tick
# still searching: nothing is chopped yet. Without the player the tree just stays.
execute unless entity @a[tag=timber_chopper,limit=1] run return run function timber:job/end
execute as @a[tag=timber_chopper,limit=1] at @s run function timber:job/tick_scan
