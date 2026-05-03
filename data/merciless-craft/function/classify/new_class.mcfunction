execute unless entity @e[tag=!new_entity,tag=!old_entity] run return 0

execute as @e[tag=!new_entity,tag=!old_entity] run tag @s add new_entity