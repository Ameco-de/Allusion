---@diagnostic disable: undefined-global
local jd_def = JokerDisplay.Definitions

--Cirno
jd_def["j_allsn_cirno"] = {
    text = {
        { text = "+" },
        { ref_table = "card.joker_display_values", ref_value = "chips", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.CHIPS },
    calc_function = function(card)
        card.joker_display_values.chips = G.GAME.current_round.hands_left * card.ability.extra.chips
    end
}

-- Joon
jd_def["j_allsn_Joon"] = {
    text = {
        { text = "+" },
        { ref_table = "card.ability.extra", ref_value = "mult", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.MULT }
}

-- Takane
jd_def["j_allsn_Takane"] = {
    text = {
        { ref_table = "card.ability.extra", ref_value = "reroll", colour = G.C.GREEN },
        { text = " Rerolls", colour = G.C.UI.TEXT_INACTIVE }
    }
}

-- Sakuya
jd_def["j_allsn_Sakuya"] = {
    text = {
        { text = "+" },
        { ref_table = "card.joker_display_values", ref_value = "mult", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.MULT },
    reminder_text = {
        { text = "(Enhanced)" }
    },
    calc_function = function(card)
        local count = 0
        local text, _, scoring_hand = JokerDisplay.evaluate_hand()
        if text ~= "Unknown" then
            for _, scoring_card in pairs(scoring_hand) do
                if next(SMODS.get_enhancements(scoring_card)) ~= nil then
                    count = count + JokerDisplay.calculate_card_triggers(scoring_card, scoring_hand)
                end
            end
        end
        card.joker_display_values.mult = count * card.ability.extra.mult
    end
}

-- Nitori
jd_def["j_allsn_Nitori"] = {
    reminder_text = {
        { text = "(" },
        { ref_table = "card.ability.extra", ref_value = "cur_val" },
        { text = "/" },
        { ref_table = "card.ability.extra", ref_value = "req_val" },
        { text = ")" }
    }
}

-- Hina Kagiyama
jd_def["j_allsn_Hina"] = {
    text = {
        { text = "+" },
        { ref_table = "card.ability.extra", ref_value = "mult", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.MULT }
}

-- Suwako
jd_def["j_allsn_suwako"] = {
    text = {
        { text = "+$" },
        { ref_table = "card.joker_display_values", ref_value = "dollars", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.GOLD },
    reminder_text = {
        { ref_table = "card.joker_display_values", ref_value = "localized_text" }
    },
    calc_function = function(card)
        card.joker_display_values.dollars = G.GAME.current_round.hands_left * card.ability.extra.dollars
        card.joker_display_values.localized_text = "(" .. localize("k_round") .. ")"
    end
}

-- Shion
jd_def["j_allsn_Shion"] = {
    text = {
        { ref_table = "card.joker_display_values", ref_value = "sign" },
        { ref_table = "card.joker_display_values", ref_value = "chips", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.CHIPS },
    calc_function = function(card)
        local chips = card.ability.extra.chips - G.GAME.dollars
        card.joker_display_values.sign = chips >= 0 and "+" or ""
        card.joker_display_values.chips = chips
    end
}

-- Reimu
jd_def["j_allsn_reimu"] = {
    text = {
        { text = "+" },
        { ref_table = "card.joker_display_values", ref_value = "mult", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.MULT },
    calc_function = function(card)
        card.joker_display_values.mult = G.GAME.current_round.hands_left * card.ability.extra.mult
    end
}

-- Flandre Scarlet
jd_def["j_allsn_Flandre"] = {
    text = {
        { text = "+" },
        { ref_table = "card.ability.extra", ref_value = "mult", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.MULT }
}

-- Nue
jd_def["j_allsn_nue"] = {
    text = {
        { text = "+", colour = G.C.CHIPS },
        { ref_table = "card.joker_display_values", ref_value = "chips", retrigger_type = "mult", colour = G.C.CHIPS },
        { text = " +", colour = G.C.MULT },
        { ref_table = "card.joker_display_values", ref_value = "mult", retrigger_type = "mult", colour = G.C.MULT }
    },
    calc_function = function(card)
        local chips, mult = 0, 0
        local text, _, _ = JokerDisplay.evaluate_hand()
        if text ~= "Unknown" and G.GAME.hands[text] then
            local lvl = to_number(G.GAME.hands[text].level)
            chips = card.ability.extra.chips * lvl
            mult = card.ability.extra.mult * lvl
        end
        card.joker_display_values.chips = chips
        card.joker_display_values.mult = mult
    end
}

-- Chimata
jd_def["j_allsn_Chimata"] = {
    text = {
        { text = "+$" },
        { ref_table = "card", ref_value = "sell_cost" }
    },
    text_config = { colour = G.C.GOLD },
    reminder_text = {
        { text = "(Sell Value)" }
    }
}

-- Tewi
jd_def["j_allsn_tewi"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.joker_display_values", ref_value = "xscore", retrigger_type = "exp" }
            },
            border_colour = G.C.PURPLE
        }
    },
    calc_function = function(card)
        -- Checks if this will be the final hand (1 hand left before clicking Play, or 0 during scoring)
        local is_last_hand = (G.GAME.current_round.hands_left == 1) or (G.GAME.current_round.hands_left == 0)
        card.joker_display_values.xscore = is_last_hand and card.ability.extra.xscore or 1
    end
}

-- Koishi
jd_def["j_allsn_koishi"] = {
    extra = {
        {
            { text = "(" },
            { ref_table = "card.joker_display_values", ref_value = "odds" },
            { text = ")" }
        }
    },
    extra_config = { colour = G.C.GREEN, scale = 0.3 },
    calc_function = function(card)
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "allsn_koishi")
        card.joker_display_values.odds = localize { type = "variable", key = "jdis_odds", vars = { numerator, denominator } }
    end
}

-- Satori
jd_def["j_allsn_satori"] = {
    extra = {
        {
            { text = "(" },
            { ref_table = "card.joker_display_values", ref_value = "odds" },
            { text = ")" }
        }
    },
    extra_config = { colour = G.C.GREEN, scale = 0.3 },
    calc_function = function(card)
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "allsn_satori")
        card.joker_display_values.odds = localize { type = "variable", key = "jdis_odds", vars = { numerator, denominator } }
    end
}

--Mne Buster
jd_def["j_allsn_Mine_Buster"] = {
    text = {
        { text = "+$", colour = G.C.GOLD },
        { ref_table = "card.joker_display_values", ref_value = "dollars", retrigger_type = "mult", colour = G.C.GOLD },
    },
    reminder_text = {
        { text = "(" },
        { ref_table = "card.joker_display_values", ref_value = "localized_text", colour = G.C.ORANGE },
        { text = ")" },
    },
    extra = {
        {
            { text = "(" },
            { ref_table = "card.joker_display_values", ref_value = "odds" },
            { text = ")" },
        }
    },
    extra_config = { colour = G.C.GREEN, scale = 0.3 },
    calc_function = function(card)
        local count = 0
        local text, _, scoring_hand = JokerDisplay.evaluate_hand()
        if text ~= "Unknown" then
            for _, scoring_card in pairs(scoring_hand) do
                if SMODS.has_enhancement(scoring_card, "m_stone") then
                    count = count + JokerDisplay.calculate_card_triggers(scoring_card, scoring_hand)
                end
            end
        end
        card.joker_display_values.dollars = count * card.ability.extra.dollars
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "allsn_mine_buster")
        card.joker_display_values.odds = localize { type = "variable", key = "jdis_odds", vars = { numerator, denominator } }
        card.joker_display_values.localized_text = localize { type = "name_text", set = "Enhanced", key = "m_stone" }
    end
}

-- Melting Ice
jd_def["j_allsn_meltingice"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "xchips", retrigger_type = "exp" }
            },
            border_colour = G.C.CHIPS
        }
    }
}

