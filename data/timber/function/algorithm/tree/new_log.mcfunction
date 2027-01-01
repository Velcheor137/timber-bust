# a log that was not found before, y is its height above the mined block
execute if score scan_stop timber matches 1 run return 0
function timber:algorithm/tree/count
execute if score scan_stop timber matches 1 run return 0
execute summon minecraft:marker run function timber:algorithm/tree/mark_log
