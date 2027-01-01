scoreboard players set job timber 1
tag @a remove timber_chopper
tag @s add timber_chopper
# other players may use their axes in the meantime
scoreboard players operation job_axe_max timber = axe_max timber
function timber:job/tool_now
data modify storage timber:job tool set from storage timber:job tool_now
