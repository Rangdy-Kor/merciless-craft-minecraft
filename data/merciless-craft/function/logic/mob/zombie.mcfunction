# Initial
execute as @e[type=#minecraft:zombies,type=!zombie_villager,tag=new_entity] at @s run function merciless-craft:logic/mob/zombie_initial
execute as @e[type=minecraft:zombie_villager,tag=was_villager,tag=old_entity,tag=!processed_zombie_villager] at @s run function merciless-craft:logic/mob/zombie_initial
execute as @e[type=minecraft:zombie_villager,tag=was_villager,tag=old_entity,tag=!processed_zombie_villager] at @s run tag @s add processed_zombie_villager

# Lifesteal - check every tracked entity for HP decrease this tick; the attacker (if a zombie type) gets healed
execute as @e[tag=old_entity] run function merciless-craft:logic/mob/zombie_lifesteal
