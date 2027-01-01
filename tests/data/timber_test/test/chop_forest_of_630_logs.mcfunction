#> Trees that grew together to more than 555 logs (the old limit) are chopped completely, and every log drops once
# @environment timber_test:big_forest
# @template timber_test:arena
# @timeout 400
# @skyaccess true

function timber_test:platform
function timber_test:forest
function timber_test:count_logs {test:"chop_forest_of_630_logs"}
function timber_test:count_d7 {test:"chop_forest_of_630_logs"}
function timber_test:player {name:"forest_t",axe:"minecraft:netherite_axe"}
# not so near that the dummy picks up drops
tp @e[type=minecraft:player,name=forest_t,limit=1] ~19.5 ~ ~16.5
dummy forest_t mine ~20 ~ ~21

# wait until the datapack is done
# (await doesn't work inside a called function, so this block is repeated in every test)
await not block ~20 ~0 ~21 #minecraft:logs
await delay 5t
await not entity @e[type=minecraft:marker,dx=39,dy=39,dz=39]

scoreboard players set #forest timber_test 0
execute as @e[type=minecraft:item,dx=39,dy=39,dz=39,nbt={Item:{id:"minecraft:oak_log"}}] store result score @s timber_test run data get entity @s Item.count
execute as @e[type=minecraft:item,dx=39,dy=39,dz=39,nbt={Item:{id:"minecraft:oak_log"}}] run scoreboard players operation #forest timber_test += @s timber_test
assert score #forest timber_test = #logs0_chop_forest_of_630_logs timber_test
function timber_test:assert_no_tree {test:"chop_forest_of_630_logs"}
