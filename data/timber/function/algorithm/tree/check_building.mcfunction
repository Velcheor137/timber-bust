# A tree has leaves at every 3rd log at least (counted are the sides of the logs that touch a leaf). Mangroves have a lot of logs and roots
# without leaves, they only have to pass it with more logs than a single tree can have.
execute if score mangrove timber matches 1 if score tree_size timber matches ..555 run return 0
scoreboard players operation leaf_faces timber *= #3 timber
execute if score mangrove timber matches 1 run scoreboard players operation leaf_faces timber *= #4 timber
execute if score leaf_faces timber >= tree_size timber run return 0
# a long bare trunk also has few leaves, but it is tall and narrow: its columns of logs are 7 logs high or more on average
scoreboard players operation log_columns timber *= #7 timber
execute if score tree_size timber matches ..555 if score tree_size timber >= log_columns timber run return 0
scoreboard players set tree_type timber 0
