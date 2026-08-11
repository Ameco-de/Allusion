SMODS.Rarity({
	key = "Touhou",
	loc_txt = {},
	badge_colour = HEX("AF719D"),
	default_weight = 0.005,
    pools = { ["Joker"] = true },
    get_weight = function(self, weight, object_type)
        return weight
    end,

})

SMODS.Rarity({
	key = "Bisakol",
	loc_txt = {},
	badge_colour = HEX("AF719D"),
	default_weight = 0.01,
    pools = { ["Joker"] = true },
    get_weight = function(self, weight, object_type)
        return weight
    end,

})