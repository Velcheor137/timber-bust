# toggles the language of the menus and chat messages, English or Russian
function timber:settings/before_set
execute store success score russian timber unless score russian timber matches 1
function timber:settings/after_set
function timber:settings/open/menu
