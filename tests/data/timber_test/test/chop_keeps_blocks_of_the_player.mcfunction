#> Blocks that a player placed at a tree (planks, fence, glass, a filled chest, placed leaves) stay when it is chopped
# @environment timber_test:group_4
# @template timber_test:arena
# @timeout 200
# @skyaccess true

function timber_test:platform
function timber_test:small_tree {x:20,z:20,w:19,e:21,n:19,s:21}
setblock ~21 ~0 ~20 minecraft:oak_planks
setblock ~21 ~1 ~20 minecraft:oak_fence
setblock ~20 ~0 ~21 minecraft:chest{Items:[{Slot:0b,id:"minecraft:diamond",count:5}]}
setblock ~20 ~2 ~21 minecraft:glass
setblock ~20 ~2 ~19 minecraft:oak_leaves[persistent=true]
setblock ~21 ~4 ~20 minecraft:oak_leaves[persistent=true]
setblock ~20 ~7 ~20 minecraft:oak_leaves[persistent=true]
function timber_test:player {name:"blocks_t",axe:"minecraft:iron_axe"}
function timber_test:mine {name:"blocks_t"}

# wait until the datapack is done
# (await doesn't work inside a called function, so this block is repeated in every test)
await not block ~20 ~0 ~20 #minecraft:logs
await delay 5t
await not entity @e[type=minecraft:marker,dx=39,dy=39,dz=39]

assert block ~20 ~5 ~20 minecraft:air
assert block ~19 ~4 ~20 minecraft:air
assert block ~21 ~0 ~20 minecraft:oak_planks
assert block ~21 ~1 ~20 minecraft:oak_fence
assert block ~20 ~2 ~21 minecraft:glass
assert block ~20 ~2 ~19 minecraft:oak_leaves[persistent=true]
assert block ~21 ~4 ~20 minecraft:oak_leaves[persistent=true]
assert block ~20 ~7 ~20 minecraft:oak_leaves[persistent=true]
execute store result score #chest timber_test run data get block ~20 ~0 ~21 Items[0].count
assert score #chest timber_test matches 5
