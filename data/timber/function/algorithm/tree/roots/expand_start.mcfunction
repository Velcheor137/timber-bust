# on the way from the mined root to the trunk: upwards and sideways, roots can run sideways for a long way before they reach it
execute positioned ~ ~ ~1 if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~ ~ ~-1 if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~1 ~ ~ if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~1 ~ ~1 if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~1 ~ ~-1 if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~-1 ~ ~ if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~-1 ~ ~1 if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~-1 ~ ~-1 if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~ ~ ~1 if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~ ~ ~-1 if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~1 ~ ~ if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~1 ~ ~1 if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~1 ~ ~-1 if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~-1 ~ ~ if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~-1 ~ ~1 if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~-1 ~ ~-1 if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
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
execute positioned ~ ~1 ~ if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~ ~1 ~1 if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~ ~1 ~-1 if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~1 ~1 ~ if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~1 ~1 ~1 if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~1 ~1 ~-1 if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~-1 ~1 ~ if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~-1 ~1 ~1 if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~-1 ~1 ~-1 if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
scoreboard players remove y timber 2
execute if score destroy_roots timber matches 1.. run function timber:algorithm/tree/roots/expand_start_down
# the trunk is found: from now on roots are only followed sideways and downwards, so the walk doesn't go on to the next tree
execute if entity @e[type=minecraft:marker,tag=timber_log,limit=1] run scoreboard players set root_walk timber 0
