# at the marker of a mined block, it knows the item that the block dropped: is it in the tag #minecraft:logs?
summon minecraft:armor_stand ~ ~ ~ {Silent:1b,Invulnerable:1b,Marker:1b,Invisible:1b,Tags:["timber_item_check"]}
data modify entity @e[type=minecraft:armor_stand,tag=timber_item_check,distance=...1,sort=arbitrary,limit=1] equipment.mainhand set from entity @e[type=minecraft:marker,tag=timber_tree,distance=...1,sort=arbitrary,limit=1] data.item
scoreboard players set y timber 0
scoreboard players set root_walk timber 0
# roots only hang on mangroves, other trees don't look for them
execute if entity @e[type=minecraft:marker,tag=timber_tree,distance=...1,nbt={data:{item:{id:"minecraft:mangrove_log"}}}] run scoreboard players set mangrove timber 1
execute if entity @e[type=minecraft:armor_stand,tag=timber_item_check,distance=...1,sort=arbitrary,limit=1,predicate=timber:item/log] unless items entity @e[type=minecraft:armor_stand,tag=timber_item_check,distance=...1,limit=1] weapon.mainhand #timber:placed_logs run function timber:algorithm/tree/mined_log
execute if score start_chop_on_root timber matches 1.. if entity @e[type=minecraft:armor_stand,tag=timber_item_check,distance=...1,sort=arbitrary,limit=1,predicate=timber:item/root] run function timber:algorithm/tree/roots/chop_start
kill @e[type=minecraft:armor_stand,tag=timber_item_check,distance=...1,sort=arbitrary,limit=1]
