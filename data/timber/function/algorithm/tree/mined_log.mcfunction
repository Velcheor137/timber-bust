# at the marker of a mined log. The kind of wood is the one of the first mined log, should there be more than one (a player who had to wait)
execute unless data storage timber:job wood run data modify storage timber:job wood.log set from entity @e[type=minecraft:marker,tag=timber_tree,distance=...1,sort=arbitrary,limit=1] data.item.id
data modify storage timber:job mined set from entity @e[type=minecraft:marker,tag=timber_tree,distance=...1,sort=arbitrary,limit=1] data.item.id
execute store success score #other_wood timber run data modify storage timber:job mined set from storage timber:job wood.log
execute if score #other_wood timber matches 0 run function timber:algorithm/tree/new_log
