
particle flame ~ ~ ~ 3 3 3 0.01 2 normal @a[distance=..128]

# multishot visuals
execute as @s[tag=in.multishot_pyro] run particle flame ^0.5 ^1.9 ^ 0.1 0.1 0.1 0.01 9 normal @a[distance=..128]
execute as @s[tag=in.multishot_pyro] run particle flame ^-0.5 ^1.9 ^ 0.1 0.1 0.1 0.01 9 normal @a[distance=..128]

execute as @s[tag=in.multishot_pyro] run particle wax_on ^0.5 ^1.9 ^ 0 0 0 0 2 normal @a[distance=..128]
execute as @s[tag=in.multishot_pyro] run particle wax_on ^-0.5 ^1.9 ^ 0 0 0 0 2 normal @a[distance=..128]
