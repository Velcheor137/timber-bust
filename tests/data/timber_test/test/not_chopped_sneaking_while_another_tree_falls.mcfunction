#> Sneaking also counts while the tree of another player is still being chopped, even if the player stands up right after
# @environment timber_test:big_forest
# @template timber_test:arena
# @timeout 400
# @skyaccess true

function timber_test:platform
function timber_test:forest
function timber_test:small_tree {x:20,z:8,w:19,e:21,n:7,s:9}
function timber_test:player {name:"sneak_a_t",axe:"minecraft:netherite_axe"}
function timber_test:player {name:"sneak_b_t",axe:"minecraft:iron_axe"}
tp @e[type=minecraft:player,name=sneak_b_t,limit=1] ~19.5 ~ ~10.5
dummy sneak_b_t sneak true
await entity @e[type=minecraft:player,name=sneak_b_t,predicate=timber:sneaking]
dummy sneak_a_t mine ~20 ~ ~21
await not block ~20 ~ ~21 #minecraft:logs
dummy sneak_b_t mine ~20 ~ ~8
await delay 2t
dummy sneak_b_t sneak false

# wait until the datapack is done
# (await doesn't work inside a called function, so this block is repeated in every test)
await not block ~20 ~0 ~8 #minecraft:logs
await delay 5t
await not entity @e[type=minecraft:marker,dx=39,dy=39,dz=39]

assert block ~20 ~1 ~21 minecraft:air
function timber_test:assert_logs_left {n:5}
