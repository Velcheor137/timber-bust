$execute unless score russian timber matches 1 run tellraw @a[tag=!noTimberWarning] ["",{text:"Timber Datapack Warning: ",color:"red"},{text:"The item $(item) doesn't exist (is the mod installed?). The axe was not added."}]
$execute if score russian timber matches 1 run tellraw @a[tag=!noTimberWarning] ["",{text:"Предупреждение датапака Timber: ",color:"red"},{text:"Предмета $(item) не существует (установлен ли мод?). Топор не добавлен."}]
data remove storage timber:axes build
