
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

-- 
SMODS.Joker{
    key = "unidentifiedweapon",
    pos = { x = 5, y = 1 },
    atlas = "allusionjokers",
    rarity = 1,
    blueprint_compat = true,
    cost = 3,

    config = { extra = { xmult = 0.2 , xchips = 0.2 , initialmult = 1 }, },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult , card.ability.extra.chips } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                xmult = card.ability.extra.initialmult + card.ability.extra.xmult * to_number(G.GAME.hands[context.scoring_name].level),
                xchips = card.ability.extra.initialmult + card.ability.extra.xchips * to_number(G.GAME.hands[context.scoring_name].level),
               
            }
        end
    end
}




