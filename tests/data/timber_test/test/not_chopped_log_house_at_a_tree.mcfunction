#> A house of logs that touches a natural tree: mining a log of the house keeps the house and the tree
# @environment timber_test:group_2
# @template timber_test:arena
# @timeout 200
# @skyaccess true

function timber_test:platform
function timber_test:small_tree {x:20,z:20,w:19,e:21,n:19,s:21}
fill ~21 ~0 ~18 ~25 ~3 ~22 minecraft:oak_log hollow
function timber_test:count_logs {test:"not_chopped_log_house_at_a_tree"}
function timber_test:player {name:"house_wall_t",axe:"minecraft:iron_axe"}
dummy house_wall_t mine ~25 ~1 ~18

# wait until the datapack is done
# (await doesn't work inside a called function, so this block is repeated in every test)
await not block ~25 ~1 ~18 #minecraft:logs
await delay 5t
await not entity @e[type=minecraft:marker,dx=39,dy=39,dz=39]

function timber_test:assert_only_mined_gone {test:"not_chopped_log_house_at_a_tree"}
