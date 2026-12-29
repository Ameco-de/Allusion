---@diagnostic disable: undefined-global


-- Rounding to decimal point
function roundToPlaces(num, places)
    local mult = 10^(places or 0)
    return math.floor(num * mult + 0.5) / mult
end

SMODS.current_mod.optional_features = {
    retrigger_joker = true
}


-- Cirno
SMODS.Joker{
    key = "cirno",
    pos = { x = 0, y = 0 },
    atlas = "allusionjokers",
    rarity = 1,
    blueprint_compat = true,
    cost = 3,

    config = { extra = { chips = 50 }, },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.chips } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                chips =  G.GAME.current_round.hands_left * card.ability.extra.chips,
                message = localize('k_allsn_funky'), colour = G.C.BLUE
            }
        end
    end
}

-- joon
SMODS.Joker {
    key = "Joon",
    pos = { x = 5, y = 4 },
    atlas = "allusionjokers",
    rarity = 1,
    blueprint_compat = true,
    cost = 4,
    config = { extra = {mult = 0, mult_mod = 2} },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult, card.ability.extra.mult_mod} }
    end,
    calculate = function(self, card, context)
        if (context.buying_card or context.open_booster) and not context.blueprint then
            if context.card ~= card then
                SMODS.scale_card(card, {
                    ref_table = card.ability.extra,
                    ref_value = "mult",
                    scalar_value = "mult_mod",
                    message_key = "a_mult",
                    message_colour = G.C.MULT
                })
            end
        end
        if context.joker_main then
            return {
                mult = card.ability.extra.mult
            }
        end
    end
}


-- Takane
SMODS.Joker {
    key = "Takane",
    blueprint_compat = false,
    atlas = "allusionjokers",
    rarity = 1,
    cost = 4,
    pos = { x = 0, y = 4 },
    config = { extra = { reroll =  0 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.reroll } }
    end,
    calculate = function(self, card, context)
        if context.setting_blind then
            if G.GAME.dollars >= 2 then
                ease_dollars(-2)
                card.ability.extra.reroll =  card.ability.extra.reroll + 1
                return {
                message = localize("k_allsn_kappa"),
                colour = G.C.GREEN
            }
            end
        end
        if context.starting_shop and not context.blueprint then
            G.GAME.current_round.free_rerolls = G.GAME.current_round.free_rerolls + card.ability.extra.reroll
            calculate_reroll_cost(true)
        end
        if context.reroll_shop and not context.blueprint then
            if card.ability.extra.reroll > 0 then
                local reroll_id = G.GAME.current_round.reroll_cost_increase .. "_" .. G.GAME.current_round.free_rerolls
                if G.GAME.current_round.takane_last_reroll ~= reroll_id then
                    G.GAME.current_round.takane_last_reroll = reroll_id
                    card.ability.extra.reroll = card.ability.extra.reroll - 1
                    return {
                        message = "Used",
                        colour = G.C.GREEN
                    }
                end
            end
        end
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.current_round.free_rerolls = math.max(0, G.GAME.current_round.free_rerolls - card.ability.extra.reroll)
        calculate_reroll_cost(true)
    end

}

-- Sakuya
SMODS.Joker {
    key = "Sakuya",
    blueprint_compat = true,
    atlas = "allusionjokers",
    rarity = 1,
    cost = 5,
    pos = { x = 4, y = 0 },
    

    config = { extra = { mult = 5 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult} }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and next(SMODS.get_enhancements(context.other_card)) ~= nil then
            return {
                mult = card.ability.extra.mult
               
            }
        end
    end,

}

-- Nitori
SMODS.Joker{
    key = "Nitori",
    pos = { x = 1, y = 4 },
    atlas = "allusionjokers",
    rarity = 1,
    blueprint_compat = true,
    cost = 4,

    config = { extra = { cur_val = 0, req_val = 20}, },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.cur_val, card.ability.extra.req_val } }
    end,
    calculate = function(self, card, context)
        if context.discard then
            if not context.blueprint then
                card.ability.extra.cur_val = card.ability.extra.cur_val + 1
            end
            if card.ability.extra.cur_val >= card.ability.extra.req_val then
                if not context.blueprint then
                    card.ability.extra.cur_val = 0
                end
                SMODS.add_card({
                    set = "Enhanced",
                    area = G.hand
                })
                SMODS.calculate_effect({
                    message = "Recycled",
                    colour = G.C.RED
                }, context.blueprint_card or card)
                return {
                    remove = true
                }
            end
        end
    end


}

-- Hina Kagiyama
SMODS.Joker{
    key = "Hina",
    pos = { x = 3, y = 4 },
    atlas = "allusionjokers",
    rarity = 1,
    blueprint_compat = true,
    cost = 5,
    config = { extra = { mult = 10 , xodds = 2}, },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult,card.ability.extra.xodds} }
    end,
    calculate = function(self, card, context)
        if context.mod_probability and not context.blueprint then
            return {
                denominator = context.denominator + card.ability.extra.xodds
            }
        end
        if context.joker_main then
            return {
                mult =  card.ability.extra.mult
            }
        end
    end
}

-- Momoyo
SMODS.Joker{
    key = "Momoyo",
    pos = { x = 7, y = 4 },
    atlas = "allusionjokers",
    rarity = 1,
    blueprint_compat = false,
    cost = 5,
    config = { extra = { repetition = 1,}, },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_stone
        return { vars = { card.ability.extra.repetition},}
    end,
    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play then
            if SMODS.has_enhancement(context.other_card, "m_stone") then
                return {
                    message = localize("k_again_ex"),
                    repetitions = 1,
                    card = card
                }
            end
        end
    end
}

-- Suwako
SMODS.Joker{
    key = "suwako",
    pos = { x = 1, y = 0 },
    atlas = "allusionjokers",
    rarity = 1,
    blueprint_compat = true,
    cost = 3,

    config = { extra = { dollars = 2 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.dollars } }
    end,
    calc_dollar_bonus = function(self, card)
        return  G.GAME.current_round.hands_left * card.ability.extra.dollars or nil
    end
}

-- Shion
SMODS.Joker{
    key = "Shion",
    pos = { x = 6, y = 4 },
    atlas = "allusionjokers",
    rarity = 1,
    cost = 4,
    blueprint_compat = true,
    config = { extra = { chips = 100 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.chips - (G.GAME.dollars) } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            return{
                chips = card.ability.extra.chips - (G.GAME.dollars)
            } 
        end
    end
}

-- Reimu
SMODS.Joker{
    key = "reimu",
    pos = { x = 2, y = 0 },
    atlas = "allusionjokers",
    rarity = 1,
    blueprint_compat = true,
    cost = 3,

    config = { extra = { mult = 8 }, },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                mult =  G.GAME.current_round.hands_left * card.ability.extra.mult
            }
        end
    end
}

