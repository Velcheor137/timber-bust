#> A sneaking player only mines one log of a forest
# @environment timber_test:big_forest
# @template timber_test:arena
# @timeout 400
# @skyaccess true

function timber_test:platform
function timber_test:forest
function timber_test:count_logs {test:"not_chopped_forest_when_sneaking"}
function timber_test:player {name:"sneak_big_t",axe:"minecraft:iron_axe"}
dummy sneak_big_t sneak true
await entity @e[type=minecraft:player,name=sneak_big_t,predicate=timber:sneaking]
dummy sneak_big_t mine ~20 ~ ~21

# wait until the datapack is done
# (await doesn't work inside a called function, so this block is repeated in every test)
await not block ~20 ~0 ~21 #minecraft:logs
await delay 5t
await not entity @e[type=minecraft:marker,dx=39,dy=39,dz=39]

function timber_test:assert_only_mined_gone {test:"not_chopped_forest_when_sneaking"}
