#> The settings that Timber Bust added can be flipped by a Timber admin and flipped back
# @environment timber_test:flip_toggles
# @timeout 100

scoreboard objectives add timber_test dummy
dummy adm_bust_t spawn
tag @e[type=minecraft:player,name=adm_bust_t] add timber_admin

# leaf_blocks: default 0
assert score leaf_blocks timber matches 0
scoreboard players set #req timber 117
execute as @e[type=minecraft:player,name=adm_bust_t,limit=1] run function timber:settings/dispatch
assert score leaf_blocks timber matches 1
scoreboard players set #req timber 117
execute as @e[type=minecraft:player,name=adm_bust_t,limit=1] run function timber:settings/dispatch
assert score leaf_blocks timber matches 0

# russian: default 0
assert score russian timber matches 0
scoreboard players set #req timber 118
execute as @e[type=minecraft:player,name=adm_bust_t,limit=1] run function timber:settings/dispatch
assert score russian timber matches 1
scoreboard players set #req timber 118
execute as @e[type=minecraft:player,name=adm_bust_t,limit=1] run function timber:settings/dispatch
assert score russian timber matches 0
