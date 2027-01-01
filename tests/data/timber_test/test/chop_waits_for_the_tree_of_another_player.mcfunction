#> Two players chop at the same time: the second tree falls after the first one
# @environment timber_test:big_forest
# @template timber_test:arena
# @timeout 400
# @skyaccess true

function timber_test:platform
function timber_test:forest
function timber_test:small_tree {x:20,z:8,w:19,e:21,n:7,s:9}
function timber_test:player {name:"queue_a_t",axe:"minecraft:netherite_axe"}
function timber_test:player {name:"queue_b_t",axe:"minecraft:iron_axe"}
tp @e[type=minecraft:player,name=queue_b_t,limit=1] ~19.5 ~ ~10.5
dummy queue_a_t mine ~20 ~ ~21
dummy queue_b_t mine ~20 ~ ~8

# wait until the datapack is done
# (await doesn't work inside a called function, so this block is repeated in every test)
await not block ~20 ~0 ~8 #minecraft:logs
await delay 5t
await not entity @e[type=minecraft:marker,dx=39,dy=39,dz=39]

function timber_test:assert_logs_left {n:0}