-- Flandre Scarlet
SMODS.Joker {
    key = "Flandre",
    pos = { x = 2, y = 4 },
    atlas = "allusionjokers",
    rarity = 1,
    blueprint_compat = true,
    cost = 4,
    config = { extra = { mult = 0, mult_mod = 3 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult, card.ability.extra.mult_mod} }
    end,
    calculate = function(self, card, context)
        if context.remove_playing_cards then
            for _, removed_card in ipairs(context.removed) do
                SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "mult",
                scalar_value = "mult_mod",
                message = "YUM",
                message_colour = G.C.RED
                })
            end
        end
        if context.joker_main then
            return {
                mult = card.ability.extra.mult
            }
        end
    end
}

-- Nue
SMODS.Joker{
    key = "nue",
    pos = { x = 5, y = 0 },
    atlas = "allusionjokers",
    rarity = 1,
    blueprint_compat = true,
    cost = 3,

    config = { extra = { mult = 3 , chips = 15 }, },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult , card.ability.extra.chips } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                mult =  card.ability.extra.mult * to_number(G.GAME.hands[context.scoring_name].level),
                chips = card.ability.extra.chips * to_number(G.GAME.hands[context.scoring_name].level),
               
            }
        end
    end
}

-- Chimata
SMODS.Joker {
    key = "Chimata",
    pos = { x = 4, y = 4 },
    atlas = "allusionjokers",
    rarity = 1,
    blueprint_compat = false,
    cost = 4,
    config = { extra = { value_mod = 2} },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.value_mod} }
    end,
    calculate = function(self, card, context)
    if context.reroll_shop and not context.blueprint then
        card.ability.extra_value = card.ability.extra_value + card.ability.extra.value_mod
        card:set_cost()
        return {
            message = localize('k_upgrade_ex'),
            colour = G.C.MONEY
        }
    end
end
}

-- Tewi
SMODS.Joker{
    key = "tewi",
    pos = { x = 3, y = 0 },
    atlas = "allusionjokers",
    rarity = 1,
    blueprint_compat = true,
    cost = 4,

    config = { extra = { xscore = 1.5 }, },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xscore } }
    end,
    calculate = function(self, card, context)
        if context.joker_main and G.GAME.current_round.hands_left == 0 then
            return {
                xscore = card.ability.extra.xscore,
               
            }
        end
    end
}

-- Koishi
SMODS.Joker{
    key = "koishi",
    pos = { x = 6, y = 0 },
    atlas = "allusionjokers",
    rarity = 1,
    blueprint_compat = true,
    cost = 5,

    config = { extra = { odds = 2 } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.c_fool
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'allsn_koishi')
        return { vars = { numerator, denominator } }
    end,

    calculate = function(self, card, context)
        if context.setting_blind and # G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit and
            SMODS.pseudorandom_probability(card, 'allsn_koishi', 1, card.ability.extra.odds) then
             G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
            G.E_MANAGER:add_event(Event({
                func = (function()
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            SMODS.add_card {
                                 key = 'c_fool',
                            }
                            G.GAME.consumeable_buffer = 0
                            return true
                        end
                    }))
                    SMODS.calculate_effect({ message = localize('k_plus_tarot'), colour = G.C.PURPLE },
                        context.blueprint_card or card)
                    return true
                end)
            }))

        end

    end,
}

-- Satori
SMODS.Joker{
    key = "satori",
    pos = { x = 7, y = 0 },
    atlas = "allusionjokers",
    rarity = 1,
    blueprint_compat = true,
    cost = 15,

    config = { extra = { odds = 4 } },
    loc_vars = function(self, info_queue, card)
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'allsn_satori')
        return { vars = { numerator, denominator } }
    end,

    calculate = function(self, card, context)
        if context.setting_blind and # G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit and
            SMODS.pseudorandom_probability(card, 'allsn_satori', 1, card.ability.extra.odds) then
             G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
            G.E_MANAGER:add_event(Event({
                func = (function()
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            SMODS.add_card {
                                 set = 'Spectral',
                            }
                            G.GAME.consumeable_buffer = 0
                            return true
                        end
                    }))
                    SMODS.calculate_effect({ message = localize('k_plus_tarot'), colour = G.C.PURPLE },
                        context.blueprint_card or card)
                    return true
                end)
            }))

        end

    end,
}

-- Yuuka
SMODS.Joker {
    key = "Yuuka",
    atlas = "allusionjokers",
    blueprint_compat = false,
    rarity = 1,
    cost = 4,
    pos = { x = 8, y = 0 },
    calculate = function(self, card, context)
        if context.mod_probability and not context.blueprint then
            return {
                numerator = context.numerator + 1
            }
        end
    end,

}

