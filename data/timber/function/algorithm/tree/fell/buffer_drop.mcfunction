summon minecraft:item ~ ~ ~ {Tags:["timber_stack"],PickupDelay:10s,Item:{id:"minecraft:stick",count:1}}
data modify entity @e[type=minecraft:item,tag=timber_stack,distance=...1,limit=1] Item set from block ~ ~ ~ Items[0]
tag @e[type=minecraft:item,tag=timber_stack,distance=...1] remove timber_stack
data remove block ~ ~ ~ Items[0]
execute if data block ~ ~ ~ Items[0] run function timber:algorithm/tree/fell/buffer_drop
