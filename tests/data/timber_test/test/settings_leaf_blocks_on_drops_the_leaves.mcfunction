#> With leaf_blocks on all leaves of the tree drop as leaf blocks
# @environment timber_test:leaf_blocks_on
# @template timber_test:arena
# @timeout 200
# @skyaccess true

function timber_test:platform
scoreboard objectives add timber_test dummy
function timber_test:small_tree {x:20,z:20,w:19,e:21,n:19,s:21}
function timber_test:player {name:"leaf_blk_t",axe:"minecraft:iron_axe"}
tp @e[type=minecraft:player,name=leaf_blk_t,limit=1] ~19.5 ~ ~16.5
function timber_test:mine {name:"leaf_blk_t"}

# wait until the datapack is done
# (await doesn't work inside a called function, so this block is repeated in every test)
await not block ~20 ~0 ~20 #minecraft:logs
await delay 5t
await not entity @e[type=minecraft:marker,dx=39,dy=39,dz=39]

scoreboard players set #leaves_on timber_test 0
execute as @e[type=minecraft:item,dx=39,dy=39,dz=39,nbt={Item:{id:"minecraft:oak_leaves"}}] store result score @s timber_test run data get entity @s Item.count
execute as @e[type=minecraft:item,dx=39,dy=39,dz=39,nbt={Item:{id:"minecraft:oak_leaves"}}] run scoreboard players operation #leaves_on timber_test += @s timber_test
assert score #leaves_on timber_test matches 25
function timber_test:assert_logs_left {n:0}
