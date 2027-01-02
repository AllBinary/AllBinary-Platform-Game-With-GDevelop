// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Shared state of the objective, inventory and pause panels in a scene. 
class GDQuestUI : JObjectBase
{
    LinkedHashMap@ items_GDQuestUI;
    bool enabled;

    // Java field initializers run after the super constructor
    void jfields_GDQuestUI()
    {
    @this.items_GDQuestUI = LinkedHashMap().jinit_LinkedHashMap();
    
    }

    GDQuestUI@ jinit_GDQuestUI()
    {
        this.jfields_GDQuestUI();
        return this;
    }
    

    GDQuestUI_Panel@ panel(string type, string title, string inventory, int w, int h)
    {
        this.enabled = true;
        return GDQuestUI_Panel().jinit_GDQuestUI_Panel(this, type, title, inventory, w, h);
    }
    

    void reset()
    {
        this.items_GDQuestUI.clear();
        this.enabled = false;
    }
    

    void quantity(GDInstruction@ data, string inventory, string id, int count)
    {
        if (!this.items_GDQuestUI.containsKey(jbox(id))) {
            auto jo5 = this.items_GDQuestUI; jo5.put(jbox(id), GDQuestUI_Item().jinit_GDQuestUI_Item(id, false));
        }
        int total = Math::max(0, count);
        (cast<GDQuestUI_Item>(this.items_GDQuestUI.get(jbox(id)))).count = total;
        data.variables.set(data.scene, "Inventories." + inventory + "." + id + ".Count", Integer::valueOf(total));
    }
    

    bool process(GDInstruction@ data, string instruction)
    {
        if (("InventoryUI::DefineItem" == instruction)) {
            auto jo6 = this.items_GDQuestUI; auto jo7 = jbox(data.text(data.p(1))); auto jo8 = data.text(data.p(2)); jo6.put(jo7, GDQuestUI_Item().jinit_GDQuestUI_Item(jo8, ("Consumable" == data.text(data.p(5)))));
            return true;
        }
        if (("Inventories::SetItemCount" == instruction)) {
            auto jo9 = data.text(data.p(3)); auto jo10 = data.text(data.p(4)); this.quantity(data, jo9, jo10, int(jdoubleToInt(data.n(2))));
            return true;
        }
        if (("InventoryUI::AddItems" == instruction) || ("Inventories::RemoveItem" == instruction)) {
            string id = data.text(data.p(2));
            int current = (this.items_GDQuestUI.containsKey(jbox(id)) ? (cast<GDQuestUI_Item>(this.items_GDQuestUI.get(jbox(id)))).count : 0);
            auto jo11 = data.text(data.p(1)); this.quantity(data, jo11, id, current + ((String::endsWith(instruction, "RemoveItem") ? -1 : int(jdoubleToInt(data.n(3))))));
            return true;
        }
        if (("Inventories::SetIsItemEquipped" == instruction)) {
            auto jo12 = this.items_GDQuestUI; GDQuestUI_Item@ item = cast<GDQuestUI_Item>(jo12.get(jbox(data.text(data.p(2)))));
            if (item is null) {
                return false;
            }
            item.equipped = String::equalsIgnoreCase("yes", data.p(3));
            return true;
        }
        auto jo13 = data.p(0); data.collect(jo13, data.selection);
        bool accepted = false;
        string operation = String::substring(instruction, String::lastIndexOf(instruction, "::") + 2);
        { Iterator@ jeach4 = data.selection.iterator(); while (jeach4.hasNext()) {
            GDGameLayer@ layer = cast<GDGameLayer>(jeach4.next());
            if (layer.questPanel !is GDQuestUI_Panel::EMPTY) {
                accepted = (layer.questPanel.process(data, layer, operation)) || accepted;
            }
        } }
        return accepted;
    }
}

class GDQuestUI_Task : JObjectBase
{
    string title;
    int target;
    int reward;
    int progress;
    bool claimed;
        

        GDQuestUI_Task@ jinit_GDQuestUI_Task(string title, int target, int reward)
        {
            this.title = title;
            this.target = Math::max(1, target);
            this.reward = reward;
            return this;
        }
}

class GDQuestUI_Item : JObjectBase
{
    string name;
    bool consumable;
    int count;
    bool equipped;
        

        GDQuestUI_Item@ jinit_GDQuestUI_Item(string name, bool consumable)
        {
            this.name = name;
            this.consumable = consumable;
            return this;
        }
}

