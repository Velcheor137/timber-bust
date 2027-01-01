#> Of a tree that is only connected by its crown the trunk goes down to the height of the mined block, like the one that was mined
# @environment timber_test:group_1
# @template timber_test:arena
# @timeout 200
# @skyaccess true

function timber_test:platform
function timber_test:small_tree {x:20,z:21,w:19,e:21,n:20,s:22}
function timber_test:small_tree {x:23,z:21,w:22,e:24,n:20,s:22}
fill ~20 ~5 ~21 ~23 ~5 ~21 minecraft:oak_log
function timber_test:player {name:"neighbor_t",axe:"minecraft:iron_axe"}
dummy neighbor_t mine ~20 ~1 ~21

# wait until the datapack is done
# (await doesn't work inside a called function, so this block is repeated in every test)
await not block ~20 ~1 ~21 #minecraft:logs
await delay 5t
await not entity @e[type=minecraft:marker,dx=39,dy=39,dz=39]

# only the two lowest logs are left
assert block ~20 ~ ~21 minecraft:oak_log
assert block ~23 ~ ~21 minecraft:oak_log
function timber_test:assert_logs_left {n:2}
