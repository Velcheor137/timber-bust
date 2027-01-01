scoreboard players remove effects timber 1
function timber:algorithm/tree/fell/loot
# A block that is destroyed like by hand drops its item once more, that one is removed again. The loot from above is kept.
execute align xyz run tag @e[type=minecraft:item,dx=0,dy=0,dz=0] add timber_keep
setblock ~ ~ ~ minecraft:air destroy
execute align xyz run kill @e[type=minecraft:item,tag=!timber_keep,dx=0,dy=0,dz=0]