class GDQuestUI_Panel : JObjectBase
{
    GDQuestUI@ ui_Panel;
    string type_Panel;
    string title_Panel;
    string inventory_Panel;
    int width_Panel;
    int height_Panel;
    LinkedHashMap@ tasks_Panel;
    bool opened_Panel;
    bool interactive_Panel;
    int64 closed_Panel;
    int64 used_Panel;
    int64 claimed_Panel;
    int64 sampled_Panel;
    string banner_Panel;
    int64 until_Panel;
    double previousScale_Panel;
    int markerX_Panel;
    int markerY_Panel;
    bool pointing_Panel;

    // Java field initializers run after the super constructor
    void jfields_GDQuestUI_Panel()
    {
        
        
        
        
        
        
        @this.tasks_Panel = LinkedHashMap().jinit_LinkedHashMap();
        
        this.interactive_Panel = true;
        this.closed_Panel = int64(-1);
        this.used_Panel = int64(-1);
        this.claimed_Panel = int64(-1);
        this.sampled_Panel = int64(-1);
        this.banner_Panel = "";
        
        this.previousScale_Panel = 1.0;
        
        
        
    }
        

        GDQuestUI_Panel@ jinit_GDQuestUI_Panel(GDQuestUI@ ui, string type, string title, string inventory, int width, int height)
        {
            this.jfields_GDQuestUI_Panel();
            @this.ui_Panel = ui;
            this.type_Panel = type;
            this.title_Panel = title;
            this.inventory_Panel = inventory;
            this.width_Panel = width;
            this.height_Panel = height;
            return this;
        }
        

        void show(GDInstructionState@ state, bool open)
        {
            if (this.opened_Panel == open) {
                return;
            }
            if (("PauseDialog" == this.type_Panel)) {
                if (open) {
                    this.previousScale_Panel = state.timeScale;
                }
                state.timeScale = (open ? 0 : this.previousScale_Panel);
            }
            this.opened_Panel = open;
            if (!open) {
                this.closed_Panel = state.frameIndex();
            }
        }
        

        void input(GDInstruction@ data, GDGameLayer@ layer)
        {
            GDInstructionState@ state = data.state;
            int64 frame = state.frameIndex();
            if (frame == this.sampled_Panel) {
                return;
            }
            this.sampled_Panel = frame;
            if (this.opened_Panel && state.justPressed("Escape") && !("PauseDialog" == this.type_Panel)) {
                this.show(state, false);
            }
            if (!this.opened_Panel && !("InventoryBar" == this.type_Panel)) {
                return;
            }
            if (("MissionsDialog" == this.type_Panel)) {
                int row = 0;
                { Iterator@ jeach1 = this.tasks_Panel.values().iterator(); while (jeach1.hasNext()) {
                    GDQuestUI_Task@ task = cast<GDQuestUI_Task>(jeach1.next());
                    if (!task.claimed && task.progress >= task.target && state.titleHit(layer, array<int> = {this.width_Panel, this.height_Panel, 12, 54 + row * 44, this.width_Panel - 24, 40}) == 0) {
                        this.claimed_Panel = frame;
                        task.claimed = true;
                        data.variables.set(layer.gdObject, "ClaimedAmount", Integer::valueOf(task.reward));
                    }
                    row++;
                } }
            } else if (("PauseDialog" == this.type_Panel)) {
                if (state.titleHit(layer, array<int> = {this.width_Panel, this.height_Panel, 0, 50, this.width_Panel, this.height_Panel - 50}) == 0) {
                    this.show(state, false);
                }
            } else if (this.interactive_Panel) {
                int slot = 0;
                { Iterator@ jeach0 = this.ui_Panel.items_GDQuestUI.keySet().iterator(); while (jeach0.hasNext()) {
                    string key = jstringOf(jeach0.next());
                    GDQuestUI_Item@ item = cast<GDQuestUI_Item>(this.ui_Panel.items_GDQuestUI.get(jbox(key)));
                    if (item.count < 1) {
                        continue;
                    }
                    bool bar = ("InventoryBar" == this.type_Panel);
                    int x = (bar ? slot * 84 : 12);
                    int y = (bar ? 8 : 54 + slot * 44);
                    int w = (bar ? 80 : this.width_Panel - 24);
                    if (item.consumable && (state.justPressed("Num" + jstr((slot + 1))) || state.titleHit(layer, array<int> = {this.width_Panel, this.height_Panel, x, y, w, (bar ? 88 : 40)}) == 0)) {
                        this.ui_Panel.quantity(data, this.inventory_Panel, key, item.count - 1);
                        this.used_Panel = frame;
                        break;
                    }
                    slot++;
                } }
            }
        }
        

