# @s = entity to check for damage taken this tick

# Get current HP
scoreboard players set @s calc_hp 0
execute store result score @s calc_hp run data get entity @s Health 100

# damage = old_hp (pre-damage, set last tick by main.mcfunction's last loop) - current
scoreboard players operation @s old_hp -= @s calc_hp

# If damage > 0 and the attacker is a zombie-type, heal that attacker
execute if score @s old_hp matches 1.. run data modify storage merciless-craft:zombie args set value {amount:0}
execute if score @s old_hp matches 1.. store result storage merciless-craft:zombie args.amount int 1 run scoreboard players get @s old_hp
execute if score @s old_hp matches 1.. on attacker if entity @s[type=#minecraft:zombies] run function merciless-craft:logic/mob/zombie_lifesteal_recovery with storage merciless-craft:zombie args