# Speed up the zombies
execute unless predicate merciless-craft:is_baby run effect give @s speed infinite 1 true

# Speed up the BABY zombies
execute if predicate merciless-craft:is_baby run effect give @s speed infinite 0 true

# Enable zombie to break down the door
data merge entity @s {CanBreakDoors:1b}