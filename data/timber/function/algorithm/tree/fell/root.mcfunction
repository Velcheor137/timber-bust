kill @s
execute unless block ~ ~ ~ minecraft:mangrove_roots run return 0
execute as @a[tag=timber_chopper,limit=1] run function #timber:api/break_root
function timber:algorithm/tree/fell/break
