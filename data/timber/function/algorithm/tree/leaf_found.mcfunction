# leaf_faces: how many sides of the logs touch leaves, leaves_found: different leaves, only counted up to the minimum
scoreboard players add leaf_faces timber 1
execute if score leaves_found timber < min_leaves_found timber unless entity @e[type=minecraft:marker,tag=timber_leaves_found,distance=...1,limit=1] run function timber:algorithm/tree/leaf_mark
