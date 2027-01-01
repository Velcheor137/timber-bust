# Russian copy of timber:settings/open/tools, keep both the same
# opens the "Tools" settings page with the current values
# only reachable for admins
data modify storage timber:settings dialog set value {"type":"minecraft:multi_action","title":"Настройки Timber / Топоры","external_title":"Timber: топоры","inputs":[],"can_close_with_escape":true,"pause":false,"after_action":"none","columns":2,"actions":[],"exit_action":{"label":{"translate":"gui.back"},"width":200,"action":{"type":"minecraft:run_command","command":"trigger TimberSettings set 1"}}}
# one button for every registered axe, the code of the button is 200 plus the position of the axe in the list
data modify storage timber:axes queue set from storage timber:axes list
data modify storage timber:axes queue[{label:"Wooden Axe"}].label set value "Деревянный топор"
data modify storage timber:axes queue[{label:"Stone Axe"}].label set value "Каменный топор"
data modify storage timber:axes queue[{label:"Copper Axe"}].label set value "Медный топор"
data modify storage timber:axes queue[{label:"Iron Axe"}].label set value "Железный топор"
data modify storage timber:axes queue[{label:"Golden Axe"}].label set value "Золотой топор"
data modify storage timber:axes queue[{label:"Diamond Axe"}].label set value "Алмазный топор"
data modify storage timber:axes queue[{label:"Netherite Axe"}].label set value "Незеритовый топор"
scoreboard players set #axe_code timber 200
function timber:ru/settings/open/tools_next
function timber:settings/show with storage timber:settings