-- Suwako's Hat
jd_def["j_allsn_suwakohat"] = {
    text = {
        { text = "+$" },
        { ref_table = "card.ability.extra", ref_value = "dollars", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.GOLD },
    reminder_text = {
        { ref_table = "card.joker_display_values", ref_value = "localized_text" }
    },
    calc_function = function(card)
        card.joker_display_values.localized_text = "(" .. localize("k_round") .. ")"
    end
}

-- Unidentified Object
jd_def["j_allsn_unidentifiedweapon"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.joker_display_values", ref_value = "xchips", retrigger_type = "exp" }
            },
            border_colour = G.C.CHIPS
        },
        { text = " " },
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.joker_display_values", ref_value = "xmult", retrigger_type = "exp" }
            }
        }
    },
    calc_function = function(card)
        local xchips, xmult = 1, 1
        local text, _, _ = JokerDisplay.evaluate_hand()
        if text ~= "Unknown" and G.GAME.hands[text] then
            local lvl = to_number(G.GAME.hands[text].level)
            xchips = card.ability.extra.initialmult + card.ability.extra.xchips * lvl
            xmult = card.ability.extra.initialmult + card.ability.extra.xmult * lvl
        end
        card.joker_display_values.xchips = xchips
        card.joker_display_values.xmult = xmult
    end
}

