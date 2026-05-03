# @s = the attacker (a zombie-type), $(amount) = damage dealt * 100

# Zombie's Health += amount (both in *100 scale)
execute store result score @s calc_hp run data get entity @s Health 100
$scoreboard players add @s calc_hp $(amount)

# Write back as float HP
execute store result entity @s Health float 0.01 run scoreboard players get @s calc_hp