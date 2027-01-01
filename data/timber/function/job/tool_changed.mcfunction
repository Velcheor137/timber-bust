# sets #tool_changed: does the player hold another item than at the start?
function timber:job/tool_now
scoreboard players set #tool_changed timber 1
execute if data storage timber:job tool_now store success score #tool_changed timber run data modify storage timber:job tool_now set from storage timber:job tool
