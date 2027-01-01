# the item in the hand without its damage, to notice when the player changes it
data remove storage timber:job tool_now
data modify storage timber:job tool_now set from entity @s SelectedItem
data remove storage timber:job tool_now.components."minecraft:damage"
