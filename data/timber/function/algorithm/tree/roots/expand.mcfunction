# as and at the marker of a root
scoreboard players operation y timber = @s timber
execute if score @s timber_persistent matches 1 if score root_walk timber matches 1 run return run function timber:algorithm/tree/roots/expand_start
# only sideways and downwards and never into a log: roots of trees next to each other touch,
# going up from a root would climb into the trunk of the neighbor and chop the whole forest
execute if score destroy_roots timber matches 1.. run function timber:algorithm/tree/roots/expand_sideways
