# Main Loop
execute as @e[predicate=merciless-craft:is_hurt,tag=!is_hurt] run tag @s add is_hurt
execute as @e[predicate=!merciless-craft:is_hurt,tag=is_hurt] run tag @s remove is_hurt

# Villager
function merciless-craft:logic/mob/villager

# Zombie
function merciless-craft:logic/mob/zombie

# Last Loop
execute as @e store result score @s old_hp run data get entity @s Health 100
