# Get Current Health
scoreboard players set @s calc_hp 0
execute store result score @s calc_hp run data get entity @s Health 100

# Health Calc
scoreboard players operation @s old_hp -= @s calc_hp

# Lifesteal Recovery
execute if score @s old_hp matches 1.. run data modify storage merciless:zombie args set value {amount:0}
execute if score @s old_hp matches 1.. store result storage merciless:zombie args.amount int 1 run scoreboard players get @s old_hp
execute if score @s old_hp matches 1.. on attacker run function merciless-craft:logic/monster/zombie_lifesteal_recovery with storage merciless:zombie args