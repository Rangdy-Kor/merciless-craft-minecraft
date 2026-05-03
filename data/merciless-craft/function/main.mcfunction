# Zombie
function merciless-craft:logic/monster/zombie

# Main Loop
execute as @e[predicate=merciless-craft:is_hurt] store result score @s old_hp run data get entity @s Health 100