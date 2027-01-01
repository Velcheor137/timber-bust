#> A natural oak of 6 logs with its trunk base at ~x ~ ~z, always the same one
#> @param x, z position of the trunk, w, e, n, s the blocks around it
$fill ~$(w) ~3 ~$(n) ~$(e) ~5 ~$(s) minecraft:oak_leaves[distance=2,persistent=false]
$fill ~$(w) ~3 ~$(z) ~$(e) ~5 ~$(z) minecraft:oak_leaves[distance=1,persistent=false]
$fill ~$(x) ~3 ~$(n) ~$(x) ~6 ~$(s) minecraft:oak_leaves[distance=1,persistent=false]
$fill ~$(x) ~ ~$(z) ~$(x) ~5 ~$(z) minecraft:oak_log
