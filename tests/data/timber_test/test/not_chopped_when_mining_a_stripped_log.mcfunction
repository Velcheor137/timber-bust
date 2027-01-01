#> Mining a stripped log in front of a tree chops neither the wall nor the tree
# @environment timber_test:group_3
# @template timber_test:arena
# @timeout 200
# @skyaccess true

function timber_test:platform
function timber_test:small_tree {x:20,z:20,w:19,e:21,n:19,s:21}
fill ~21 ~0 ~18 ~21 ~2 ~22 minecraft:stripped_oak_log
function timber_test:count_logs {test:"not_chopped_when_mining_a_stripped_log"}
function timber_test:player {name:"mine_strip_t",axe:"minecraft:iron_axe"}
dummy mine_strip_t mine ~21 ~1 ~20

# wait until the datapack is done
# (await doesn't work inside a called function, so this block is repeated in every test)
await not block ~21 ~1 ~20 #minecraft:logs
await delay 5t
await not entity @e[type=minecraft:marker,dx=39,dy=39,dz=39]

function timber_test:assert_only_mined_gone {test:"not_chopped_when_mining_a_stripped_log"}
