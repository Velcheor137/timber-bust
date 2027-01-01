$execute unless score russian timber matches 1 run tellraw @a[tag=!noTimberWarning] ["",{text:"Timber Datapack Warning: ",color:"red"},{text:"timber:api/add_axe needs an item id like namespace:name, got \"$(item)\". The axe was not added."}]
$execute if score russian timber matches 1 run tellraw @a[tag=!noTimberWarning] ["",{text:"Предупреждение датапака Timber: ",color:"red"},{text:"timber:api/add_axe нужен id предмета вида namespace:name, получено «$(item)». Топор не добавлен."}]
data remove storage timber:axes build