-- REimus Talisman
SMODS.Joker{
    key = "reimustalisman",
    pos = { x = 2, y = 1 },
    atlas = "allusionjokers",
    rarity = 2,
    blueprint_compat = true,
    cost = 7,

    config = { extra = { mult = 2 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            context.other_card.ability.perma_mult = (context.other_card.ability.perma_mult or 0) +
                card.ability.extra.mult
            return {
                message = localize('k_upgrade_ex'),
                colour = G.C.MULT
            }
        end
    end
}

--Melting Ice
SMODS.Joker{
    key = "meltingice",
    pos = { x = 0, y = 1 },
    atlas = "allusionjokers",
    rarity = 2,
    blueprint_compat = true,
    cost = 7,
  
   config = { extra = { xchips = 4, chip_mod = 0.1 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xchips, card.ability.extra.chip_mod } }
    end,
    calculate = function(self, card, context)
        if context.after and not context.blueprint then
            if card.ability.extra.xchips - card.ability.extra.chip_mod <= 0 then
                SMODS.destroy_cards(card, nil, nil, true)
                return {
                    message = localize('k_melted_ex'),
                    colour = G.C.CHIPS
                }
            else
                card.ability.extra.xchips = card.ability.extra.xchips - card.ability.extra.chip_mod
                return {
                    message = localize { type = 'variable', key = 'a_xchips_minus', vars = { card.ability.extra.chip_mod } },
                    colour = G.C.CHIPS
                }
            end
        end
        if context.joker_main then
            return {
                xchips = card.ability.extra.xchips
            }
        end
    end
}

-- Suwakos hat
SMODS.Joker{
    key = "suwakohat",
    pos = { x = 1, y = 1 },
    atlas = "allusionjokers",
    rarity = 2,
    blueprint_compat = false,
    cost = 7,

      config = { extra = { dollars = 2 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.dollars } }
    end,
    calculate = function(self, card, context)
        if context.setting_blind and context.blind.boss and not context.blueprint then
            local my_pos = nil
            for i = 1, #G.jokers.cards do
                if G.jokers.cards[i] == card then
                    my_pos = i
                    break
                end
            end
            if my_pos and G.jokers.cards[my_pos + 1] and not SMODS.is_eternal(G.jokers.cards[my_pos + 1], card) and not G.jokers.cards[my_pos + 1].getting_sliced then
                local sliced_card = G.jokers.cards[my_pos + 1]
                sliced_card.getting_sliced = true 
                G.GAME.joker_buffer = G.GAME.joker_buffer - 1
                G.E_MANAGER:add_event(Event({
                    func = function()
                        G.GAME.joker_buffer = 0
                        card.ability.extra.dollars = card.ability.extra.dollars + sliced_card.sell_cost * 1
                        card:juice_up(0.8, 0.8)
                        sliced_card:start_dissolve({ HEX("57ecab") }, nil, 1.6)
                        play_sound('slice1', 0.96 + math.random() * 0.08)
                        return true
                    end
                }))
                return {
                    message = localize('k_upgrade_ex'),
                    colour = G.C.ATTENTION,
                    no_juice = true
                }
            end
        end
       
    end,
    calc_dollar_bonus = function(self, card)
        return  card.ability.extra.dollars or nil
    end
}



-- Unidentified object
SMODS.Joker{
    key = "unidentifiedweapon",
    pos = { x = 5, y = 1 },
    atlas = "allusionjokers",
    rarity = 2,
    blueprint_compat = true,
    cost = 8,

    config = { extra = { xmult = 0.1 , xchips = 0.1 , initialmult = 1 }, },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult , card.ability.extra.xchips , card.ability.extra.initialmult } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                xchips = card.ability.extra.initialmult + card.ability.extra.xchips * to_number(G.GAME.hands[context.scoring_name].level),
                xmult = card.ability.extra.initialmult + card.ability.extra.xmult * to_number(G.GAME.hands[context.scoring_name].level),
               
            }
        end
    end
}



-- Carrot neclace
SMODS.Joker{
    key = "tewicarrot",
    pos = { x = 3, y = 1 },
    atlas = "allusionjokers",
    rarity = 2,
    blueprint_compat = true,
    cost = 7,

    config = { extra = { xscore = 1.3 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xscore } }
    end,
    calculate = function(self, card, context)
        if context.other_joker and context.other_joker:is_rarity("Common") then
            return {
                xscore = card.ability.extra.xscore,
                message_card = context.other_joker
            }
        end
    end,
}




-- Closed Third Eye
SMODS.Joker{
    key = "closedthirdeye",
    pos = { x = 6, y = 1 },
    atlas = "allusionjokers",
    rarity = 2,
    blueprint_compat = true,
    cost = 7,

    config = { extra = { Xchips = 1.5 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.Xchips } }
    end,
    calculate = function(self, card, context)
        if context.other_consumeable and context.other_consumeable.ability.set == 'Tarot' then
            return {
                x_chips = card.ability.extra.Xchips,
                message_card = context.other_consumeable
            }
        end
    end,
}

-- Galaxy Collapse
SMODS.Joker{
    key = "galaxycollapse",
    pos = { x = 5, y = 2 },
    atlas = "allusionjokers",
    rarity = "allsn_Scarce",
    blueprint_compat = false,
    cost = 15,

    config = { extra = { Xlevel = 2} },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.Xlevel } }
    end,
    calculate = function(self, card, context)
        if context.setting_blind and context.blind.boss and not context.blueprint then
            local _handname, _played = 'High Card', -1
            for hand_key, hand in pairs(G.GAME.hands) do
                if hand.played > _played then
                    _played = hand.played
                    _handname = hand_key
                end
            end
            local most_played = _handname
            return {
                SMODS.upgrade_poker_hands ({hands = {most_played}, level_up = to_number(G.GAME.hands[most_played].level)* (card.ability.extra.Xlevel - 1) , from = card})
            }
         end
    end
}


-- Kero 9 Destiny
SMODS.Joker{
    key = "kero_9_destiny",
    pos = { x = 1, y = 2 },
    atlas = "allusionjokers",
    rarity = 3,
    blueprint_compat = true,
    cost = 9,

    config = { extra = { repetitions = 1 , Extra = 99 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { math.floor(card.ability.extra.repetitions + G.GAME.dollars * 1 / card.ability.extra.Extra), card.ability.extra.Extra  } }
    end,
    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play and context.other_card:get_id() == 9 then
            return {
                repetitions = card.ability.extra.repetitions + G.GAME.dollars * 1 / card.ability.extra.Extra 

            }
        end
    end,
}

-- Funky 9
SMODS.Joker{
    key = "Funky_9",
    pos = { x = 0, y = 2 },
    atlas = "allusionjokers",
    rarity = 3,
    blueprint_compat = true,
    cost = 9,

    config = { extra = { Xchips = 2} },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.Xchips } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and context.other_card:get_id() == 9 then
            return {
                xchips = card.ability.extra.Xchips
            }
        end
    end
}

-- The closed eyes of love
SMODS.Joker {
    key = "Closed_Eyes_OF_Love",
    blueprint_compat = false,
    atlas = "allusionjokers",
    rarity = "allsn_Scarce",
    cost = 15,
    pos = { x = 6, y = 2 },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { key = 'e_negative_consumable', set = 'Edition', config = { extra = 1 } }
    end,
    calculate = function(self, card, context)
        if context.using_consumeable and not context.blueprint and context.consumeable.ability.set == 'Tarot' and context.consumeable.edition == nil then
            G.E_MANAGER:add_event(Event({
                func = (function()
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            local c = SMODS.add_card{ edition = "e_negative", set = "Tarot"}
                            return true
                        end
                    }))
                    SMODS.calculate_effect({ message = localize('k_plus_tarot'), colour = G.C.PURPLE },
                        context.blueprint_card or card)
                    return true
                end)
            }))
            return nil, true -- This is for Joker retrigger purposes
        end
    end,
}


