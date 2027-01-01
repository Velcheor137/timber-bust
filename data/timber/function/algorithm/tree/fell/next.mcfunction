execute if score budget timber matches ..0 run return 0
execute unless entity @e[type=minecraft:marker,tag=timber_log,tag=!timber_destroy,limit=1] run return run function timber:algorithm/tree/fell/next_root
execute as @e[type=minecraft:marker,tag=timber_log,tag=!timber_destroy,limit=8] at @s run function timber:algorithm/tree/fell/log
function timber:algorithm/tree/fell/next
