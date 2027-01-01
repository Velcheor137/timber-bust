#> The old default of 555 logs in an existing world is raised once, a 555 that is set later stays
# @environment timber_test:tiny_tree_size
# @template timber_test:arena
# @timeout 200
# @skyaccess true

function timber_test:platform
scoreboard players reset bust_version timber
scoreboard players set max_tree_size timber 555
function timber:settings/default_values
assert score max_tree_size timber matches 5000
scoreboard players set max_tree_size timber 555
function timber:settings/default_values
assert score max_tree_size timber matches 555
# another value of the player is never touched
scoreboard players reset bust_version timber
scoreboard players set max_tree_size timber 3
function timber:settings/default_values
assert score max_tree_size timber matches 3
