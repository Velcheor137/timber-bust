# as the player. The size of the tree is known: everything about the axe and the player is settled now, the blocks follow (in several ticks if there are many)
# with "Require Full Durability" on, don't chop anything (beyond the block that was already mined) if the axe wouldn't survive the whole tree
execute if score require_full_durability timber matches 1 unless score unbreakable timber matches 1 unless score durability timber <= axe_max timber run return run function timber:job/end

# when full inventory fix
execute if score drop_loot timber matches 1.. run function timber:tool/count_inventory

# an armor stand keeps a copy of the axe for the loot: the axe may break or change its slot
tag @a remove timber_chopper
tag @s add timber_chopper
kill 74696d62-0-0-0-1
summon minecraft:armor_stand ~ ~ ~ {UUID:[I;1953066338,0,0,1],Silent:1b,Invulnerable:1b,Marker:1b,Invisible:1b,Tags:["timber_axe","global.ignore"]}
data modify entity 74696d62-0-0-0-1 equipment.mainhand set from entity @s SelectedItem

# tp hand-broken loot into inventory
execute if score drop_loot timber matches 1.. unless score inventory timber matches 36.. at @e[type=minecraft:marker,tag=timber_tree,tag=!timber_slow_chop,sort=arbitrary,limit=1] run function timber:utils/tp_item

execute if score wear_out timber matches 1.. unless score unbreakable timber matches 1 run function timber:tool/wear_out
execute if score wear_out timber matches 1.. unless score unbreakable timber matches 1 run function timber:tool/worn_out
execute if score hunger timber matches 1.. run function timber:utils/hunger

execute unless score destroy_roots timber matches 1.. run kill @e[type=minecraft:marker,tag=timber_root,tag=!timber_destroy]
# only the first blocks break with sound and particles, hundreds at once are noise and lag for the players nearby
scoreboard players set effects timber 200
scoreboard players set buffer timber 0
scoreboard players set shears timber 0
scoreboard players set job timber 2
function timber:algorithm/tree/fell/tick
