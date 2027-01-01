#> Stripped logs and wood never grow: what a player built from them stays when the tree next to it is chopped
# @environment timber_test:group_3
# @template timber_test:arena
# @timeout 200
# @skyaccess true

function timber_test:platform
function timber_test:small_tree {x:20,z:20,w:19,e:21,n:19,s:21}
fill ~21 ~0 ~18 ~21 ~2 ~22 minecraft:stripped_oak_log
fill ~19 ~0 ~18 ~19 ~2 ~19 minecraft:oak_wood
fill ~20 ~0 ~21 ~20 ~2 ~21 minecraft:stripped_oak_wood
function timber_test:player {name:"stripped_t",axe:"minecraft:iron_axe"}
function timber_test:mine {name:"stripped_t"}

# wait until the datapack is done
# (await doesn't work inside a called function, so this block is repeated in every test)
await not block ~20 ~0 ~20 #minecraft:logs
await delay 5t
await not entity @e[type=minecraft:marker,dx=39,dy=39,dz=39]

assert block ~20 ~5 ~20 minecraft:air
function timber_test:assert_logs_left {n:24}