-- Hakurei Shrine
SMODS.Joker {
    key = "Hakurei_Shrine",
    blueprint_compat = true,
    atlas = "allusionjokers",
    rarity = 3,
    cost = 10,
    pos = { x = 2, y = 2 },

    config = { extra = { Xmult = 0.1 } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_mult
        return { vars = { card.ability.extra.Xmult } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and SMODS.has_enhancement(context.other_card, 'm_mult') then
            context.other_card.ability.perma_x_mult = (context.other_card.ability.perma_x_mult or 0) + card.ability.extra.Xmult
            return {
                message = localize('k_upgrade_ex'),
                colour = G.C.MULT
            }
        end
    end,

}

-- Endless Tewi-Ma PArk 
SMODS.Joker{
    key = "Endless_Tewi_Ma_Park",
    pos = { x = 3, y = 2 },
    atlas = "allusionjokers",
    rarity = 3,
    blueprint_compat = true,
    cost = 8,

    config = { extra = { xscoremod = 0.5  }, },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xscoremod ,
         1 + ( G.GAME.current_round.hands_played +  G.GAME.current_round.discards_used )  * card.ability.extra.xscoremod, 
     } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                xscore = 1 + ( G.GAME.current_round.hands_played +  G.GAME.current_round.discards_used )  * card.ability.extra.xscoremod,
            }
        end
    end
}


-- Third Eye
SMODS.Joker{
    key = "Third_Eye",
    pos = { x = 7, y = 1 },
    atlas = "allusionjokers",
    rarity = 2,
    blueprint_compat = true,
    cost = 7,

    config = { extra = { dollars = 5 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.dollars} }
    end,
    calculate = function(self, card, context)
        if context.other_consumeable and context.other_consumeable.ability.set == 'Spectral' then
          G.GAME.dollar_buffer = (G.GAME.dollar_buffer or 0) + card.ability.extra.dollars
            return {
                dollars = card.ability.extra.dollars,
                message_card = context.other_consumeable,
                func = function() -- This is for timing purposes, it runs after the dollar manipulation
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            G.GAME.dollar_buffer = 0
                            return true
                        end
                    }))
                end
            }
        end
    end,
}

-- Third Eye Tango
SMODS.Joker{
    key = "Third_Eye_Tango",
    pos = { x = 7, y = 2 },
    atlas = "allusionjokers",
    rarity = "allsn_Scarce",
    blueprint_compat = true,
    cost = 15,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { key = 'e_negative_consumable', set = 'Edition', config = { extra = 1 } }
    end,

    calculate = function(self, card, context)
        if context.setting_blind then
            G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
            G.E_MANAGER:add_event(Event({
                func = (function()
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            SMODS.add_card {
                                set = 'Spectral', 
                                edition = 'e_negative',
                            }
                            G.GAME.consumeable_buffer = 0
                            return true
                        end
                    }))
                    SMODS.calculate_effect({ message = localize('k_plus_spectral'), colour = G.C.PURPLE },
                        context.blueprint_card or card)
                    return true
                end)
            }))
            return nil, true 
        end
    end,

}

-- Aleph 0
SMODS.Joker{
    key = "Aleph_0",
    pos = { x = 9, y = 0 },
    atlas = "allusionjokers",
    rarity = 3,
    blueprint_compat = true,
    cost = 10,

    config = { extra = { Power = 0.25 }, },
    loc_vars = function(self, info_queue, card)
        return { vars = { 1 + card.ability.extra.Power} }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                mult = mult*(mult * card.ability.extra.Power ),
            }
        end
    end
}

-- Garden of the sun
SMODS.Joker {
    key = "Garden_of_sun",
    atlas = "allusionjokers",
    blueprint_compat = false,
    rarity = 3,
    cost = 4,
    pos = { x = 8, y = 2 },
    calculate = function(self, card, context)
        if context.mod_probability and not context.blueprint then
            return {
                numerator = context.numerator * 4
            }
        end
    end,

}

-- Parasol
SMODS.Joker {
    key = "Parasol",
    atlas = "allusionjokers",
    blueprint_compat = true,
    rarity = 2,
    cost = 6,
    pos = { x = 8, y = 1 },
    config = { extra = { odds = 1 }, },
    loc_vars = function(self, info_queue, card)
        local num, denom = SMODS.get_probability_vars(card, 3, card.ability.extra.odds, 'allsn_Parasol')
        return { vars = { num, denom ,  math.floor((math.log(1 / num) / math.log(0.5)) + 1) }}
    end,
    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play and context.other_card == context.scoring_hand[1]  then
            local count = 1
            local R = 0
            while SMODS.pseudorandom_probability(card, 'allsn_Parasol', 3, count) do
                count = count * 2
                R = R + 1
            end
            return {
                repetitions = R,
            }
        end
    end,
}



-- The ice fairy
SMODS.Joker {
    key = "The_Ice_Fairy",
    atlas = "allusionjokers",
    blueprint_compat = true ,
    rarity = "allsn_Scarce",
    cost = 4,
    pos = { x = 0, y = 3 },
    config = { extra = { chips = 0, chip_mod = 9 , convert = 1 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.chips, card.ability.extra.chip_mod , card.ability.extra.convert, (1 + card.ability.extra.chips *( card.ability.extra.convert / 100))} }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and context.other_card:get_id() == 9 and not context.blueprint then
            card.ability.extra.chips = card.ability.extra.chips + card.ability.extra.chip_mod

            return {
                message = localize('k_allsn_funky'),
                colour = G.C.CHIPS,
                message_card = card
            }
        end
        if context.joker_main then
            return {
                chips = card.ability.extra.chips,
                xchips =  (1 + card.ability.extra.chips *(card.ability.extra.convert / 100))
            }
        end
    end,

}



-- Maids Knives
SMODS.Joker {
    key = "Maids_Knives",
    blueprint_compat = false,
    atlas = "allusionjokers",
    rarity = 2,
    cost = 6,
    pos = { x = 4, y = 1 },
    calculate = function(self, card, context)
        if context.destroy_card and not context.blueprint then
            if #context.full_hand == 1 and context.destroy_card == context.full_hand[1] and next(SMODS.get_enhancements(context.full_hand[1])) ~= nil and G.GAME.current_round.hands_played == 0 then  
                local random_edition = SMODS.poll_edition { key = "modprefix_seed", guaranteed = true }
                local random_seal = SMODS.poll_seal {key = "modprefix_seed", guaranteed = true}
                G.E_MANAGER:add_event(Event({
                    func = (function()
                        SMODS.add_card {
                            set = 'Base',
                            edition = random_edition,
                            seal = random_seal
                            
                        }
                        return true
                    end)
                }))
                return {
                    message = localize('k_allsn_enhanced'),
                    colour = G.C.SECONDARY_SET.Enhanced,
                    remove = true,
                }
            end
        end
    end,
}

