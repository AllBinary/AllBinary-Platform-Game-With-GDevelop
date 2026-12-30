// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#allow-switch-statement

// Shared state of the objective, inventory and pause panels in a scene. 
::GDQuestUI <- class(::JObject) {
    static jclassname = "GDQuestUI";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    items = null;
    enabled = false;

    function initFields_GDQuestUI() {
        this.items = ::LinkedHashMap().jinit_LinkedHashMap_0();
        ;
    }

    function jinit_GDQuestUI_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDQuestUI();
        return this;
    }
    

    function panel_5(type_, title, inventory, w, h) {
        this.enabled = true;
        return ::GDQuestUI_Panel().jinit_GDQuestUI_Panel_6(this, type_, title, inventory, w, h);
    }
    

    function reset_0() {
        this.items.clear_0();
        this.enabled = false;
    }
    

    function quantity_4(data, inventory, id, count) {
        if (!this.items.containsKey_1(id)) {
            this.items.put_2(id, ::GDQuestUI_Item().jinit_GDQuestUI_Item_2(id, false));
        }
        local total = ::Math.max_2(0, count);
        this.items.get_1(id).count = total;
        data.variables.set_3(data.scene, (((("Inventories." + inventory) + ".") + id) + ".Count"), total);
    }
    

    function process_2(data, instruction) {
        if (::jcall("InventoryUI::DefineItem", "equals_1", instruction)) {
            this.items.put_2(data.text_1(data.p_1(1)), ::GDQuestUI_Item().jinit_GDQuestUI_Item_2(data.text_1(data.p_1(2)), ::jcall("Consumable", "equals_1", data.text_1(data.p_1(5)))));
            return true;
        }
        if (::jcall("Inventories::SetItemCount", "equals_1", instruction)) {
            this.quantity_4(data, data.text_1(data.p_1(3)), data.text_1(data.p_1(4)), ::jd2i(data.n_1(2)));
            return true;
        }
        if ((::jcall("InventoryUI::AddItems", "equals_1", instruction) || ::jcall("Inventories::RemoveItem", "equals_1", instruction))) {
            local id = data.text_1(data.p_1(2));
            local current = (this.items.containsKey_1(id) ? this.items.get_1(id).count : 0);
            this.quantity_4(data, data.text_1(data.p_1(1)), id, ::jint(current + ((::jcall(instruction, "endsWith_1", "RemoveItem") ? ::jint(-1) : ::jd2i(data.n_1(3))))));
            return true;
        }
        if (::jcall("Inventories::SetIsItemEquipped", "equals_1", instruction)) {
            local item = this.items.get_1(data.text_1(data.p_1(2)));
            if ((item == null)) {
                return false;
            }
            item.equipped = ::jcall("yes", "equalsIgnoreCase_1", data.p_1(3));
            return true;
        }
        data.collect_2(data.p_1(0), data.selection);
        local accepted = false;
        local operation = ::jcall(instruction, "substring_1", ::jint(::jcall(instruction, "lastIndexOf_1", "::") + 2));
        foreach (layer in ::jforeach(data.selection)) {
            if ((layer.questPanel != ::jinheritedstatic(::GDQuestUI_Panel, "EMPTY"))) {
                accepted = (((accepted ? 1 : 0) | (layer.questPanel.process_3(data, layer, operation) ? 1 : 0)) != 0);
            }
        }
        return accepted;
    }
}

::GDQuestUI_Task <- class(::JObject) {
    static jclassname = "GDQuestUI_Task";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    title = null;
    target = 0;
    reward = 0;
    progress = 0;
    claimed = false;

    function initFields_GDQuestUI_Task() {
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GDQuestUI_Task_3(title, target, reward) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDQuestUI_Task();
            this.title = title;
            this.target = ::Math.max_2(1, target);
            this.reward = reward;
            return this;
        }
}

::GDQuestUI_Item <- class(::JObject) {
    static jclassname = "GDQuestUI_Item";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    name = null;
    consumable = false;
    count = 0;
    equipped = false;

    function initFields_GDQuestUI_Item() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GDQuestUI_Item_2(name, consumable) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDQuestUI_Item();
            this.name = name;
            this.consumable = consumable;
            return this;
        }
}