-- Carrot Necklace
jd_def["j_allsn_tewicarrot"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.joker_display_values", ref_value = "xscore", retrigger_type = "exp" }
            },
            border_colour = G.C.PURPLE
        }
    },
    reminder_text = {
        { text = "(Common)" }
    },
    calc_function = function(card)
        local count = 0
        if G.jokers then
            for _, joker in ipairs(G.jokers.cards) do
                if joker:is_rarity("Common") then
                    count = count + JokerDisplay.calculate_joker_triggers(joker)
                end
            end
        end
        card.joker_display_values.xscore = card.ability.extra.xscore ^ count
    end
}

-- Closed Third Eye
jd_def["j_allsn_closedthirdeye"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.joker_display_values", ref_value = "xchips", retrigger_type = "exp" }
            },
            border_colour = G.C.CHIPS
        }
    },
    reminder_text = {
        { text = "(Tarot)" }
    },
    calc_function = function(card)
        local count = 0
        if G.consumeables then
            for _, consumeable in ipairs(G.consumeables.cards) do
                if consumeable.ability.set == "Tarot" then
                    count = count + 1
                end
            end
        end
        card.joker_display_values.xchips = card.ability.extra.Xchips ^ count
    end
}

-- Funky 9
jd_def["j_allsn_Funky_9"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.joker_display_values", ref_value = "xchips", retrigger_type = "exp" }
            },
            border_colour = G.C.CHIPS
        }
    },
    reminder_text = {
        { text = "(9)" }
    },
    calc_function = function(card)
        local count = 0
        local text, _, scoring_hand = JokerDisplay.evaluate_hand()
        if text ~= "Unknown" then
            for _, scoring_card in pairs(scoring_hand) do
                if scoring_card:get_id() == 9 then
                    count = count + JokerDisplay.calculate_card_triggers(scoring_card, scoring_hand)
                end
            end
        end
        card.joker_display_values.xchips = card.ability.extra.Xchips ^ count
    end
}

-- Endless Tewi-Ma Park
jd_def["j_allsn_Endless_Tewi_Ma_Park"] = {
    text = {
        {
            border_nodes = {
                { text = "^" },
                { ref_table = "card.joker_display_values", ref_value = "xscore", retrigger_type = "exp" }
            },
            border_colour = G.C.PURPLE
        }
    },
    calc_function = function(card)
        card.joker_display_values.xscore = 1 + (G.GAME.current_round.hands_played + G.GAME.current_round.discards_used) * card.ability.extra.xscoremod
    end
}

-- Third Eye
jd_def["j_allsn_Third_Eye"] = {
    text = {
        { text = "+$" },
        { ref_table = "card.joker_display_values", ref_value = "dollars", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.GOLD },
    reminder_text = {
        { text = "(Spectral)" }
    },
    calc_function = function(card)
        local count = 0
        if G.consumeables then
            for _, consumeable in ipairs(G.consumeables.cards) do
                if consumeable.ability.set == "Spectral" then
                    count = count + 1
                end
            end
        end
        card.joker_display_values.dollars = count * card.ability.extra.dollars
    end
}

-- Aleph 0
jd_def["j_allsn_Aleph_0"] = {
    text = {
        {
            border_nodes = {
                { text = "^" },
                { ref_table = "card.joker_display_values", ref_value = "power", retrigger_type = "exp" }
            }
        }
    },
    calc_function = function(card)
        card.joker_display_values.power = 1 + card.ability.extra.Power
    end
}

-- The Ice Fairy
jd_def["j_allsn_The_Ice_Fairy"] = {
    text = {
        { text = "+", colour = G.C.CHIPS },
        { ref_table = "card.joker_display_values", ref_value = "chips", retrigger_type = "mult", colour = G.C.CHIPS },
        { text = " " },
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.joker_display_values", ref_value = "xchips", retrigger_type = "exp" }
            },
            border_colour = G.C.CHIPS
        }
    },
    calc_function = function(card)
        local count = 0
        local text, _, scoring_hand = JokerDisplay.evaluate_hand()
        if text ~= "Unknown" then
            for _, scoring_card in pairs(scoring_hand) do
                if scoring_card:get_id() == 9 then
                    count = count + JokerDisplay.calculate_card_triggers(scoring_card, scoring_hand)
                end
            end
        end
        local total_chips = card.ability.extra.chips + (count * card.ability.extra.chip_mod)
        card.joker_display_values.chips = total_chips
        card.joker_display_values.xchips = 1 + total_chips * (card.ability.extra.convert / 100)
    end
}