-- Knights Of Nights
SMODS.Joker {
    key = "Knights_Of_Nights",
    blueprint_compat = true,
    atlas = "allusionjokers",
    rarity = 3,
    cost = 10,
    pos = { x = 4, y = 2 },
    calculate = function(self, card, context)
        if context.before and not context.blueprint then
            for _, scored_card in ipairs(context.scoring_hand) do
                if next(SMODS.get_enhancements(scored_card)) == nil then
                    local random_enhancement = SMODS.poll_enhancement {key = "modprefix_seed", guaranteed = true} 
                    scored_card:set_ability(random_enhancement, nil, true)
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            scored_card:juice_up()
                            return true
                        end
                    }))
                end
                
            end
          
            return {
                message = localize('k_allsn_enhanced'),
                colour = G.C.SECONDARY_SET.Enhanced,
            }
            
        end
    end
}

-- RAyvenz Alcario
SMODS.Joker {
    key = "RV",
    blueprint_compat = true,
    atlas = "allusionjokers",
    rarity = "allsn_Bisakol",
    cost = 10,
    pos = { x = 9, y = 1 },
    config = { extra = { retriggers = 1 }},
    loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.retriggers } }
	end,
    print ("S"),
	calculate = function(self, card, context)
        print ("DADA")
		if context.retrigger_joker_check then
            print ("DA")
            local my_pos = nil
            for i = 1, #G.jokers.cards do
                if G.jokers.cards[i] == card then
                    my_pos = i
                    break
                end
            end
            print (my_pos)
			if context.other_card == G.jokers.cards[my_pos + 1] or context.other_card == G.jokers.cards[my_pos - 1] then
                print ("works")
				return {
					message = localize("k_allsn_putangina"),
                    print("Q"),
					repetitions = 1,
					card = card,
				}
			else
				return nil, true
			end
		end
	end,
}

-- Lily padding
SMODS.Joker {
    key = "Lily_Padding",
    blueprint_compat = true,
    atlas = "allusionjokers",
    rarity = 2,
    cost = 7,
    pos = { x = 1, y = 3 },
     config = { extra = { dollars =  1 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.dollars, 1 + (G.GAME.skips * 3) } }
    end,
     calc_dollar_bonus = function(self, card)
        return  card.ability.extra.dollars + (G.GAME.skips * 3)  or nil
    end
}



-- Kappa buisness
SMODS.Joker{
    key = "Kappa_Business",
    pos = { x = 0, y = 5 },
    atlas = "allusionjokers",
    rarity = 2,
    blueprint_compat = true,
    cost = 6,

    config = { extra = { xmult = 1 , xmult_mod = 0.2 , req_dollars = 5}, },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult, card.ability.extra.xmult_mod , card.ability.extra.req_dollars} }
    end,
    calculate = function(self, card, context)
        if context.setting_blind then
            if G.GAME.dollars >= card.ability.extra.req_dollars then
                ease_dollars(-card.ability.extra.req_dollars)
                SMODS.scale_card(card, {
                    ref_table = card.ability.extra,
                    ref_value = "xmult",
                    scalar_value = "xmult_mod",
                    message = localize("k_allsn_kappa"),
                    message_colour = G.C.GREEN
                })

            end
        end
        if context.joker_main then
            return {
                xmult = card.ability.extra.xmult,
                
               
            }
        end
    end
}


-- High-tech KaAppgrade
SMODS.Joker {
    key = "HT_kappgrade",
    pos = { x = 1, y = 5 },
    atlas = "allusionjokers",
    rarity = 2,
    blueprint_compat = true,
    cost = 6,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            if context.other_card == context.scoring_hand[1] then
                local scored_card = context.scoring_hand[1]
                if next(SMODS.get_enhancements(scored_card)) == nil then
                    SMODS.calculate_effect({
                        message = "Enhanced",
                        colour = G.C.SECONDARY_SET.Enhanced
                    }, card)
                    local random_enhancement = SMODS.poll_enhancement { key = "modprefix_seed", guaranteed = true }
                    scored_card:set_ability(random_enhancement, nil, true)
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            scored_card:juice_up()
                            return true
                        end
                    }))
                elseif not scored_card.edition then
                    SMODS.calculate_effect({
                        message = "Editioned",
                        colour = G.C.SECONDARY_SET.Enhanced
                    }, card)
                    local random_edition = poll_edition("modprefix_seed", nil, true, true)
                    scored_card:set_edition(random_edition, true)
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            scored_card:juice_up()
                            return true
                        end
                    }))
                elseif not scored_card.seal then
                    SMODS.calculate_effect({
                        message = "Sealed",
                        colour = G.C.SECONDARY_SET.Enhanced
                    }, card)
                    local random_seal = SMODS.poll_seal({ key = "modprefix_seed", guaranteed = true })
                    scored_card:set_seal(random_seal, true)
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            scored_card:juice_up()
                            return true
                        end
                    }))
                end
               
            end
        end
    end

}






-- Stacking Misfortune
SMODS.Joker{
    key = "Stacking_Misfortune",
    pos = { x = 3, y = 5 },
    atlas = "allusionjokers",
    rarity = 2,
    blueprint_compat = true,
    cost = 6,

    config = { extra = { xmult = 1 , xmult_mod = 0.1}, },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult, card.ability.extra.xmult_mod } }
    end,
    calculate = function(self, card, context)
        if context.pseudorandom_result and not context.result and not context.blueprint then
            SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "xmult",
                scalar_value = "xmult_mod",
                message = localize("k_allsn_misfortune"),
                message_colour = G.C.BLACK
            })
        end
        if context.joker_main then
            return {
                xmult = card.ability.extra.xmult,
                
               
            }
        end
    end
}

