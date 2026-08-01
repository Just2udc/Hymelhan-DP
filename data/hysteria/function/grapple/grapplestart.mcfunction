execute unless entity @a[tag=grapplepos] run function hysteria:grapple/grapplemath
execute unless entity @a[tag=grapplepos] run function hysteria:grapple/grapplespawn
execute unless entity @a[tag=grapplepos] run function hysteria:grapple/grappletp
#  Loop
execute if entity @e[tag=grappletarget] run schedule function hysteria:grapple/grapplestart 1