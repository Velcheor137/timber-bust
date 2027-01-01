# as the player, the mined blocks are marked with timber_tree
# leftovers, for example of a tree that was unloaded while it was searched
kill @e[type=minecraft:marker,tag=timber_log,tag=!timber_destroy]
kill @e[type=minecraft:marker,tag=timber_root,tag=!timber_destroy]
kill @e[type=minecraft:marker,tag=timber_leaves_found]

# reset
data remove storage timber:job wood
scoreboard players set leaves_found timber 0
scoreboard players set leaf_faces timber 0
scoreboard players set log_columns timber 0
scoreboard players set tree_size timber 0
scoreboard players set tree_type timber 0
scoreboard players set scan_stop timber 0
scoreboard players set mangrove timber 0

# performance counters (see #11): how many blocks around the logs/roots were probed, and how many leaves were visited.
# A dedicated benchmark test resets and reads these to get a comparable number across changes.
scoreboard players set log_probes timber_bench 0
scoreboard players set leaf_search_steps timber_bench 0

# load settings to other scoreboard (leaves persistent)
execute unless score persistent timber matches 1.. run scoreboard players set @s timber_persistent 0
execute if score persistent timber matches 1.. run scoreboard players set @s timber_persistent 1

# Enchantments randomizer (the enchantments component has no "levels" wrapper since 1.21.5)
scoreboard players set unbreaking timber 0
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:enchantments":{"minecraft:unbreaking": 1}}}}] run scoreboard players set unbreaking timber 1
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:enchantments":{"minecraft:unbreaking": 2}}}}] run scoreboard players set unbreaking timber 2
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:enchantments":{"minecraft:unbreaking": 3}}}}] run scoreboard players set unbreaking timber 3

# get durability
function timber:tool/durability_get
scoreboard players operation durability_start timber = durability timber

# scan through tree
    # tree  (limit=1,sort=arbitrary removed, because carpet on log breaks this)
    execute if score chop_trees timber matches 1.. at @e[type=minecraft:marker,tag=timber_tree,tag=!timber_slow_chop] run function timber:algorithm/tree/run
    execute if score chop_trees timber matches 1.. run function timber:algorithm/tree/scan

# a tree that is too big for one tick is searched further in the next ticks
execute if entity @e[type=minecraft:marker,tag=timber_new,limit=1] run return run function timber:job/start_scan
function timber:run_scanned
