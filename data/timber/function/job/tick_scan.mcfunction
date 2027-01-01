scoreboard players operation axe_max timber = job_axe_max timber
function timber:algorithm/tree/scan
execute if entity @e[type=minecraft:marker,tag=timber_new,limit=1] run return 0
scoreboard players set job timber 0

# another item in the hand: stop, nothing is chopped yet
function timber:job/tool_changed
execute if score #tool_changed timber matches 1 run return run function timber:job/end

# the player may have mined more blocks with the axe in the meantime
scoreboard players operation #wear timber = durability timber
scoreboard players operation #wear timber -= durability_start timber
function timber:tool/durability_get
scoreboard players operation durability timber += #wear timber

execute at @e[type=minecraft:marker,tag=timber_tree,tag=!timber_slow_chop,limit=1] run function timber:run_scanned
