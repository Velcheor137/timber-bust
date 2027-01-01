execute positioned ~ ~-1 ~ if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~ ~-1 ~1 if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~ ~-1 ~-1 if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~1 ~-1 ~ if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~1 ~-1 ~1 if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~1 ~-1 ~-1 if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~-1 ~-1 ~ if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~-1 ~-1 ~1 if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute positioned ~-1 ~-1 ~-1 if block ~ ~ ~ #minecraft:logs unless entity @e[type=minecraft:marker,tag=timber_log,distance=...1,limit=1] run function timber:algorithm/tree/log with storage timber:job wood
execute if score mangrove timber matches 1 if score chop_down timber matches 1.. run function timber:algorithm/tree/expand_roots_down
