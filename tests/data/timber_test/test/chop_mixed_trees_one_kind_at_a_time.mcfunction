#> Two trees of different kinds that grew together: the first hit takes the oak, the second one the birch
# @environment timber_test:group_4
# @template timber_test:arena
# @timeout 200
# @skyaccess true

function timber_test:platform
function timber_test:small_tree {x:20,z:20,w:19,e:21,n:19,s:21}
fill ~21 ~3 ~19 ~22 ~5 ~21 minecraft:birch_leaves[distance=1,persistent=false]
fill ~21 ~0 ~20 ~21 ~5 ~20 minecraft:birch_log
function timber_test:player {name:"mixed_t",axe:"minecraft:iron_axe"}
function timber_test:mine {name:"mixed_t"}

# wait until the datapack is done
# (await doesn't work inside a called function, so this block is repeated in every test)
await not block ~20 ~0 ~20 #minecraft:logs
await delay 5t
await not entity @e[type=minecraft:marker,dx=39,dy=39,dz=39]

assert block ~20 ~5 ~20 minecraft:air
execute store result score #birch timber_test run clone ~21 ~0 ~20 ~21 ~5 ~20 ~0 ~30 ~0 filtered minecraft:birch_log
fill ~0 ~30 ~0 ~0 ~35 ~0 minecraft:air
assert score #birch timber_test matches 6
dummy mixed_t mine ~21 ~0 ~20

# wait until the datapack is done
# (await doesn't work inside a called function, so this block is repeated in every test)
await not block ~21 ~0 ~20 #minecraft:logs
await delay 5t
await not entity @e[type=minecraft:marker,dx=39,dy=39,dz=39]

function timber_test:assert_logs_left {n:0}
