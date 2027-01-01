tag @s add timber_root
tag @s add timber_new
scoreboard players operation @s timber = y timber
# 1: still on the way from the mined root up to the trunk
scoreboard players operation @s timber_persistent = root_walk timber