-- Aquatic Engineer
SMODS.Joker {
    key = "Aquatic_Engineer",
    pos = { x = 1, y = 6 },
    atlas = "allusionjokers",
    rarity = 2,
    blueprint_compat = true,
    cost = 7,
    config = { extra = { odds = 2 } },
    loc_vars = function(self, info_queue, card)
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'allsn_Aquatic_Engineer')
        return { vars = { numerator, denominator } }
    end,
    calculate = function(self, card, context)
        if context.remove_playing_cards then
            local copied_cards = {}
            local target_area = (G.hand and #G.hand.cards > 0) and G.hand or G.deck

            for _, removed_card in ipairs(context.removed) do
                if SMODS.pseudorandom_probability(card, 'allsn_Aquatic_Engineer', 1, card.ability.extra.odds) then
                    local copy = SMODS.copy_card(removed_card, { area = target_area })
                    copy:start_materialize(nil, #copied_cards > 0)
                    table.insert(copied_cards, copy)
                end
            end

            if #copied_cards > 0 then
                SMODS.calculate_context({ playing_card_added = true, cards = copied_cards })
                return {
                    message = localize('k_copied_ex'),
                    colour = G.C.BLUE
                }
            end
        end
    end
}



-- Mysterious Bat Wings
SMODS.Joker {
    key = "Mysterious_Bat_Wings",
    pos = { x = 2, y = 5 },
    atlas = "allusionjokers",
    rarity = 2,
    blueprint_compat = false,
    cost = 6,
    config = { extra = { charges = 3} },
    loc_vars = function(self, info_queue, card)
        local suit = (G.GAME.current_round.flandre or {}).suit or 'Spades'
        return {
            vars = {
                card.ability.extra.charges,
                localize(suit, 'suits_singular'),
                colours = { G.C.SUITS[suit] or G.C.SPADES }
            }
        }
    end,
    calculate = function(self, card, context)
        if context.starting_shop and not context.blueprint then
            card.ability.extra.charges = 3
        end
        if context.discard and not context.blueprint and not context.other_card.debuff then
            local target_suit = (G.GAME.current_round.flandre or {}).suit or 'Spades'
            if card.ability.extra.charges > 0 and not context.other_card.allsn_bat_destroyed and context.other_card:is_suit(target_suit) then
                context.other_card.allsn_bat_destroyed = true
                card.ability.extra.charges = card.ability.extra.charges - 1
                return {
                    remove = true,
                    message = "Destroyed!",
                    colour = G.C.RED
                }
            end
        end
    end
}
local function reset_flandre()
    G.GAME.current_round.flandre = { suit = 'Spades' }
    local valid_flandre_card = {}
    for _, playing_card in ipairs(G.playing_cards) do
        if not SMODS.has_no_suit(playing_card) then
            valid_flandre_card[#valid_flandre_card + 1] = playing_card
        end
    end
    local flandre_card = pseudorandom_element(valid_flandre_card,
        'allsn_flandre' .. G.GAME.round_resets.ante)
    if flandre_card then
        G.GAME.current_round.flandre.suit = flandre_card.base.suit
    end
end

function SMODS.current_mod.reset_game_globals(run_start)
    reset_flandre()
end

-- U.N Owen was her
SMODS.Joker {
    key = "UN_Owen",
    pos = { x = 2, y = 6 },
    atlas = "allusionjokers",
    rarity = 3,
    blueprint_compat = true,
    cost = 10,
    config = { extra = { 
        xmult = 1,
        xchips = 1,
        xscore = 1,
        money = 0,
        stat_mod = 0.2,
        money_mod = 2
    } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult, card.ability.extra.xchips, card.ability.extra.xscore, card.ability.extra.money} }
    end,
    calculate = function(self, card, context)
        if context.remove_playing_cards and not context.blueprint then
            for _, removed_card in ipairs(context.removed) do
                local rand = pseudorandom('allsn_U.N_Owen', 1, 4)
                if rand == 1 then
                    SMODS.scale_card(card, {
                    ref_table = card.ability.extra,
                    ref_value = "xmult",
                    scalar_value = "stat_mod",
                    message = "Upgrade",
                    message_colour = G.C.RED
                    })
                elseif rand == 2 then
                    SMODS.scale_card(card, {
                    ref_table = card.ability.extra,
                    ref_value = "xchips",
                    scalar_value = "stat_mod",
                    message = "Upgrade",
                    message_colour = G.C.BLUE
                    })
                elseif rand == 3 then
                    SMODS.scale_card(card, {
                    ref_table = card.ability.extra,
                    ref_value = "xscore",
                    scalar_value = "stat_mod",
                    message = "Upgrade",
                    message_colour = G.C.PURPLE
                    })
                elseif rand == 4 then
                    SMODS.scale_card(card, {
                    ref_table = card.ability.extra,
                    ref_value = "money",
                    scalar_value = "money_mod",
                    message = "Upgrade",
                    message_colour = G.C.GOLD
                    })
                end
            end
        end
        if context.joker_main then
            return {
                xmult = card.ability.extra.xmult,
                xchips = card.ability.extra.xchips,
                xscore = card.ability.extra.xscore,
            }
        end
    end,
    calc_dollar_bonus = function(self, card)
        if card.ability.extra.money > 0 then
            return card.ability.extra.money
        end
    end
}



-- Rainbow market
SMODS.Joker {
    key = "Rainbow_Market",
    pos = { x = 4, y = 5 },
    atlas = "allusionjokers",
    rarity = 2,
    blueprint_compat = false,
    cost = 6,
    config = { extra = { value_mod = 1} },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.value_mod} }
    end,
    calculate = function(self, card, context)
        if context.selling_card and context.card ~= card and context.card.ability.set == 'Joker' then
            for i = 1, #G.jokers.cards do
                local j = G.jokers.cards[i]
                if j ~= context.card then
                    j.ability.extra_value = (j.ability.extra_value or 0) + card.ability.extra.value_mod
                    j:set_cost()
                    card_eval_status_text(j, 'extra', nil, nil, nil, {
                        message = "Value Up",
                        colour = G.C.GOLD
                    })
                end
            end
        end
    end
}

-- Chimata Tenkyuu
SMODS.Joker {
    key = "Where_Is_That_Bustling_Marketplace",
    pos = { x = 4, y = 6 },
    atlas = "allusionjokers",
    rarity = 3,
    blueprint_compat = false,
    cost = 10,
    config = { extra = { value_mod = 5, stat_mod = 2} },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.value_mod , card.ability.extra.stat_mod, card.sell_cost * card.ability.extra.stat_mod} }
    end,
    calculate = function(self, card, context)
        if context.end_of_round and context.main_eval and not context.blueprint then
            card.ability.extra_value = card.ability.extra_value + card.ability.extra.value_mod
            card:set_cost()
            return{
                message = "Value Up",
                colour = G.C.GOLD,
            }
        end
        if context.selling_self then
            local my_pos = nil
            for i = 1, #G.jokers.cards do
                if G.jokers.cards[i] == card then
                    my_pos = i
                    break
                end
            end
            local right_joker = my_pos and G.jokers.cards[my_pos + 1]
            if right_joker then
                Allsn.manipulate_card(right_joker, { value = 1 + ((card.sell_cost*card.ability.extra.stat_mod)/100)})
                card_eval_status_text(right_joker, 'extra', nil, nil, nil, {
                    message = "Stats Up!",
                    colour = G.C.MULT
                })
            end
        end
    end
}

