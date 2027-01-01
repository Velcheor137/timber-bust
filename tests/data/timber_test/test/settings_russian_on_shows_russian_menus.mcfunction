#> With the language set to Russian every page is the Russian one, is accepted by the game and has as many buttons as the English one
# @environment timber_test:russian_on
# @timeout 100

scoreboard objectives add timber_test dummy
dummy russian_t spawn
tag @e[type=minecraft:player,name=russian_t] add timber_admin

# menu
scoreboard players set slow_chop timber 0
scoreboard players set russian timber 0
execute as @e[type=minecraft:player,name=russian_t,limit=1] run function timber:settings/open/menu
execute store result score #en timber_test run data get storage timber:settings dialog.actions
scoreboard players set russian timber 1
execute as @e[type=minecraft:player,name=russian_t,limit=1] run function timber:settings/open/menu
assert data storage timber:settings dialog{title:"Настройки Timber"}
execute store result score #ru timber_test run data get storage timber:settings dialog.actions
assert score #en timber_test = #ru timber_test
scoreboard players set #shown timber_test 0
execute as @e[type=minecraft:player,name=russian_t,limit=1] store success score #shown timber_test run function timber_test:show_dialog with storage timber:settings
assert score #shown timber_test matches 1

# help
scoreboard players set slow_chop timber 0
scoreboard players set russian timber 0
execute as @e[type=minecraft:player,name=russian_t,limit=1] run function timber:settings/open/help
execute store result score #en timber_test run data get storage timber:settings dialog.actions
scoreboard players set russian timber 1
execute as @e[type=minecraft:player,name=russian_t,limit=1] run function timber:settings/open/help
assert data storage timber:settings dialog{title:"Датапак Timber"}
execute store result score #ru timber_test run data get storage timber:settings dialog.actions
assert score #en timber_test = #ru timber_test
scoreboard players set #shown timber_test 0
execute as @e[type=minecraft:player,name=russian_t,limit=1] store success score #shown timber_test run function timber_test:show_dialog with storage timber:settings
assert score #shown timber_test matches 1

# blocks
scoreboard players set slow_chop timber 0
scoreboard players set russian timber 0
execute as @e[type=minecraft:player,name=russian_t,limit=1] run function timber:settings/open/blocks
execute store result score #en timber_test run data get storage timber:settings dialog.actions
scoreboard players set russian timber 1
execute as @e[type=minecraft:player,name=russian_t,limit=1] run function timber:settings/open/blocks
assert data storage timber:settings dialog{title:"Настройки Timber / Блоков за удар"}
execute store result score #ru timber_test run data get storage timber:settings dialog.actions
assert score #en timber_test = #ru timber_test
scoreboard players set #shown timber_test 0
execute as @e[type=minecraft:player,name=russian_t,limit=1] store success score #shown timber_test run function timber_test:show_dialog with storage timber:settings
assert score #shown timber_test matches 1

# ticks
scoreboard players set slow_chop timber 0
scoreboard players set russian timber 0
execute as @e[type=minecraft:player,name=russian_t,limit=1] run function timber:settings/open/ticks
execute store result score #en timber_test run data get storage timber:settings dialog.actions
scoreboard players set russian timber 1
execute as @e[type=minecraft:player,name=russian_t,limit=1] run function timber:settings/open/ticks
assert data storage timber:settings dialog{title:"Настройки Timber / Тиков между ударами"}
execute store result score #ru timber_test run data get storage timber:settings dialog.actions
assert score #en timber_test = #ru timber_test
scoreboard players set #shown timber_test 0
execute as @e[type=minecraft:player,name=russian_t,limit=1] store success score #shown timber_test run function timber_test:show_dialog with storage timber:settings
assert score #shown timber_test matches 1

