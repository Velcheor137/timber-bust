# next to a leaf with distance 0 (0: a log): the leaves that are further away from a log belong to this tree. No markers: a felled leaf is air
execute positioned ~ ~ ~1 if block ~ ~ ~ #timber:leaves if predicate timber:block/leaf run function timber:algorithm/tree/fell/leaf/0
execute positioned ~ ~ ~-1 if block ~ ~ ~ #timber:leaves if predicate timber:block/leaf run function timber:algorithm/tree/fell/leaf/0
execute positioned ~1 ~ ~ if block ~ ~ ~ #timber:leaves if predicate timber:block/leaf run function timber:algorithm/tree/fell/leaf/0
execute positioned ~-1 ~ ~ if block ~ ~ ~ #timber:leaves if predicate timber:block/leaf run function timber:algorithm/tree/fell/leaf/0
execute positioned ~ ~1 ~ if block ~ ~ ~ #timber:leaves if predicate timber:block/leaf run function timber:algorithm/tree/fell/leaf/0
execute positioned ~ ~-1 ~ if block ~ ~ ~ #timber:leaves if predicate timber:block/leaf run function timber:algorithm/tree/fell/leaf/0