-- Clubs are Scary
SMODS.Joker {
    key = "Clubs_Are_Scary",
    pos = { x = 9, y = 3 },
    atlas = "allusionjokers",
    rarity = 2,
    blueprint_compat = true,
    cost = 6,
    config = { extra = {mult = 0, mult_mod = 1} },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult, card.ability.extra.mult_mod} }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and not context.blueprint then
            if not context.other_card:is_suit("Clubs") then
                SMODS.scale_card(card, {
                    ref_table = card.ability.extra,
                    ref_value = "mult",
                    scalar_value = "mult_mod",
                    message_key = "a_mult",
                    message_colour = G.C.MULT
                })
            elseif card.ability.extra.mult > 0 then
                card.ability.extra.mult = 0
                SMODS.calculate_effect({
                    message = "Kowai",
                    colour = G.C.BLACK
                }, card)
            end
        end
        if context.joker_main  then
            return {
                mult = card.ability.extra.mult
            }
        end
    end
}

-- feathered folding fan
SMODS.Joker {
    key = "Folding_Fan",
    pos = { x = 5, y = 5 },
    atlas = "allusionjokers",
    rarity = 2,
    blueprint_compat = true,
    cost = 6,
    calculate = function(self, card, context)
        if  context.buying_card and context.card ~= card  then
            local my_pos = nil
            for i = 1, #G.jokers.cards do
                if G.jokers.cards[i] == (context.blueprint_card or card )then
                    my_pos = i
                    break
                end
            end
            local left_joker =  my_pos and G.jokers.cards[my_pos - 1]
            if  left_joker then
                left_joker.ability.extra_value = left_joker.ability.extra_value + context.card.cost
                left_joker:set_cost()
                context.card.ability.extra_value =  context.card.ability.extra_value - context.card.sell_cost
                context.card:set_cost()
                SMODS.calculate_effect({
                    message = "Transfer",
                    colour = G.C.MULT
                }, card)
                SMODS.calculate_effect({
                    message = "Value Up!",
                    colour = G.C.GOLD
                }, left_joker)
            end
        end
    end
}


-- Egoistic flower
SMODS.Joker{
    key = "Egoistic_Flowers_Joon",
    pos = { x = 5, y = 6 },
    atlas = "allusionjokers",
    rarity = 3,
    blueprint_compat = true,
    cost = 10,

    config = { extra = { xmult = 0.1 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult } }
    end,
    calculate = function(self, card, context)
        if context.other_joker  then
            return {
                xmult = 1+ (card.ability.extra.xmult * context.other_joker.sell_cost),
                message_card = context.other_joker
            }
        end
    end,
}

-- All Seeing Eye
SMODS.Joker{
    key = "All_Seeing_Eye",
    pos = { x = 7 , y = 3 },
    atlas = "allusionjokers",
    rarity = 2,
    blueprint_compat = true,
    cost = 7, 
    loc_vars = function(self, info_queue, card)
    local vars = {}
    local colours = {}

    local rank_shorts = {
        ["10"] = "10", Jack = "J", Queen = "Q", King = "K", Ace = "A"
    }
    local suit_shorts = {
        Spades = "S", Hearts = "H", Clubs = "C", Diamonds = "D"
    }
    local enh_colours = {
        m_bonus = G.C.CHIPS,
        m_mult  = G.C.MULT,
        m_wild  = G.C.SUITS.Hearts,
        m_glass = G.C.UI.TEXT_INACTIVE,
        m_steel = G.C.UI.TEXT_INACTIVE,
        m_gold  = G.C.MONEY,
        m_lucky = G.C.GREEN
    }
    local deck = (G.deck and G.deck.cards) or {}
    local count = #deck
    for i = 1, 10 do
        local base = (i - 1) * 4
        local c = deck[count - i + 1]
        for offset = 1, 4 do
            vars[base + offset] = ""
            colours[base + offset] = G.C.UI.TEXT_INACTIVE
        end
        if c then
            if SMODS.has_no_rank(c) and SMODS.has_no_suit(c) then
                local center_key = c.config and c.config.center and c.config.center.key
                local name = center_key and localize({ type = "name_text", set = "Enhanced", key = center_key }) or "Stone"
                vars[base + 1] = (name:gsub(" Card$", ""))
                colours[base + 1] = G.C.UI.TEXT_INACTIVE
            else
                local raw_rank = SMODS.has_no_rank(c) and "?" or (c.base.value or "?")
                local r = rank_shorts[raw_rank] or tostring(raw_rank):sub(1, 2)

                local raw_suit = SMODS.has_no_suit(c) and "?" or (c.base.suit or "?")
                local s = suit_shorts[raw_suit] or tostring(raw_suit):sub(1, 2)

                vars[base + 1] = r .. s
                colours[base + 1] = (not SMODS.has_no_suit(c) and G.C.SUITS[c.base.suit]) or G.C.UI.TEXT_INACTIVE
            end
            if not (SMODS.has_no_rank(c) and SMODS.has_no_suit(c)) then
                local enhancements = SMODS.get_enhancements(c)
                local enh_list = {}
                local first_key = nil
                for enh_key, _ in pairs(enhancements) do
                    first_key = first_key or enh_key
                    local enh_name = localize({ type = "name_text", set = "Enhanced", key = enh_key })
                    if enh_name == "ERROR" then
                        enh_name = (G.P_CENTERS[enh_key] and G.P_CENTERS[enh_key].name) or enh_key
                    end
                    table.insert(enh_list, (enh_name:gsub(" Card$", "")))
                end
                if #enh_list > 0 then
                    vars[base + 2] = " [" .. table.concat(enh_list, "/") .. "]"
                    colours[base + 2] = enh_colours[first_key] or G.C.SECONDARY_SET.Enhanced
                end
            end
            if c.edition and c.edition.key then
                local ed_name = localize({ type = "name_text", set = "Edition", key = c.edition.key })
                vars[base + 3] = " (" .. ed_name .. ")"
                colours[base + 3] = (c.edition.type == "foil" and G.C.CHIPS)
                    or (c.edition.type == "holo" and G.C.MULT)
                    or (c.edition.type == "polychrome" and G.C.RARITY[3])
                    or G.C.DARK_EDITION
            end
            if c.seal then
                local seal_obj = G.P_SEALS[c.seal]
                local seal_key = (seal_obj and seal_obj.key) or (c.seal:lower() .. "_seal")
                local seal_name = localize({ type = "name_text", set = "Other", key = seal_key })
                seal_name = (seal_name == "ERROR") and c.seal or (seal_name:gsub(" Seal$", ""))
                vars[base + 4] = " <" .. seal_name .. ">"
                colours[base + 4] = (seal_obj and seal_obj.badge_colour) or G.C.ATTENTION
            end
        end
    end
    if count == 0 then
        vars[1] = "None"
    end
    vars.colours = colours
    return { vars = vars }
end,
}

