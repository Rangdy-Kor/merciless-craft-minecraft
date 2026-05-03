# Zombie's Health += old_hp
execute store result score @s calc_hp run data get entity @s Health 100
$scoreboard players operation @s calc_hp += $(amount)

# Update Zombie's Health 
execute store result entity @s Health float 0.01 run scoreboard players get @s calc_hp