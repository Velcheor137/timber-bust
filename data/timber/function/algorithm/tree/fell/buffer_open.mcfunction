# At the place of the mined block. The loot of a big tree is collected in a barrel, so that it ends up as some stacks and not as hundreds of items.
# The barrel only exists inside of this tick, nobody gets to see it.
execute unless block ~ ~ ~ #minecraft:air run return 0
setblock ~ ~ ~ minecraft:barrel
data modify storage timber:job buffer set value {}
execute store result storage timber:job buffer.x int 1 run data get entity @e[type=minecraft:marker,tag=timber_tree,tag=!timber_slow_chop,sort=nearest,limit=1] Pos[0]
execute store result storage timber:job buffer.y int 1 run data get entity @e[type=minecraft:marker,tag=timber_tree,tag=!timber_slow_chop,sort=nearest,limit=1] Pos[1]
execute store result storage timber:job buffer.z int 1 run data get entity @e[type=minecraft:marker,tag=timber_tree,tag=!timber_slow_chop,sort=nearest,limit=1] Pos[2]
scoreboard players set buffer timber 1
