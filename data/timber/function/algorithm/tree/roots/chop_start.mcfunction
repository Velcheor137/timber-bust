# the mined block is a root: walk up to the trunk
scoreboard players set mangrove timber 1
data modify storage timber:job wood.log set value "minecraft:mangrove_log"
scoreboard players set root_walk timber 1
function timber:algorithm/tree/roots/root
