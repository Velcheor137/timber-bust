# Russian copy of timber:settings/open/treesize, keep both the same
# opens the "Max. Tree Size" slider with the current value
# only reachable for admins, so the trigger gets enabled only for them
scoreboard players enable @s TimberSetTreeSize
data modify storage timber:settings dialog set value {"type":"minecraft:notice","title":"Настройки Timber / Макс. размер дерева","external_title":"Timber: макс. размер дерева","body":{"type":"minecraft:plain_message","contents":["",{"text":"У дерева побольше рубятся только ближайшие брёвна, не больше этого числа."},"\n\n",{"text":"По умолчанию: 5000","color":"gray"}],"width":300},"inputs":[{"type":"minecraft:number_range","key":"max_tree_size","width":300,"label":["",{"text":"Макс. размер дерева","hover_event":{"action":"show_text","value":["",{"text":"По умолчанию: 5000"},{"text":"\n\nУ дерева побольше рубятся только ближайшие брёвна, не больше этого числа."}]}}],"start":0,"end":9990,"step":10,"initial":0}],"can_close_with_escape":true,"pause":false,"after_action":"none","action":{"label":{"translate":"gui.back"},"width":300,"action":{"type":"minecraft:dynamic/run_command","template":"trigger TimberSetTreeSize set 1$(max_tree_size)"}}}
execute store result storage timber:settings dialog.inputs[0].initial float 1 run scoreboard players get max_tree_size timber
function timber:settings/show with storage timber:settings
