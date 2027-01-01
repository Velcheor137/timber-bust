# the mined block itself is gone already, its leaves are not
execute if block ~ ~ ~ #minecraft:logs as @a[tag=timber_chopper,limit=1] run function #timber:api/break_log
execute if block ~ ~ ~ #minecraft:logs run function timber:algorithm/tree/fell/break
execute if score destroy_leaves timber matches 1.. run function timber:algorithm/tree/fell/from/0
kill @s
