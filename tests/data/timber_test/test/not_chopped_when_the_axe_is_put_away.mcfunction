#> Switching to another item while a big tree is still searched cancels the chop
# @environment timber_test:big_forest
# @template timber_test:arena
# @timeout 400
# @skyaccess true

function timber_test:platform
function timber_test:forest
function timber_test:count_logs {test:"not_chopped_when_the_axe_is_put_away"}
function timber_test:player {name:"switch_t",axe:"minecraft:netherite_axe"}
dummy switch_t mine ~20 ~ ~21
await not block ~20 ~ ~21 #minecraft:logs
await entity @e[type=minecraft:marker,tag=timber_new,dx=39,dy=39,dz=39]
item replace entity @e[type=minecraft:player,name=switch_t,limit=1] weapon.mainhand with minecraft:stick

# wait until the datapack is done
# (await doesn't work inside a called function, so this block is repeated in every test)
await not block ~20 ~0 ~21 #minecraft:logs
await delay 5t
await not entity @e[type=minecraft:marker,dx=39,dy=39,dz=39]

function timber_test:assert_only_mined_gone {test:"not_chopped_when_the_axe_is_put_away"}
