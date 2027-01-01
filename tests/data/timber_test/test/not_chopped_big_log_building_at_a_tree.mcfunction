#> More than 555 logs with only the leaves of one natural tree are a building
# @environment timber_test:big_forest
# @template timber_test:arena
# @timeout 400
# @skyaccess true

function timber_test:platform
function timber_test:small_tree {x:20,z:20,w:19,e:21,n:19,s:21}
fill ~21 ~0 ~15 ~30 ~6 ~24 minecraft:oak_log
function timber_test:count_logs {test:"not_chopped_big_log_building_at_a_tree"}
function timber_test:player {name:"building_t",axe:"minecraft:iron_axe"}
function timber_test:mine {name:"building_t"}

# wait until the datapack is done
# (await doesn't work inside a called function, so this block is repeated in every test)
await not block ~20 ~0 ~20 #minecraft:logs
await delay 5t
await not entity @e[type=minecraft:marker,dx=39,dy=39,dz=39]

function timber_test:assert_only_mined_gone {test:"not_chopped_big_log_building_at_a_tree"}