::GDQuestUI_Panel <- class(::JObject) {
    static jclassname = "GDQuestUI_Panel";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDQuestUI_Panel"];
    ui = null;
    type_ = null;
    title = null;
    inventory = null;
    width = 0;
    height = 0;
    tasks = null;
    opened = false;
    interactive = false;
    closed = 0;
    used = 0;
    claimed = 0;
    sampled = 0;
    banner = null;
    until = 0;
    previousScale = 0.0;
    markerX = 0;
    markerY = 0;
    pointing = false;

    function initFields_GDQuestUI_Panel() {
            ;
            ;
            ;
            ;
            ;
            ;
            this.tasks = ::LinkedHashMap().jinit_LinkedHashMap_0();
            ;
            this.interactive = true;
            this.closed = ::jint(-1);
            this.used = ::jint(-1);
            this.claimed = ::jint(-1);
            this.sampled = ::jint(-1);
            this.banner = "";
            ;
            this.previousScale = 1.0;
            ;
            ;
            ;
    }
        function staticGet_EMPTY() {
        if (::GDQuestUI_Panel.jclinitstate[0] != 3) {
            ::jclinit(::GDQuestUI_Panel);
            if (!("GDQuestUI_Panel.EMPTY" in ::jstatic)) {
                ::jstatic["GDQuestUI_Panel.EMPTY"] <- null;
                ::jstatic["GDQuestUI_Panel.EMPTY"] <- ::GDQuestUI_Panel().jinit_GDQuestUI_Panel_6(::GDQuestUI().jinit_GDQuestUI_0(), "", "", "", 0, 0);
            }
        }
        return ::jstatic["GDQuestUI_Panel.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDQuestUI_Panel.jclinitstate[0] != 3) ::jclinit(::GDQuestUI_Panel);
        ::jstatic["GDQuestUI_Panel.EMPTY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDQuestUI_Panel, ["EMPTY"]);
    }
        

        function jinit_GDQuestUI_Panel_6(ui, type_, title, inventory, width, height) {
            if (::GDQuestUI_Panel.jclinitstate[0] != 3) ::jclinit(::GDQuestUI_Panel);
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDQuestUI_Panel();
            this.ui = ui;
            this.type_ = type_;
            this.title = title;
            this.inventory = inventory;
            this.width = width;
            this.height = height;
            return this;
        }
        

        function show_2(state, open) {
            if ((this.opened == open)) {
                return;
            }
            if (::jcall("PauseDialog", "equals_1", this.type_)) {
                if (open) {
                    this.previousScale = state.timeScale;
                }
                state.timeScale = (open ? 0 : this.previousScale);
            }
            this.opened = open;
            if (!open) {
                this.closed = state.frameIndex_0();
            }
        }
        

        function input_2(data, layer) {
            local state = data.state;
            local frame = state.frameIndex_0();
            if ((frame == this.sampled)) {
                return;
            }
            this.sampled = frame;
            if (((this.opened && state.justPressed_1("Escape")) && !::jcall("PauseDialog", "equals_1", this.type_))) {
                this.show_2(state, false);
            }
            if ((!this.opened && !::jcall("InventoryBar", "equals_1", this.type_))) {
                return;
            }
            if (::jcall("MissionsDialog", "equals_1", this.type_)) {
                local row = 0;
                foreach (task in ::jforeach(this.tasks.values_0())) {
                    if (((!task.claimed && (task.progress >= task.target)) && (state.titleHit_2(layer, [this.width, this.height, 12, ::jint(54 + ::jint(row * 44)), ::jint(this.width - 24), 40]) == 0))) {
                        this.claimed = frame;
                        task.claimed = true;
                        data.variables.set_3(layer.gdObject, "ClaimedAmount", task.reward);
                    }
                    row += (row != 2147483647 ? 1 : -4294967295);
                }
            } else if (::jcall("PauseDialog", "equals_1", this.type_)) {
                if ((state.titleHit_2(layer, [this.width, this.height, 0, 50, this.width, ::jint(this.height - 50)]) == 0)) {
                    this.show_2(state, false);
                }
            } else if (this.interactive) {
                local slot = 0;
                foreach (key in ::jforeach(this.ui.items.keySet_0())) {
                    local item = this.ui.items.get_1(key);
                    if ((item.count < 1)) {
                        continue;
                    }
                    local bar = ::jcall("InventoryBar", "equals_1", this.type_);
                    local x = (bar ? ::jint(slot * 84) : 12);
                    local y = (bar ? 8 : ::jint(54 + ::jint(slot * 44)));
                    local w = (bar ? 80 : ::jint(this.width - 24));
                    if ((item.consumable && ((state.justPressed_1(("Num" + ::jstr((::jint(slot + 1))))) || (state.titleHit_2(layer, [this.width, this.height, x, y, w, (bar ? 88 : 40)]) == 0))))) {
                        this.ui.quantity_4(data, this.inventory, key, (item.count - 1));
                        this.used = frame;
                        break;
                    }
                    slot += (slot != 2147483647 ? 1 : -4294967295);
                }
            }
        }
        

        function process_3(data, layer, op) {
            local state = data.state;
            this.input_2(data, layer);
            switch (op) {
            case "IsOpen":
                    return this.opened;
            case "WasClosed":
                    return (this.closed == state.frameIndex_0());
            case "WasItemUsed":
                    return (this.used == state.frameIndex_0());
            case "WasRewardClaimed":
                    return (this.claimed == state.frameIndex_0());
            case "Toggle":
                    this.show_2(state, !this.opened);
                    break;
            case "Open":
                    this.show_2(state, true);
                    break;
            case "Close":
                    this.show_2(state, false);
                    break;
            case "SetInteractive":
                    this.interactive = ::jcall("yes", "equalsIgnoreCase_1", data.p_1(1));
                    break;
            case "StartMission":
                    this.banner = ((data.text_1(data.p_1(1)) + "  -  ") + data.text_1(data.p_1(2)));
                    this.until = (::System.currentTimeMillis_0() + 4000);
                    break;
            case "CompleteMission":
                    this.banner = "Mission complete!";
                    this.until = (::System.currentTimeMillis_0() + 4000);
                    break;
            case "AddMission":
            case "AddObjective":
                    local mission = ::jcall(op, "equals_1", "AddMission");
                    this.tasks.put_2(data.text_1(data.p_1(1)), ::GDQuestUI_Task().jinit_GDQuestUI_Task_3(data.text_1(data.p_1(2)), ::jd2i(data.n_1((mission ? 4 : 3))), (mission ? ::jd2i(data.n_1(5)) : 0)));
                    break;
            case "AddObjectiveProgress":
            case "CompleteObjective":
            case "SetMissionProgress":
            case "AddMissionProgress":
                    local task = this.tasks.get_1(data.text_1(data.p_1(1)));
                    if ((task == null)) {
                        return false;
                    }
                    if (::jcall(op, "equals_1", "CompleteObjective")) {
                        task.progress = task.target;
                    } else if (::jcall(op, "equals_1", "SetMissionProgress")) {
                        task.progress = ::jd2i(data.n_1(2));
                    } else {
                        task.progress = (task.progress + ::jd2i(data.n_1(2)));
                    }
                    break;
            case "PointToObject":
                    local targets = ::ArrayList().jinit_ArrayList_0();
                    data.collect_2(data.p_1(2), targets);
                    this.pointing = !::jcall(targets, "isEmpty_0");
                    if (this.pointing) {
                        this.markerX = targets.get_1(0).gdObject.CenterX_0();
                        this.markerY = ::jint(targets.get_1(0).gdObject.Y_0() - 16);
                    }
                    break;
            case "ClearTarget":
                    this.pointing = false;
                    break;
            default:
                    return false;
            }
            return true;
        }
        

        function paint_3(graphics, x, y) {
            if ((::jcall(this.type_, "endsWith_1", "Dialog") && !this.opened)) {
                return;
            }
            local oldFont = graphics.getFont_0();
            local oldColor = graphics.getColor_0();
            local jthrown0 = null; local jfin0 = null; local jret0 = null;
            try {
                try {
                graphics.setFont_1(::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_BOLD(), 16));
                if (::jcall(this.type_, "equals_1", "ObjectiveMarker")) {
                    if (this.pointing) {
                        ::GDSettingsDialog.center_4(graphics, "V", this.markerX, this.markerY);
                    }
                    { jret0 = null; jfin0 = "r:"; throw ::jfinallyjump; }
                }
                if (::jcall(this.type_, "equals_1", "MissionBanner")) {
                    if ((::System.currentTimeMillis_0() < this.until)) {
                        ::GDSettingsDialog.box_6(graphics, x, y, this.width, 46, 0x263e5b);
                        ::GDSettingsDialog.center_4(graphics, this.banner, ::jint(x + (this.width / 2)), ::jint(y + 23));
                    }
                    { jret0 = null; jfin0 = "r:"; throw ::jfinallyjump; }
                }
                ::GDSettingsDialog.box_6(graphics, x, y, this.width, this.height, 0x162840);
                ::GDSettingsDialog.center_4(graphics, this.title, ::jint(x + (this.width / 2)), ::jint(y + 18));
                if (::jcall(this.type_, "equals_1", "PauseDialog")) {
                    ::GDSettingsDialog.center_4(graphics, "Resume", ::jint(x + (this.width / 2)), ::jint(y + (this.height / 2)));
                } else if (::jcall(this.type_, "startsWith_1", "Inventory")) {
                    local slot = 0;
                    foreach (item in ::jforeach(this.ui.items.values_0())) {
                        if ((item.count < 1)) {
                            continue;
                        }
                        local bar = ::jcall(this.type_, "equals_1", "InventoryBar");
                        local left = (bar ? ::jint(::jint(x + ::jint(slot * 84)) + 2) : ::jint(x + 12));
                        local top = (bar ? ::jint(y + 10) : ::jint(::jint(y + 54) + ::jint(slot * 44)));
                        local w = (bar ? 80 : ::jint(this.width - 24));
                        ::GDSettingsDialog.box_6(graphics, left, top, w, (bar ? 86 : 40), (item.equipped ? 0x236e72 : 0x34516c));
                        ::GDSettingsDialog.center_4(graphics, item.name, ::jint(left + (w / 2)), ::jint(top + ((bar ? 26 : 20))));
                        if (bar) {
                            ::GDSettingsDialog.center_4(graphics, ("x" + ::jstr(item.count)), ::jint(left + (w / 2)), ::jint(top + 60));
                        }
                        slot += (slot != 2147483647 ? 1 : -4294967295);
                    }
                } else {
                    local row = 0;
                    foreach (task in ::jforeach(this.tasks.values_0())) {
                        local progress = ((::jstr(::Math.min_2(task.progress, task.target)) + " / ") + ::jstr(task.target));
                        local done = (task.progress >= task.target);
                        local claim = ((!task.claimed && done) && (task.reward > 0));
                        ::GDSettingsDialog.text_5(graphics, ((task.title + "   ") + ::jstr(((claim ? ("Claim " + ::jstr(task.reward)) : progress)))), ::jint(x + 15), ::jint(y + ((this.opened ? ::jint(74 + ::jint(44 * row)) : ::jint(45 + ::jint(25 * row))))), (done ? 0x8ce6aa : 0xe4edf4));
                        row += (row != 2147483647 ? 1 : -4294967295);
                    }
                }
            } catch (jcaught0) {
                throw jcaught0;
            }
            } catch (jfinally0) {
                if (jfinally0 != ::jfinallyjump) jthrown0 = jfinally0;
            }
                graphics.setFont_1(oldFont);
                graphics.setColor_1(oldColor);
            if (jthrown0 != null) throw jthrown0;
            if (jfin0 != null) {
                if (jfin0 == "r:") return jret0;
            }
        }
}


