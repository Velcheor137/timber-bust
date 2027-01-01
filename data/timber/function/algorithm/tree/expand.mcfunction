# as and at a marker: search the blocks around it
tag @s remove timber_new
# looking at all blocks around a log costs more than breaking a block
scoreboard players remove budget timber 2
scoreboard players add log_probes timber_bench 17
execute if entity @s[tag=timber_root] run return run function timber:algorithm/tree/roots/expand

# the lowest log of a column, see check_building
execute unless block ~ ~-1 ~ #minecraft:logs run scoreboard players add log_columns timber 1
execute if block ~ ~-1 ~ #minecraft:logs if score @s timber matches ..0 unless score chop_down timber matches 1.. run scoreboard players add log_columns timber 1

# leaves at the log
execute positioned ~ ~ ~1 if block ~ ~ ~ #timber:leaves if predicate timber:block/leaf run function timber:algorithm/tree/leaf_found
execute positioned ~ ~ ~-1 if block ~ ~ ~ #timber:leaves if predicate timber:block/leaf run function timber:algorithm/tree/leaf_found
execute positioned ~1 ~ ~ if block ~ ~ ~ #timber:leaves if predicate timber:block/leaf run function timber:algorithm/tree/leaf_found
execute positioned ~-1 ~ ~ if block ~ ~ ~ #timber:leaves if predicate timber:block/leaf run function timber:algorithm/tree/leaf_found
execute positioned ~ ~1 ~ if block ~ ~ ~ #timber:leaves if predicate timber:block/leaf run function timber:algorithm/tree/leaf_found
execute positioned ~ ~-1 ~ if block ~ ~ ~ #timber:leaves if predicate timber:block/leaf run function timber:algorithm/tree/leaf_found

scoreboard players operation y timber = @s timber
execute positioned ~ ~ ~1 if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~ ~ ~-1 if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~1 ~ ~ if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~1 ~ ~1 if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~1 ~ ~-1 if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~-1 ~ ~ if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~-1 ~ ~1 if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~-1 ~ ~-1 if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
scoreboard players add y timber 1
execute positioned ~ ~1 ~ if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~ ~1 ~1 if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~ ~1 ~-1 if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~1 ~1 ~ if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~1 ~1 ~1 if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~1 ~1 ~-1 if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~-1 ~1 ~ if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~-1 ~1 ~1 if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~-1 ~1 ~-1 if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute if score mangrove timber matches 1 run function timber:algorithm/tree/expand_roots
# downwards not below the mined block (neighbors that are only connected by their crowns), except with "Chop Down"
scoreboard players operation y timber = @s timber
scoreboard players remove y timber 1
execute if score chop_down timber matches 1.. if score y timber matches ..-1 run function timber:algorithm/tree/expand_down
execute if score y timber matches 0.. run function timber:algorithm/tree/expand_down

# slow chop needs a marker for every leaf
execute if score slow_chop timber matches 1.. if score destroy_leaves timber matches 1.. run function timber:algorithm/tree/leaves/search_start
