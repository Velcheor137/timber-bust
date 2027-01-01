# toggles "Leaves Drop as Blocks"
function timber:settings/before_set
execute store success score leaf_blocks timber unless score leaf_blocks timber matches 1
function timber:settings/after_set
function timber:settings/open/menu
