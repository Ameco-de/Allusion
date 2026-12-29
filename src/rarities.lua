---@diagnostic disable: undefined-global

SMODS.Shader({
    key = "bltr_shader",
    path = "bltr_shader.fs",
    send_vars = function(sprite, card)
        return {
            time = G.TIMERS.REAL,
            colour_1 = HEX("A838D4"),
            colour_2 = HEX("4B1D7A"),
            colour_3 = HEX("180A26"),
        }
    end
})

SMODS.Rarity({
    key = "Scarce",
    loc_txt = {
        name = "Scarce"
    },
    badge_colour = G.C.DARK_EDITION,
    default_weight = 0.0025,
    pools = { ["Joker"] = true },
    get_weight = function(self, weight, object_type)
        return weight
    end,
})

local old_create_badge = create_badge
function create_badge(_string, _badge_col, _text_col, scaling)
    local badge = old_create_badge(_string, _badge_col, _text_col, scaling)
    if _string == localize("k_allsn_scarce") or _string == "Scarce" then
        if badge.nodes and badge.nodes[1] and badge.nodes[1].config then
            badge.nodes[1].config.shader = "allsn_bltr_shader"
            badge.nodes[1].config.colour = G.C.WHITE
        end
    end
    return badge
end




SMODS.Rarity({
	key = "Bisakol",
	loc_txt = {},
	badge_colour = HEX("AF719D"),
	default_weight = 0,
    pools = { ["Joker"] = true },
    get_weight = function(self, weight, object_type)
        return weight
    end,

})