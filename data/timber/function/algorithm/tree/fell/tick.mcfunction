# the chopper left: the loot falls on the ground
execute unless entity @a[tag=timber_chopper,limit=1] run scoreboard players set inventory timber 36
# what already lies on the ground stays there, see break_visible
tag @e[type=minecraft:item] add timber_keep
execute if score effects timber < budget timber unless score drop_loot timber matches 1.. at @e[type=minecraft:marker,tag=timber_tree,tag=!timber_slow_chop,limit=1] run function timber:algorithm/tree/fell/buffer_open
function timber:algorithm/tree/fell/next
execute if score buffer timber matches 1 at @e[type=minecraft:marker,tag=timber_tree,tag=!timber_slow_chop,limit=1] run function timber:algorithm/tree/fell/buffer_close
# the new items that are left are the drops of the blocks that hung on the tree, with "Drop Loot into Inventory" they go to the player
execute if score drop_loot timber matches 1.. unless score inventory timber matches 36.. run tp @e[type=minecraft:item,tag=!timber_keep] @a[tag=timber_chopper,limit=1]
tag @e[type=minecraft:item] remove timber_keep
execute if score stopsound timber matches 1.. at @e[type=minecraft:marker,tag=timber_tree,tag=!timber_slow_chop,limit=1] as @a[distance=..20,tag=!global.ignore.gui] run function timber:utils/stopsound
execute unless entity @e[type=minecraft:marker,tag=timber_log,tag=!timber_destroy,limit=1] unless entity @e[type=minecraft:marker,tag=timber_root,tag=!timber_destroy,limit=1] run function timber:job/end
