#> Only the wood that was mined is chopped: a small shed of spruce logs that touches the oak stays
# @environment timber_test:group_4
# @template timber_test:arena
# @timeout 200
# @skyaccess true

function timber_test:platform
function timber_test:small_tree {x:20,z:20,w:19,e:21,n:19,s:21}
fill ~21 ~0 ~19 ~23 ~2 ~21 minecraft:spruce_log
function timber_test:player {name:"shed_t",axe:"minecraft:iron_axe"}
function timber_test:mine {name:"shed_t"}

# wait until the datapack is done
# (await doesn't work inside a called function, so this block is repeated in every test)
await not block ~20 ~0 ~20 #minecraft:logs
await delay 5t
await not entity @e[type=minecraft:marker,dx=39,dy=39,dz=39]

assert block ~20 ~5 ~20 minecraft:air
function timber_test:assert_logs_left {n:27}
