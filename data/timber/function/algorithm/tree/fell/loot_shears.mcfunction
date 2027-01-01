execute unless score drop_loot timber matches 1.. run return run loot spawn ~ ~ ~ mine ~ ~ ~ minecraft:shears
execute if score inventory timber matches 36.. run return run loot spawn ~ ~ ~ mine ~ ~ ~ minecraft:shears
loot give @a[tag=timber_chopper,limit=1] mine ~ ~ ~ minecraft:shears
