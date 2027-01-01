# as a new marker at a dropped item: remembers which item it was (the item may be gone when the tree gets its turn)
tag @s add timber_tree
tag @s add global.ignore
data modify entity @s data.item set from entity @e[type=minecraft:item,distance=...1,sort=nearest,limit=1,nbt={Age:0s}] Item
