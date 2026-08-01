#  Get Grapple Coords
execute as @e[tag=grapplepos] store result score @s xcoord run data get entity @s Pos[0] 10
execute as @e[tag=grapplepos] store result score @s ycoord run data get entity @s Pos[1] 10
execute as @e[tag=grapplepos] store result score @s zcoord run data get entity @s Pos[2] 10
#  Store Player Coords
execute as @p store result score @s xgrapple run scoreboard players get @s xcoord
execute as @p store result score @s ygrapple run scoreboard players get @s ycoord
execute as @p store result score @s zgrapple run scoreboard players get @s zcoord
#  Subract Coords & Find Differeces
execute as @p store result score @s xgrapple run scoreboard players operation @s xgrapple -= @e[tag=grapplepos] xcoord
execute as @p store result score @s ygrapple run scoreboard players operation @s ygrapple -= @e[tag=grapplepos] ycoord
execute as @p store result score @s zgrapple run scoreboard players operation @s zgrapple -= @e[tag=grapplepos] zcoord
#  Square Differences
execute as @p store result score @s xgrapple run scoreboard players operation @s xgrapple *= @s xgrapple
execute as @p store result score @s ygrapple run scoreboard players operation @s ygrapple *= @s ygrapple
execute as @p store result score @s zgrapple run scoreboard players operation @s zgrapple *= @s zgrapple
#  Add Squared Differences
execute as @p store result score @s grappledst2 run scoreboard players operation @s ygrapple += @s zgrapple
execute as @p store result score @s grappledst2 run scoreboard players operation @s grappledst2 += @s xgrapple
#  Find And Store Square Root of Sum of Differences
execute as @p store result score in math_sqrt run scoreboard players get @s grappledst2
function math:sqrt/exe
#  Divide Square Root & Set as Chain Length
execute as @p store result score @s grapplechainlength run scoreboard players operation out math_sqrt /= 10 number
execute store result storage hysteria:grapple grapple_length int 1 run scoreboard players get @p grapplechainlength
function hysteria:grapple/grapplesave with storage hysteria:grapple
#  Loop
execute if entity @a[tag=grappletarget] run schedule function hysteria:grapple/grapplemath 1