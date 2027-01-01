#> With leaf_blocks and drop_loot on the leaf blocks go into the inventory
# @environment timber_test:leaf_blocks_loot
# @template timber_test:arena
# @timeout 200
# @skyaccess true

function timber_test:platform
scoreboard objectives add timber_test dummy
function timber_test:small_tree {x:20,z:20,w:19,e:21,n:19,s:21}
function timber_test:player {name:"leaf_loot_t",axe:"minecraft:iron_axe"}
tp @e[type=minecraft:player,name=leaf_loot_t,limit=1] ~19.5 ~ ~16.5
function timber_test:mine {name:"leaf_loot_t"}

# wait until the datapack is done
# (await doesn't work inside a called function, so this block is repeated in every test)
await not block ~20 ~0 ~20 #minecraft:logs
await delay 5t
await not entity @e[type=minecraft:marker,dx=39,dy=39,dz=39]

execute store result score #leaves_loot timber_test run clear @e[type=minecraft:player,name=leaf_loot_t,limit=1] minecraft:oak_leaves 0
assert score #leaves_loot timber_test matches 25
