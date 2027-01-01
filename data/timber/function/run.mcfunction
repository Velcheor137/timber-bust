# one tree at a time
execute if score job timber matches 1.. run return run function timber:job/wait

# search last broken item (place of tree) and set a marker  (limit=1 removed, because carpet on log breaks this)
execute at @e[type=minecraft:item,distance=..7,nbt={Age:0s}] summon minecraft:marker run function timber:job/mark_item
function timber:run_tree
