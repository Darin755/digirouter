-- vars
state_table = {}


--code
local on_digiline_receive = function (pos, _, channel, msg)
    local pub_namespace = minetest.get_meta(pos):get_string("pub_namespace")
    local priv_namespace = minetest.get_meta(pos):get_string("priv_namespace")
    if not (pub_namespace == nil or priv_namespace == nil or pub_namespace == "" or pub_namespace == "") then
       print("hi")

    end

end


-- register node
minetest.register_node("digirouter:simple_router", {
    description = "A Digiline router/firewall device",
    drawtype = "nodebox",
    tiles = {
        "router_top.png"
    },
    walkable = true,
    groups = {dig_immediate=2},
    sunlight_propagates = true,
    paramtype = "light",
    is_ground_content = false,
    selection_box = {
        type = "fixed",
        fixed = { -8/16, -6/16, -8/16, 8/16, -3/16, 8/16 },
    },
    node_box = {
        type = "fixed",
        fixed = {
            { -8/16, -6/16, -8/16, 8/16, -3/16, 8/16 }
        }
    },
    digilines =
    {
        receptor = {},
        effector = {
            action = on_digiline_receive
        },
    },
    after_place_node = function(pos, placer)
        local meta = minetest.get_meta(pos)
        meta:set_string("pub_namespace", "")
        meta:set_string("priv_namespace", "")
        meta:set_string("firewall", "true")
        meta:set_string("firewall_allowlist", "")
        meta:set_string("formspec",
                        "size[5,6]"..
                        "label[0,0.1;Public Namespace]"..
                        "field[2.2,0.2;3,1;pubns;;${pub_namespace}]"..
                        "label[0,1.1;Private Namespace]"..
                        "field[2.2,1.2;3,1;privns;;${priv_namespace}]"..
                        "checkbox[0,1.6;fwchckbox;Firewall;true]"..
                        "textarea[0.5,2.5;4.5,3.5;rules;;${rules}]"..
                        "button_exit[1.5,5.5;2,1;exit;Save]")
    end,
    on_receive_fields = function(pos, formname, fields, player)
        local meta = minetest.get_meta(pos)
        meta:set_string("pub_namespace", fields.pubns)
        meta:set_string("priv_namespace", fields.privns)
        if fields.fwchckbox ~= nil then
            meta:set_string("firewall", fields.fwchckbox)
            meta:set_string("formspec",
                            "size[5,6]"..
                            "label[0,0.1;Public Namespace]"..
                            "field[2.2,0.2;3,1;pubns;;${pub_namespace}]"..
                            "label[0,1.1;Private Namespace]"..
                            "field[2.2,1.2;3,1;privns;;${priv_namespace}]"..
                            "checkbox[0,1.6;fwchckbox;Firewall;"..tostring(fields.fwchckbox).."]"..
                            "textarea[0.5,2.5;4.5,3.5;rules;;${rules}]"..
                            "button_exit[1.5,5.5;2,1;exit;Save]")
        end
        meta:set_string("rules", fields.rules)
    end
})
