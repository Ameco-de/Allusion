   ---@diagnostic disable: undefined-global
SMODS.Atlas({
        key = "allusionjokers",
        path = "allusionjokers.png",
        px = 71,
        py = 95
    })
SMODS.Shader {
    key = "badge_bg",
    path = "badge_bg.fs",
    send_vars = function(sprite, card)
        return {
            time = G.TIMERS.REAL,
            colour_1 = HEX("FFC2DC"),
            colour_2 = HEX("E696BF"),
            colour_3 = HEX("B36692")
        }
    end
}




if JokerDisplay then
    assert(SMODS.load_file("src/jokerdisplay.lua"))()
end
assert(SMODS.load_file("lib/utils.lua"))()
assert(SMODS.load_file("src/rarities.lua"))()
assert(SMODS.load_file("src/jokers.lua"))()