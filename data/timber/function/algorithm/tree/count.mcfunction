# one more log or root: tree size, wear of the axe and the limits. scan_stop ends the search, what was found until then still gets chopped
scoreboard players add tree_size timber 1
function timber:tool/durability_count
execute if score stop_chopping timber matches 1.. unless score unbreakable timber matches 1 unless score durability timber <= axe_max timber run scoreboard players set scan_stop timber 1
execute if score tree_size timber >= max_tree_size timber run scoreboard players set scan_stop timber 1
