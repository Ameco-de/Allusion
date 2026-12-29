
---@diagnostic disable: undefined-global


Allsn = Allsn or {}

local function manipulate_value(val, args)
    if args.value then
        return val * args.value
    elseif args.min and args.max then
        return val * (args.min + (args.max - args.min) * pseudorandom("joker_manip"))
    end
    return val
end

local function manipulate_table(tbl, args, is_root)
    local ignore = {
        order = true, set = true, name = true,
        perishable = true, perish_tally = true,
        rental = true, eternal = true,
        extra_value = true, card_limit = true,
        type = true, min_highlighted = true,
        bonus = true, h_mult = true, h_x_mult = true,
        h_dollars = true, p_dollars = true,
        invis_rounds = true,
        soul_rate = true
    }

    for k, v in pairs(tbl) do
        if not ignore[k] then
            local is_default_x = is_root and (k == "x_mult" or k == "Xmult" or k == "x_chips") and v == 1

            if type(v) == "number" and v ~= 0 and not is_default_x then
                tbl[k] = manipulate_value(v, args)
            elseif type(v) == "table" then
                if v.to_number then
                    tbl[k] = manipulate_value(v, args)
                else
                    manipulate_table(v, args, false)
                end
            end
        end
    end
end

function Allsn.manipulate_card(target_card, args)
    if not target_card or not target_card.ability then return end
    manipulate_table(target_card.ability, args, true)
end

function Allsn.create_active_box(is_active, active_text, inactive_text)
    local status_text = is_active and (active_text or "Active!") or (inactive_text or "Inactive")
    local box_colour = is_active and G.C.GREEN or G.C.RED

    return {
        {
            n = G.UIT.C,
            config = { align = "bm", padding = 0.02 },
            nodes = {
                {
                    n = G.UIT.R,
                    config = { align = "cm", colour = box_colour, r = 0.05, padding = 0.05 },
                    nodes = {
                        {
                            n = G.UIT.T,
                            config = {
                                text = " " .. status_text .. " ",
                                colour = G.C.UI.TEXT_LIGHT,
                                scale = 0.3
                            }
                        }
                    }
                }
            }
        }
    }
end

function Allsn.update_all_tarots(mult, revert)
    for _, area in ipairs({ G.consumeables, G.shop_jokers, G.shop_booster, G.shop_vouchers, G.pack_cards }) do
        for _, c in ipairs(area and area.cards or {}) do
            if c.ability and c.ability.set == "Tarot" then
                if revert and c.ability.allsn_orig then
                    local orig = c.ability.allsn_orig
                    c.ability = orig
                    c.ability.allsn_skip = true
                elseif not revert and not c.ability.allsn_orig and not c.ability.allsn_skip then
                    local orig = copy_table(c.ability)
                    c.ability = copy_table(c.ability)
                    c.ability.allsn_orig = orig
                    Allsn.manipulate_card(c, { value = mult })
                end
            end
        end
    end
end
