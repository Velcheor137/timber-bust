# used slots of the inventory without armor and offhand
execute store result score inventory timber run data get entity @s Inventory
execute if entity @s[nbt={Inventory:[{Slot:100b}]}] run scoreboard players remove inventory timber 1
execute if entity @s[nbt={Inventory:[{Slot:101b}]}] run scoreboard players remove inventory timber 1
execute if entity @s[nbt={Inventory:[{Slot:102b}]}] run scoreboard players remove inventory timber 1
execute if entity @s[nbt={Inventory:[{Slot:103b}]}] run scoreboard players remove inventory timber 1
execute if entity @s[nbt={Inventory:[{Slot:-106b}]}] run scoreboard players remove inventory timber 1