        bool process(GDInstruction@ data, GDGameLayer@ layer, string op)
        {
            GDInstructionState@ state = data.state;
            this.input(data, layer);
            { string jswitch0 = op; int jcase0 = -1;
            switch (int(jswitch0.length())) {
            case 6: if (jswitch0 == "IsOpen") { jcase0 = 0; } else if (jswitch0 == "Toggle") { jcase0 = 4; } break;
            case 9: if (jswitch0 == "WasClosed") { jcase0 = 1; } break;
            case 11: if (jswitch0 == "WasItemUsed") { jcase0 = 2; } else if (jswitch0 == "ClearTarget") { jcase0 = 17; } break;
            case 16: if (jswitch0 == "WasRewardClaimed") { jcase0 = 3; } break;
            case 4: if (jswitch0 == "Open") { jcase0 = 5; } break;
            case 5: if (jswitch0 == "Close") { jcase0 = 6; } break;
            case 14: if (jswitch0 == "SetInteractive") { jcase0 = 7; } break;
            case 12: if (jswitch0 == "StartMission") { jcase0 = 8; } else if (jswitch0 == "AddObjective") { jcase0 = 11; } break;
            case 15: if (jswitch0 == "CompleteMission") { jcase0 = 9; } break;
            case 10: if (jswitch0 == "AddMission") { jcase0 = 10; } break;
            case 20: if (jswitch0 == "AddObjectiveProgress") { jcase0 = 12; } break;
            case 17: if (jswitch0 == "CompleteObjective") { jcase0 = 13; } break;
            case 18: if (jswitch0 == "SetMissionProgress") { jcase0 = 14; } else if (jswitch0 == "AddMissionProgress") { jcase0 = 15; } break;
            case 13: if (jswitch0 == "PointToObject") { jcase0 = 16; } break; }
            switch (jcase0) {
            case 0:
                    return this.opened_Panel;
            case 1:
                    return this.closed_Panel == state.frameIndex();
            case 2:
                    return this.used_Panel == state.frameIndex();
            case 3:
                    return this.claimed_Panel == state.frameIndex();
            case 4:
                    this.show(state, !this.opened_Panel);
                    break;
            case 5:
                    this.show(state, true);
                    break;
            case 6:
                    this.show(state, false);
                    break;
            case 7:
                    this.interactive_Panel = String::equalsIgnoreCase("yes", data.p(1));
                    break;
            case 8:
                    this.banner_Panel = data.text(data.p(1)) + "  -  " + data.text(data.p(2));
                    this.until_Panel = System::currentTimeMillis() + 4000;
                    break;
            case 9:
                    this.banner_Panel = "Mission complete!";
                    this.until_Panel = System::currentTimeMillis() + 4000;
                    break;
            case 10:
            case 11: {
                    bool mission = (op == "AddMission");
                    auto jo1 = jbox(data.text(data.p(1))); auto jo2 = data.text(data.p(2)); auto jo3 = int(jdoubleToInt(data.n((mission ? 4 : 3)))); this.tasks_Panel.put(jo1, GDQuestUI_Task().jinit_GDQuestUI_Task(jo2, jo3, (mission ? int(jdoubleToInt(data.n(5))) : 0)));
                    break;
                }
            case 12:
            case 13:
            case 14:
            case 15: {
                    GDQuestUI_Task@ task = cast<GDQuestUI_Task>(this.tasks_Panel.get(jbox(data.text(data.p(1)))));
                    if (task is null) {
                        return false;
                    }
                    if ((op == "CompleteObjective")) {
                        task.progress = task.target;
                    } else if ((op == "SetMissionProgress")) {
                        task.progress = int(jdoubleToInt(data.n(2)));
                    } else {
                        auto jo4 = task.progress; task.progress = jo4 + int(jdoubleToInt(data.n(2)));
                    }
                    break;
                }
            case 16: {
                    ArrayList@ targets = ArrayList().jinit_ArrayList();
                    data.collect(data.p(2), targets);
                    this.pointing_Panel = !targets.isEmpty();
                    if (this.pointing_Panel) {
                        this.markerX_Panel = (cast<GDGameLayer>(targets.get(0))).gdObject.CenterX();
                        this.markerY_Panel = (cast<GDGameLayer>(targets.get(0))).gdObject.Y() - 16;
                    }
                    break;
                }
            case 17:
                    this.pointing_Panel = false;
                    break;
            default:
                    return false;
            } }
            return true;
        }
        

