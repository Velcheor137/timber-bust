# loop (not in minecraft:tick in order to stop it after uninstall)
schedule function timber:main 1t

# logs and leaves per tick for all trees together
scoreboard players operation budget timber = blocks_per_tick timber
# a tree that was too big for the last tick
execute if score job timber matches 1.. run function timber:job/tick
execute if score job timber matches 0 as @a[scores={timber_wait=1..},limit=1] at @s run function timber:job/next

# if any kind of axe is used
function timber:axes/scan

# toggle timber datapack per player
execute as @a[scores={TimberToggle=1},tag=!global.ignore] run function timber:settings/toggle/timber
execute as @a[scores={TimberToggle=2..},tag=!global.ignore] run function timber:settings/menu_request

# open the settings dialog (the dialog button can only run /trigger without a confirmation screen)
execute as @a[scores={TimberSettings=1..},tag=!global.ignore] run function timber:settings/request
execute as @a[scores={TimberSetBlocks=1..},tag=!global.ignore] run function timber:settings/apply/blocks
execute as @a[scores={TimberSetTicks=1..},tag=!global.ignore] run function timber:settings/apply/ticks
execute as @a[scores={TimberSetTreeSize=1..},tag=!global.ignore] run function timber:settings/apply/treesize
execute as @a[scores={TimberSetLeaves=1..},tag=!global.ignore] run function timber:settings/apply/leaves

# the triggers of the settings menu are only enabled while the menu is used
scoreboard players add @a[scores={timber_menu=1..}] timber_menu 1
execute as @a[scores={timber_menu=6000..}] run function timber:settings/disable_triggers


# reset
scoreboard players enable @a TimberToggle