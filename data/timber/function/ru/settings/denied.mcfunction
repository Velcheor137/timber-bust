# Russian copy of timber:settings/denied, keep both the same
tellraw @s ["",{text:"Timber: ",color:"red"},{text:"Настройки меняют только администраторы Timber. Оператор может нажать "},{text:"[ /tag @s add timber_admin ]",color:"gray",click_event:{action:"suggest_command",command:"/tag @s add timber_admin"},hover_event:{action:"show_text",value:"Нажмите, чтобы вставить команду в чат. Выполнить её могут только операторы."}},{text:", чтобы стать администратором Timber."}]
dialog clear @s
