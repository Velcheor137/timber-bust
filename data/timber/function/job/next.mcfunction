# as a player who had to wait, no other tree is being chopped
scoreboard players operation #ticket timber = @s timber_wait
scoreboard players reset @s timber_wait
execute as @e[type=minecraft:marker,tag=timber_wait] if score @s timber_wait = #ticket timber run function timber:job/call
execute unless entity @e[type=minecraft:marker,tag=timber_tree,tag=!timber_slow_chop,limit=1] run return 0
function timber:job/tool_changed
execute if score #tool_changed timber matches 1 run return run function timber:job/end
function timber:run_tree
