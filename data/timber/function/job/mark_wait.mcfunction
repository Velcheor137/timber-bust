function timber:job/mark_item
tag @s remove timber_tree
tag @s add timber_wait
scoreboard players operation @s timber_wait = #ticket timber
scoreboard players operation @s timber = axe_max timber
data modify entity @s data.tool set from storage timber:job tool_now