-- Lily Padding
jd_def["j_allsn_Lily_Padding"] = {
    text = {
        { text = "+$" },
        { ref_table = "card.joker_display_values", ref_value = "dollars", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.GOLD },
    reminder_text = {
        { ref_table = "card.joker_display_values", ref_value = "localized_text" }
    },
    calc_function = function(card)
        card.joker_display_values.dollars = card.ability.extra.dollars + (G.GAME.skips * 3)
        card.joker_display_values.localized_text = "(" .. localize("k_round") .. ")"
    end
}

-- Kappa Business
jd_def["j_allsn_Kappa_Business"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "xmult", retrigger_type = "exp" }
            }
        }
    }
}

-- Stacking Misfortune
jd_def["j_allsn_Stacking_Misfortune"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "xmult", retrigger_type = "exp" }
            }
        }
    }
}

-- Aquatic Engineer
jd_def["j_allsn_Aquatic_Engineer"] = {
    extra = {
        {
            { text = "(" },
            { ref_table = "card.joker_display_values", ref_value = "odds" },
            { text = ")" }
        }
    },
    extra_config = { colour = G.C.GREEN, scale = 0.3 },
    calc_function = function(card)
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "allsn_Aquatic_Engineer")
        card.joker_display_values.odds = localize { type = "variable", key = "jdis_odds", vars = { numerator, denominator } }
    end
}

-- Mysterious Bat Wings
jd_def["j_allsn_Mysterious_Bat_Wings"] = {
    text = {
        { ref_table = "card.ability.extra", ref_value = "charges", colour = G.C.RED },
        { text = " Left", colour = G.C.UI.TEXT_INACTIVE }
    },
    reminder_text = {
        { text = "(" },
        { ref_table = "card.joker_display_values", ref_value = "suit_text" },
        { text = ")" }
    },
    calc_function = function(card)
        local suit = (G.GAME.current_round.flandre or {}).suit or "Spades"
        card.joker_display_values.suit_text = localize(suit, "suits_plural")
    end,
    style_function = function(card, text, reminder_text, extra)
        if reminder_text and reminder_text.children[2] then
            local suit = (G.GAME.current_round.flandre or {}).suit or "Spades"
            reminder_text.children[2].config.colour = lighten(G.C.SUITS[suit] or G.C.SPADES, 0.35)
        end
        return false
    end
}

-- U.N. Owen Was Her?
jd_def["j_allsn_UN_Owen"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "xchips", retrigger_type = "exp" }
            },
            border_colour = G.C.CHIPS
        },
        { text = " " },
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "xmult", retrigger_type = "exp" }
            }
        },
        { text = " " },
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "xscore", retrigger_type = "exp" }
            },
            border_colour = G.C.PURPLE
        }
    },
    extra = {
        {
            { text = "+$" },
            { ref_table = "card.ability.extra", ref_value = "money", retrigger_type = "mult" }
        }
    },
    extra_config = { colour = G.C.GOLD, scale = 0.35 }
}

-- Chimata Tenkyuu
jd_def["j_allsn_Where_Is_That_Bustling_Marketplace"] = {
    text = {
        { text = "+$" },
        { ref_table = "card", ref_value = "sell_cost" }
    },
    text_config = { colour = G.C.GOLD },
    reminder_text = {
        { text = "(+" },
        { ref_table = "card.joker_display_values", ref_value = "pct" },
        { text = "%)" }
    },
    calc_function = function(card)
        card.joker_display_values.pct = card.sell_cost * card.ability.extra.stat_mod
    end
}

-- Clubs Are Scary
jd_def["j_allsn_Clubs_Are_Scary"] = {
    text = {
        { text = "+" },
        { ref_table = "card.joker_display_values", ref_value = "mult", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.MULT },
    calc_function = function(card)
        local current_mult = card.ability.extra.mult
        local text, _, scoring_hand = JokerDisplay.evaluate_hand()
        if text ~= "Unknown" then
            for _, scoring_card in pairs(scoring_hand) do
                if scoring_card:is_suit("Clubs") then
                    current_mult = 0
                else
                    current_mult = current_mult + card.ability.extra.mult_mod
                end
            end
        end
        card.joker_display_values.mult = current_mult
    end
}

-- Egoistic Flowers Joon
jd_def["j_allsn_Egoistic_Flowers_Joon"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.joker_display_values", ref_value = "xmult", retrigger_type = "exp" }
            }
        }
    },
    calc_function = function(card)
        local total_xmult = 1
        if G.jokers then
            for _, joker in ipairs(G.jokers.cards) do
                local individual_xmult = 1 + (card.ability.extra.xmult * joker.sell_cost)
                if individual_xmult > 1 then
                    local triggers = JokerDisplay.calculate_joker_triggers(joker)
                    total_xmult = total_xmult * (individual_xmult ^ triggers)
                end
            end
        end
        card.joker_display_values.xmult = total_xmult
    end
}