-- Fortune Bunny
SMODS.Joker{
    key = "Fortune_Bunny",
    pos = { x = 3, y = 3 },
    atlas = "allusionjokers",
    rarity = 2,
    cost = 6,
    blueprint_compat = true,

    config = { extra = { odds = 8 } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_lucky
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "allsn_fortune_bunny")
        return { vars = { numerator, denominator } }
    end,

    calculate = function(self, card, context)
        if context.before and not context.blueprint then
            local converted = false
            for _, scored_card in ipairs(context.scoring_hand) do
                if SMODS.pseudorandom_probability(card, "allsn_fortune_bunny", 1, card.ability.extra.odds) then
                    scored_card:set_ability("m_lucky", nil, true)
                    converted = true
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            scored_card:juice_up()
                            return true
                        end
                    }))
                end
            end

            if converted then
                return {
                    message = "TE~",
                    colour = G.C.CHIPS
                }
            end
        end
    end
}

-- Dark Side of fate
SMODS.Joker{
    key = "DSOF",
    pos = { x = 3, y = 6 },
    atlas = "allusionjokers",
    rarity = "allsn_Scarce",
    cost = 15,
    config = { extra = { odds = 5, max_rep = 5 } },
    blueprint_compat = true,

    loc_vars = function(self, info_queue, card)
        local numerator, denominator = SMODS.get_probability_vars(card, 4, card.ability.extra.odds, "DSOF")
        return { vars = { numerator, denominator , card.ability.extra.max_rep } }
    end,
    calculate = function(self, card, context)

        if context.retrigger_joker_check and not context.retrigger_joker then
            local my_pos = nil
            for i = 1, #G.jokers.cards do
                if G.jokers.cards[i] == card then
                    my_pos = i
                    break
                end
            end
            if my_pos and (context.other_card == G.jokers.cards[my_pos - 1] or context.other_card == G.jokers.cards[my_pos + 1]) then
                local reps = 0
                for i = 1,card.ability.extra.max_rep do
                    reps = i
                    if SMODS.pseudorandom_probability(card, "DSOF", 4, card.ability.extra.odds) then
                        break
                    end
                end
                return {
                    message = localize('k_again_ex'),
                    colour = G.C.BLACK,
                    repetitions = reps,
                    card = card
                }
            end
        end
    end
    
}

-- Heian alien
SMODS.Joker{
    key = "Heian_Alien",
    pos = { x = 5, y = 3 },
    atlas = "allusionjokers",
    rarity = 3,
    cost = 10,
    blueprint_compat = true,
    config = { extra = { upgrade = 2 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.upgrade } }
    end,
    calculate = function(self, card, context)
        if context.selling_card and context.card ~= card and context.card.ability.set == "Planet" then
            local most_played = "High Card"
            local max_played = -1
            for _, hand_name in ipairs(G.handlist) do
                local hand = G.GAME.hands[hand_name]
                if hand and hand.visible and hand.played > max_played then
                    most_played = hand_name
                    max_played = hand.played
                end
            end
            SMODS.smart_level_up_hand(card, most_played, false, card.ability.extra.upgrade)
        end
    end
}

-- Hartmann's Youkai Girl
SMODS.Joker{
    key = "Hartmans_Youkai_Girl",
    pos = { x = 6, y = 3 },
    atlas = "allusionjokers",
    rarity = 3,
    cost = 10,
    blueprint_compat = false,
    calculate = function(self, card, context)
        if not context.blueprint and (context.starting_shop or context.reroll_shop or context.open_booster or context.card_added) then
            G.E_MANAGER:add_event(Event({
                func = function()
                    Allsn.update_all_tarots(2, false)
                    return true
                end
            }))
        end
    end,
    add_to_deck = function(self, card, from_debuff)
        Allsn.update_all_tarots(2, false)
    end,
    remove_from_deck = function(self, card, from_debuff)
        if card.allsn_reverted then return end
        card.allsn_reverted = true
        if #SMODS.find_card("j_allsn_Hartmans_Youkai_Girl") <= 1 then
            Allsn.update_all_tarots(nil, true)
        end
    end

}


-- OOps! Bad Luck
SMODS.Joker{
    key = "Oops_Bad_Luck",
    pos = { x = 6, y = 5 },
    atlas = "allusionjokers",
    rarity = 2,
    blueprint_compat = false,
    cost = 2,
    config = { extra = { xodds = 2}, },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xodds} }
    end,
    calculate = function(self, card, context)
        if context.mod_probability and not context.blueprint then
            return {
                denominator = context.denominator * card.ability.extra.xodds
            }
        end
    end
}

-- God of Poverty
SMODS.Joker{
    key = "God_Of_Poverty",
    pos = { x = 6, y = 6 },
    atlas = "allusionjokers",
    rarity = 3,
    blueprint_compat = false,
    cost = 9,
    config = { extra = { repetition = 2,}, },
    loc_vars = function(self, info_queue, card)
        local active = G.GAME and G.GAME.dollars <= 10
        return { vars = { card.ability.extra.repetition},
        main_end = Allsn.create_active_box(active,"Active","Inactive")
    }
    end,
    calculate = function(self, card, context)
    if G.GAME.dollars <= 10 then
        if context.cardarea == G.hand and context.repetition and not context.repetition_only then
        return {
            message = localize("k_again_ex"),
            repetitions = card.ability.extra.repetition,
            card = card
        }
        end
    end
end
}


-- Mine Buster
SMODS.Joker{
    key = "Mine_Buster",
    pos = { x = 7, y = 5 },
    atlas = "allusionjokers",
    rarity = 2,
    blueprint_compat = true,
    cost = 6,
    config = { extra = { odds = 2, dollars = 2}, },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_stone
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "allsn_mine_buster")
        return { vars = {numerator,denominator,card.ability.extra.dollars},}
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            if SMODS.has_enhancement(context.other_card,"m_stone") then
                if SMODS.pseudorandom_probability(card, "allsn_mine_buster", 1, card.ability.extra.odds) then
                    return{
                        dollars = card.ability.extra.dollars,
                    }
                end   
            end
        end
    end
}

-- Dragon_King-Slaying_Princess
SMODS.Joker{
    key = "Dragon_King_Slaying_Princess",
    pos = { x = 7, y = 6 },
    atlas = "allusionjokers",
    rarity = 3,
    blueprint_compat = true,
    cost = 11,
    config = { extra = {xchips = 1}, },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_stone
        return { vars = {card.ability.extra.xchips},}
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            if SMODS.has_enhancement(context.other_card,"m_stone") then
                return{
                    xchips = 1 + ( context.other_card:get_chip_bonus() * (100/card.ability.extra.xchips))
                }
            end
        end
    end
}

