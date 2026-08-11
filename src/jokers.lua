-- Rounding to decimal point
function roundToPlaces(num, places)
    local mult = 10^(places or 0)
    return math.floor(num * mult + 0.5) / mult
end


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
                -- See note about SMODS Scaling Manipulation on the wiki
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
                sliced_card.getting_sliced = true -- Make sure to do this on destruction effects
                G.GAME.joker_buffer = G.GAME.joker_buffer - 1
                G.E_MANAGER:add_event(Event({
                    func = function()
                        G.GAME.joker_buffer = 0
                        -- See note about SMODS Scaling Manipulation on the wiki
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
    rarity = "allsn_Touhou",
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

    config = { extra = { repetitions = 1 , Extra = 90 } },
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
    rarity = "allsn_Touhou",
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
    rarity = "allsn_Touhou",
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

-- The ice fairy
SMODS.Joker {
    key = "The_Ice_Fairy",
    atlas = "allusionjokers",
    blueprint_compat = true ,
    rarity = "allsn_Touhou",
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




