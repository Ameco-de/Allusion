    --#region undeniable cool jokers
SMODS.Atlas({
        key = "allusionjokers",
        path = "allusionjokers.png",
        px = 71,
        py = 95
    })

    --#endregion
assert(SMODS.load_file("src/rarities.lua"))()
assert(SMODS.load_file("src/jokers.lua"))()