        void paint(Graphics@ graphics, int x, int y)
        {
            if (String::endsWith(this.type_Panel, "Dialog") && !this.opened_Panel) {
                return;
            }
            Font@ oldFont = graphics.getFont();
            int oldColor = graphics.getColor();
            {
                Throwable@ jfinally0; bool jfdone0 = false;
                try {
                graphics.setFont(Font::getFont_jstatic(Font::FACE_SYSTEM, Font::STYLE_BOLD, 16));
                if ((this.type_Panel == "ObjectiveMarker")) {
                    if (this.pointing_Panel) {
                        GDSettingsDialog::center(graphics, "V", this.markerX_Panel, this.markerY_Panel);
                    }
                    { jfdone0 = true; {
                graphics.setFont(oldFont);
                graphics.setColor(oldColor);
            } return; }
                }
                if ((this.type_Panel == "MissionBanner")) {
                    if (System::currentTimeMillis() < this.until_Panel) {
                        GDSettingsDialog::box(graphics, x, y, this.width_Panel, 46, int(0x263e5b));
                        GDSettingsDialog::center(graphics, this.banner_Panel, x + this.width_Panel / 2, y + 23);
                    }
                    { jfdone0 = true; {
                graphics.setFont(oldFont);
                graphics.setColor(oldColor);
            } return; }
                }
                GDSettingsDialog::box(graphics, x, y, this.width_Panel, this.height_Panel, int(0x162840));
                GDSettingsDialog::center(graphics, this.title_Panel, x + this.width_Panel / 2, y + 18);
                if ((this.type_Panel == "PauseDialog")) {
                    GDSettingsDialog::center(graphics, "Resume", x + this.width_Panel / 2, y + this.height_Panel / 2);
                } else if (String::startsWith(this.type_Panel, "Inventory")) {
                    int slot = 0;
                    { Iterator@ jeach3 = this.ui_Panel.items_GDQuestUI.values().iterator(); while (jeach3.hasNext()) {
                        GDQuestUI_Item@ item = cast<GDQuestUI_Item>(jeach3.next());
                        if (item.count < 1) {
                            continue;
                        }
                        bool bar = (this.type_Panel == "InventoryBar");
                        int left = (bar ? x + slot * 84 + 2 : x + 12);
                        int top = (bar ? y + 10 : y + 54 + slot * 44);
                        int w = (bar ? 80 : this.width_Panel - 24);
                        GDSettingsDialog::box(graphics, left, top, w, (bar ? 86 : 40), (item.equipped ? int(0x236e72) : int(0x34516c)));
                        GDSettingsDialog::center(graphics, item.name, left + w / 2, top + ((bar ? 26 : 20)));
                        if (bar) {
                            GDSettingsDialog::center(graphics, "x" + jstr(item.count), left + w / 2, top + 60);
                        }
                        slot++;
                    } }
                } else {
                    int row = 0;
                    { Iterator@ jeach2 = this.tasks_Panel.values().iterator(); while (jeach2.hasNext()) {
                        GDQuestUI_Task@ task = cast<GDQuestUI_Task>(jeach2.next());
                        string progress = jstr(Math::min(task.progress, task.target)) + " / " + jstr(task.target);
                        bool done = task.progress >= task.target;
                        bool claim = !task.claimed && done && task.reward > 0;
                        GDSettingsDialog::text(graphics, task.title + "   " + ((claim ? "Claim " + jstr(task.reward) : progress)), x + 15, y + ((this.opened_Panel ? 74 + 44 * row : 45 + 25 * row)), (done ? int(0x8ce6aa) : int(0xe4edf4)));
                        row++;
                    } }
                }
                } catch {
                    @jfinally0 = jcatch();
                } if (!jfdone0) {
                graphics.setFont(oldFont);
                graphics.setColor(oldColor); }
                if (jfinally0 !is null) { jthrow(jfinally0); }
            }
        }
}

namespace GDQuestUI_Panel
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
            @jcell_EMPTY = GDQuestUI_Panel().jinit_GDQuestUI_Panel(GDQuestUI().jinit_GDQuestUI(), "", "", "", 0, 0);
    }

    GDQuestUI_Panel@ jcell_EMPTY;
    GDQuestUI_Panel@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(GDQuestUI_Panel@ value) property { jclinit(); @jcell_EMPTY = value; }
}

