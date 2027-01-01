tag @s remove timber_wait
tag @s add timber_tree
scoreboard players operation axe_max timber = @s timber
data modify storage timber:job tool set from entity @s data.tool
