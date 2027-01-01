# as the new marker. timber_new: its neighbors have not been looked at yet
tag @s add timber_log
tag @s add timber_new
scoreboard players operation @s timber = y timber
execute if score persistent timber matches 1.. run scoreboard players set @s timber_persistent 1
