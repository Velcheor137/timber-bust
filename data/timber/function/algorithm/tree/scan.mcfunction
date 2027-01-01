# The search is a wave: every round looks at the neighbors of the newest logs. budget is the number of logs and leaves per tick,
# a big tree goes on in the next tick (job/tick) instead of freezing the server.
execute as @e[type=minecraft:marker,tag=timber_new,sort=arbitrary,limit=32] at @s run function timber:algorithm/tree/expand
execute if score scan_stop timber matches 1 run return run tag @e[type=minecraft:marker,tag=timber_new] remove timber_new
execute if score budget timber matches 1.. if entity @e[type=minecraft:marker,tag=timber_new,limit=1] run function timber:algorithm/tree/scan
