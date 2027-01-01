# done or cancelled
scoreboard players set job timber 0
kill 74696d62-0-0-0-1
tag @a remove timber_chopper
tag @e[type=minecraft:marker,tag=timber_new] remove timber_new
execute unless entity @a[scores={timber_wait=1..},limit=1] run kill @e[type=minecraft:marker,tag=timber_wait]
function timber:job/cleanup
