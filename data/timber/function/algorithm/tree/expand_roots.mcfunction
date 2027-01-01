# roots at a mangrove log, y is the height of the blocks above it
execute positioned ~ ~1 ~ if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~ ~1 ~1 if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~ ~1 ~-1 if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~1 ~1 ~ if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~1 ~1 ~1 if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~1 ~1 ~-1 if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~-1 ~1 ~ if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~-1 ~1 ~1 if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~-1 ~1 ~-1 if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
scoreboard players remove y timber 1
execute positioned ~ ~ ~1 if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~ ~ ~-1 if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~1 ~ ~ if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~1 ~ ~1 if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~1 ~ ~-1 if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~-1 ~ ~ if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~-1 ~ ~1 if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
execute positioned ~-1 ~ ~-1 if block ~ ~ ~ minecraft:mangrove_roots unless entity @e[type=minecraft:marker,tag=timber_root,distance=...1,limit=1] run function timber:algorithm/tree/roots/root
