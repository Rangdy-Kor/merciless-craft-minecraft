# Initial
execute as @e[type=#minecraft:zombies,tag=new_entity] at @s run function merciless-craft:logic/monster/zombie_initial

# Loop
execute as @e[predicate=merciless-craft:is_hurt] at @s on attacker if entity @s[type=#zombies] as @n run function merciless-craft:logic/monster/zombie_lifesteal
# as @e[predicate=merciless-craft:is_hurt ==> Set Executor
# at @s ==> Set Anchor
# on attacker if entity @s[type=#zombies ==> Verify Entity Type
# as @n ==> Return to Anchor