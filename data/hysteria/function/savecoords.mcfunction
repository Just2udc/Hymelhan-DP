execute as @a store result score @s zcoord run data get entity @s Pos[2] 10
execute as @a store result score @s ycoord run data get entity @s Pos[1] 10
execute as @a store result score @s xcoord run data get entity @s Pos[0] 10
schedule function hysteria:savecoords 1