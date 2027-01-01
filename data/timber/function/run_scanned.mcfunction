# as the player, the whole tree is found
# too few leaves right at the trunk (small mangroves): count the leaves 2 blocks away from it too
execute if score leaves_found timber < min_leaves_found timber if score tree_size timber matches 1..200 at @e[type=minecraft:marker,tag=timber_log,tag=!timber_destroy] run function timber:algorithm/tree/find_leaves_2
# if tree is valid
execute if score leaves_found timber >= min_leaves_found timber unless score tree_size timber matches 0 run scoreboard players set tree_type timber 1
# A few natural leaves are enough for a small tree, but many logs with only a few leaves can be a building next to a tree
execute if score tree_type timber matches 1 if score tree_size timber matches 50.. run function timber:algorithm/tree/check_building

# fungi (only if not tree already)
execute if score tree_type timber matches 0 if score chop_fungi timber matches 1.. run function timber:run_fungi

# if tree or fungi is valid (tree = 1 | fungus = 2)
# (the rest of a big tree is felled in the next ticks, the markers are still needed then)
execute if score tree_type timber matches 1 unless score slow_chop timber matches 1.. run return run function timber:algorithm/tree/fell/start
execute if score tree_type timber matches 1 if score slow_chop timber matches 1.. run function timber:validated
execute if score tree_type timber matches 2 if score tree_size timber <= max_fungus_size timber run function timber:validated

function timber:job/end