# leaves
scoreboard players set slow_chop timber 0
scoreboard players set russian timber 0
execute as @e[type=minecraft:player,name=russian_t,limit=1] run function timber:settings/open/leaves
execute store result score #en timber_test run data get storage timber:settings dialog.actions
scoreboard players set russian timber 1
execute as @e[type=minecraft:player,name=russian_t,limit=1] run function timber:settings/open/leaves
assert data storage timber:settings dialog{title:"Настройки Timber / Мин. листвы"}
execute store result score #ru timber_test run data get storage timber:settings dialog.actions
assert score #en timber_test = #ru timber_test
scoreboard players set #shown timber_test 0
execute as @e[type=minecraft:player,name=russian_t,limit=1] store success score #shown timber_test run function timber_test:show_dialog with storage timber:settings
assert score #shown timber_test matches 1

# treesize
scoreboard players set slow_chop timber 0
scoreboard players set russian timber 0
execute as @e[type=minecraft:player,name=russian_t,limit=1] run function timber:settings/open/treesize
execute store result score #en timber_test run data get storage timber:settings dialog.actions
scoreboard players set russian timber 1
execute as @e[type=minecraft:player,name=russian_t,limit=1] run function timber:settings/open/treesize
assert data storage timber:settings dialog{title:"Настройки Timber / Макс. размер дерева"}
execute store result score #ru timber_test run data get storage timber:settings dialog.actions
assert score #en timber_test = #ru timber_test
scoreboard players set #shown timber_test 0
execute as @e[type=minecraft:player,name=russian_t,limit=1] store success score #shown timber_test run function timber_test:show_dialog with storage timber:settings
assert score #shown timber_test matches 1

# tools
scoreboard players set slow_chop timber 0
scoreboard players set russian timber 0
execute as @e[type=minecraft:player,name=russian_t,limit=1] run function timber:settings/open/tools
execute store result score #en timber_test run data get storage timber:settings dialog.actions
scoreboard players set russian timber 1
execute as @e[type=minecraft:player,name=russian_t,limit=1] run function timber:settings/open/tools
assert data storage timber:settings dialog{title:"Настройки Timber / Топоры"}
execute store result score #ru timber_test run data get storage timber:settings dialog.actions
assert score #en timber_test = #ru timber_test
scoreboard players set #shown timber_test 0
execute as @e[type=minecraft:player,name=russian_t,limit=1] store success score #shown timber_test run function timber_test:show_dialog with storage timber:settings
assert score #shown timber_test matches 1

# blocks, slider
scoreboard players set slow_chop timber 1
scoreboard players set russian timber 0
execute as @e[type=minecraft:player,name=russian_t,limit=1] run function timber:settings/open/blocks
execute store result score #en timber_test run data get storage timber:settings dialog.actions
scoreboard players set russian timber 1
execute as @e[type=minecraft:player,name=russian_t,limit=1] run function timber:settings/open/blocks
assert data storage timber:settings dialog{title:"Настройки Timber / Блоков за удар"}
execute store result score #ru timber_test run data get storage timber:settings dialog.actions
assert score #en timber_test = #ru timber_test
scoreboard players set #shown timber_test 0
execute as @e[type=minecraft:player,name=russian_t,limit=1] store success score #shown timber_test run function timber_test:show_dialog with storage timber:settings
assert score #shown timber_test matches 1

# ticks, slider
scoreboard players set slow_chop timber 1
scoreboard players set russian timber 0
execute as @e[type=minecraft:player,name=russian_t,limit=1] run function timber:settings/open/ticks
execute store result score #en timber_test run data get storage timber:settings dialog.actions
scoreboard players set russian timber 1
execute as @e[type=minecraft:player,name=russian_t,limit=1] run function timber:settings/open/ticks
assert data storage timber:settings dialog{title:"Настройки Timber / Тиков между ударами"}
execute store result score #ru timber_test run data get storage timber:settings dialog.actions
assert score #en timber_test = #ru timber_test
scoreboard players set #shown timber_test 0
execute as @e[type=minecraft:player,name=russian_t,limit=1] store success score #shown timber_test run function timber_test:show_dialog with storage timber:settings
assert score #shown timber_test matches 1
scoreboard players set slow_chop timber 0