-- Fortune Bunny
jd_def["j_allsn_Fortune_Bunny"] = {
    extra = {
        {
            { text = "(" },
            { ref_table = "card.joker_display_values", ref_value = "odds" },
            { text = ")" }
        }
        
    },
    reminder_text = {
        { text = "(Lucky Card)" }
    },
    extra_config = { colour = G.C.GREEN, scale = 0.3 },
    calc_function = function(card)
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "allsn_fortune_bunny")
        card.joker_display_values.odds = localize { type = "variable", key = "jdis_odds", vars = { numerator, denominator } }
    end
}

-- God of Poverty
jd_def["j_allsn_God_Of_Poverty"] = {
    reminder_text = {
        { text = "(" },
        { ref_table = "card.joker_display_values", ref_value = "active_text" },
        { text = ")" }
    },
    calc_function = function(card)
        local active = G.GAME and G.GAME.dollars <= 10
        card.joker_display_values.active_text = active and "Active" or "Inactive"
    end,
    style_function = function(card, text, reminder_text, extra)
        if reminder_text and reminder_text.children[2] then
            local active = G.GAME and G.GAME.dollars <= 10
            reminder_text.children[2].config.colour = active and G.C.GREEN or G.C.RED
        end
        return false
    end
}

-- Dragon King-Slaying Princess
jd_def["j_allsn_Dragon_King_Slaying_Princess"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.joker_display_values", ref_value = "xchips", retrigger_type = "exp" }
            },
            border_colour = G.C.CHIPS
        }
    },
    reminder_text = {
        { text = "(" },
        { ref_table = "card.joker_display_values", ref_value = "localized_text", colour = G.C.ORANGE },
        { text = ")" },
    },
    calc_function = function(card)
        local total_xchips = 1
        local text, _, scoring_hand = JokerDisplay.evaluate_hand()
        if text ~= "Unknown" then
            for _, scoring_card in pairs(scoring_hand) do
                if SMODS.has_enhancement(scoring_card, "m_stone") then
                    local card_xchips = 1 + (scoring_card:get_chip_bonus() * (100 / card.ability.extra.xchips))
                    local triggers = JokerDisplay.calculate_card_triggers(scoring_card, scoring_hand)
                    total_xchips = total_xchips * (card_xchips ^ triggers)
                end
            end
        end
        card.joker_display_values.xchips = total_xchips
        card.joker_display_values.localized_text = localize { type = "name_text", set = "Enhanced", key = "m_stone" }
    end
}

-- Galaxy Collapse
jd_def["j_allsn_galaxycollapse"] = {
    text = {
        { text = "X", colour = G.C.PLANET },
        { ref_table = "card.ability.extra", ref_value = "Xlevel", colour = G.C.PLANET },
        { text = " Lvl", colour = G.C.UI.TEXT_INACTIVE }
    },
    reminder_text = {
        { text = "(" },
        { ref_table = "card.joker_display_values", ref_value = "hand_name", colour = G.C.ORANGE },
        { text = ")" }
    },
    calc_function = function(card)
        local _handname, _played = "High Card", -1
        if G.GAME and G.GAME.hands then
            for hand_key, hand in pairs(G.GAME.hands) do
                if hand.played > _played then
                    _played = hand.played
                    _handname = hand_key
                end
            end
        end
        card.joker_display_values.hand_name = localize(_handname, "poker_hands")
    end
}

-- Kero 9 Destiny
jd_def["j_allsn_kero_9_destiny"] = {
    text = {
        { ref_table = "card.joker_display_values", ref_value = "reps", colour = G.C.IMPORTANT },
        { text = "x", colour = G.C.UI.TEXT_INACTIVE }
    },
    reminder_text = {
        { text = "(9)" }
    },
    calc_function = function(card)
        local dollars = (G.GAME and G.GAME.dollars) or 0
        card.joker_display_values.reps = math.floor(card.ability.extra.repetitions + dollars * 1 / card.ability.extra.Extra)
    end
}

-- Hartmann's Youkai Girl
jd_def["j_allsn_Hartmans_Youkai_Girl"] = {
    text = {
        { text = "Double ", colour = G.C.DARK_EDITION },
        { text = "Tarot", colour = G.C.SECONDARY_SET.Tarot },
        { text = " Value", colour = G.C.UI.TEXT_LIGHT }
    }
}
