execute if score shears timber matches 1 run return run function timber:algorithm/tree/fell/loot_shears
# loot with the enchantments of the axe
execute unless score drop_loot timber matches 1.. as 74696d62-0-0-0-1 run return run loot spawn ~ ~ ~ mine ~ ~ ~ mainhand
execute if score inventory timber matches 36.. as 74696d62-0-0-0-1 run return run loot spawn ~ ~ ~ mine ~ ~ ~ mainhand
execute as 74696d62-0-0-0-1 run loot give @a[tag=timber_chopper,limit=1] mine ~ ~ ~ mainhand
