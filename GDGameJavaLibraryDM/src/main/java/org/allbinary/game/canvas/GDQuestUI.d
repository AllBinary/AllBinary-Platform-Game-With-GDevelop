// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDQuestUI;

import jall;
static import java_util_ArrayList;
static import java_util_LinkedHashMap;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_canvas_GDInstructionState;
static import org_allbinary_game_canvas_GDInstruction;
static import org_allbinary_game_canvas_GDSettingsDialog;

//Shared state of the objective, inventory and pause panels in a scene.
final class GDQuestUI : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias LinkedHashMap = java_util_LinkedHashMap.LinkedHashMap;
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    alias GDInstruction = org_allbinary_game_canvas_GDInstruction.GDInstruction;
    alias GDSettingsDialog = org_allbinary_game_canvas_GDSettingsDialog.GDSettingsDialog;
    private LinkedHashMap items; alias items_jfield = items;
    bool enabled; alias enabled_jfield = enabled;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDQuestUI()
{
    this.items = new LinkedHashMap();
}

this()
{
    this.jfields_GDQuestUI();
}
    

    GDQuestUI.Panel panel(string type, string title, string inventory, int w, int h)
    {
        this.enabled = true;
        return new GDQuestUI.Panel(this, type, title, inventory, w, h);
    }
    

    void reset()
    {
        this.items.clear();
        this.enabled = false;
    }
    

    private void quantity(GDInstruction data, string inventory, string id, int count)
    {
        if (!this.items.containsKey(jbox(id))) {
            this.items.put(jbox(id), new GDQuestUI.Item(id, false));
        }
        int total = Math.max(0, count);
        (jcast!(GDQuestUI.Item)(this.items.get(jbox(id)))).count = total;
        data.variables.set(data.scene, "Inventories." ~ jstr(inventory) ~ "." ~ jstr(id) ~ ".Count", Integer.valueOf(total));
    }
    

    bool process(GDInstruction data, string instruction)
    {
        if (jstring_equals("InventoryUI::DefineItem", instruction)) {
            this.items.put(jbox(data.text(data.p(1))), new GDQuestUI.Item(data.text(data.p(2)), jstring_equals("Consumable", data.text(data.p(5)))));
            return true;
        }
        if (jstring_equals("Inventories::SetItemCount", instruction)) {
            this.quantity(data, data.text(data.p(3)), data.text(data.p(4)), jdoubleToInt(data.n(2)));
            return true;
        }
        if (jstring_equals("InventoryUI::AddItems", instruction) || jstring_equals("Inventories::RemoveItem", instruction)) {
            string id = data.text(data.p(2));
            int current = (this.items.containsKey(jbox(id)) ? (jcast!(GDQuestUI.Item)(this.items.get(jbox(id)))).count : 0);
            this.quantity(data, data.text(data.p(1)), id, current + ((jstring_endsWith(instruction, "RemoveItem") ? -1 : jdoubleToInt(data.n(3)))));
            return true;
        }
        if (jstring_equals("Inventories::SetIsItemEquipped", instruction)) {
            GDQuestUI.Item item = jcast!(GDQuestUI.Item)(this.items.get(jbox(data.text(data.p(2)))));
            if (item is null) {
                return false;
            }
            item.equipped_jfield = jstring_equalsIgnoreCase("yes", data.p(3));
            return true;
        }
        data.collect(data.p(0), data.selection);
        bool accepted = false;
        string operation = jstring_substring(instruction, jstring_lastIndexOf(instruction, "::") + 2);
        foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(data.selection)) {
            if (layer.questPanel !is GDQuestUI.Panel.EMPTY) {
                accepted |= layer.questPanel.process(data, layer, operation);
            }
        }
        return accepted;
    }

    static final class Task : JObjectBase
    {
        string title; alias title_jfield = title;
        int target; alias target_jfield = target;
        int reward; alias reward_jfield = reward;
        int progress; alias progress_jfield = progress;
        bool claimed; alias claimed_jfield = claimed;
        

        this(string title, int target, int reward)
        {
            this.title = title;
            this.target_jfield = Math.max(1, target);
            this.reward = reward;
        }
    }

    static final class Item : JObjectBase
    {
        string name; alias name_jfield = name;
        bool consumable; alias consumable_jfield = consumable;
        int count; alias count_jfield = count;
        bool equipped; alias equipped_jfield = equipped;
        

        this(string name, bool consumable)
        {
            this.name = name;
            this.consumable = consumable;
        }
    }

    static final class Panel : JObjectBase
    {
        private GDQuestUI ui; alias ui_jfield = ui;
        private string type; alias type_jfield = type;
        private string title; alias title_jfield = title;
        private string inventory; alias inventory_jfield = inventory;
        private int width; alias width_jfield = width;
        private int height; alias height_jfield = height;
        private LinkedHashMap tasks; alias tasks_jfield = tasks;
        private bool opened; alias opened_jfield = opened;
        private bool interactive = true; alias interactive_jfield = interactive;
        private long closed = cast(long) (-1); alias closed_jfield = closed;
        private long used = cast(long) (-1); alias used_jfield = used;
        private long claimed = cast(long) (-1); alias claimed_jfield = claimed;
        private long sampled = cast(long) (-1); alias sampled_jfield = sampled;
        private string banner = ""; alias banner_jfield = banner;
        private long until; alias until_jfield = until;
        private double previousScale = 1.0; alias previousScale_jfield = previousScale;
        private int markerX; alias markerX_jfield = markerX;
        private int markerY; alias markerY_jfield = markerY;
        private bool pointing; alias pointing_jfield = pointing;
        private static __gshared GDQuestUI.Panel jcell_EMPTY;
        static ref GDQuestUI.Panel EMPTY() { jclinit(); return jcell_EMPTY; }
    private static __gshared bool jclinitDone;
    static synchronized void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        jcell_EMPTY = new GDQuestUI.Panel(new GDQuestUI(), "", "", "", 0, 0);
    }

    // Java field initializers and instance initializer blocks run after the super constructor
    private void jfields_Panel()
    {
        this.tasks = new LinkedHashMap();
    }
        

        this(GDQuestUI ui, string type, string title, string inventory, int width, int height)
        {
            this.jfields_Panel();
            this.ui = ui;
            this.type = type;
            this.title = title;
            this.inventory = inventory;
            this.width_jfield = width;
            this.height_jfield = height;
        }
        

        private void show(GDInstructionState state, bool open)
        {
            if (this.opened == open) {
                return;
            }
            if (jstring_equals("PauseDialog", this.type)) {
                if (open) {
                    this.previousScale = state.timeScale;
                }
                state.timeScale = (open ? 0 : this.previousScale);
            }
            this.opened = open;
            if (!open) {
                this.closed_jfield = state.frameIndex();
            }
        }
        

        private void input(GDInstruction data, GDGameLayer layer)
        {
            GDInstructionState state = data.state;
            long frame = state.frameIndex();
            if (frame == this.sampled) {
                return;
            }
            this.sampled = frame;
            if (this.opened && state.justPressed("Escape") && !jstring_equals("PauseDialog", this.type)) {
                this.show(state, false);
            }
            if (!this.opened && !jstring_equals("InventoryBar", this.type)) {
                return;
            }
            if (jstring_equals("MissionsDialog", this.type)) {
                int row = 0;
                foreach (GDQuestUI.Task task; jiterableOf!(GDQuestUI.Task)(this.tasks.values())) {
                    if (!task.claimed && task.progress >= task.target_jfield && state.titleHit(layer, jtyped(cast(int[])[this.width_jfield, this.height_jfield, 12, 54 + row * 44, this.width_jfield - 24, 40])) == 0) {
                        this.claimed = frame;
                        task.claimed = true;
                        data.variables.set(layer.gdObject, "ClaimedAmount", Integer.valueOf(task.reward));
                    }
                    row++;
                }
            } else if (jstring_equals("PauseDialog", this.type)) {
                if (state.titleHit(layer, jtyped(cast(int[])[this.width_jfield, this.height_jfield, 0, 50, this.width_jfield, this.height_jfield - 50])) == 0) {
                    this.show(state, false);
                }
            } else if (this.interactive) {
                int slot = 0;
                foreach (string key; jiterableOf!(string)(this.ui.items.keySet())) {
                    GDQuestUI.Item item = jcast!(GDQuestUI.Item)(this.ui.items.get(jbox(key)));
                    if (item.count < 1) {
                        continue;
                    }
                    bool bar = jstring_equals("InventoryBar", this.type);
                    int x = (bar ? slot * 84 : 12);
                    int y = (bar ? 8 : 54 + slot * 44);
                    int w = (bar ? 80 : this.width_jfield - 24);
                    if (item.consumable && (state.justPressed("Num" ~ jstr((slot + 1))) || state.titleHit(layer, jtyped(cast(int[])[this.width_jfield, this.height_jfield, x, y, w, (bar ? 88 : 40)])) == 0)) {
                        this.ui.quantity(data, this.inventory, key, item.count - 1);
                        this.used = frame;
                        break;
                    }
                    slot++;
                }
            }
        }
        

        private bool process(GDInstruction data, GDGameLayer layer, string op)
        {
            GDInstructionState state = data.state;
            this.input(data, layer);
            switch (op) {
            case "IsOpen": {
                    return this.opened;
            }
            case "WasClosed": {
                    return this.closed_jfield == state.frameIndex();
            }
            case "WasItemUsed": {
                    return this.used == state.frameIndex();
            }
            case "WasRewardClaimed": {
                    return this.claimed == state.frameIndex();
            }
            case "Toggle": {
                    this.show(state, !this.opened);
                    break;
            }
            case "Open": {
                    this.show(state, true);
                    break;
            }
            case "Close": {
                    this.show(state, false);
                    break;
            }
            case "SetInteractive": {
                    this.interactive = jstring_equalsIgnoreCase("yes", data.p(1));
                    break;
            }
            case "StartMission": {
                    this.banner = jstr(data.text(data.p(1))) ~ "  -  " ~ jstr(data.text(data.p(2)));
                    this.until = System.currentTimeMillis() + 4000L;
                    break;
            }
            case "CompleteMission": {
                    this.banner = "Mission complete!";
                    this.until = System.currentTimeMillis() + 4000L;
                    break;
            }
            case "AddMission":
            case "AddObjective": {
                    bool mission = jstring_equals(op, "AddMission");
                    this.tasks.put(jbox(data.text(data.p(1))), new GDQuestUI.Task(data.text(data.p(2)), jdoubleToInt(data.n((mission ? 4 : 3))), (mission ? jdoubleToInt(data.n(5)) : 0)));
                    break;
            }
            case "AddObjectiveProgress":
            case "CompleteObjective":
            case "SetMissionProgress":
            case "AddMissionProgress": {
                    GDQuestUI.Task task = jcast!(GDQuestUI.Task)(this.tasks.get(jbox(data.text(data.p(1)))));
                    if (task is null) {
                        return false;
                    }
                    if (jstring_equals(op, "CompleteObjective")) {
                        task.progress = task.target_jfield;
                    } else if (jstring_equals(op, "SetMissionProgress")) {
                        task.progress = jdoubleToInt(data.n(2));
                    } else {
                        jold(task.progress).op!"+"(jdoubleToInt(data.n(2)));
                    }
                    break;
            }
            case "PointToObject": {
                    ArrayList targets = new ArrayList();
                    data.collect(data.p(2), targets);
                    this.pointing = !targets.isEmpty();
                    if (this.pointing) {
                        this.markerX = (jcast!(GDGameLayer)(targets.get(0))).gdObject.CenterX();
                        this.markerY = (jcast!(GDGameLayer)(targets.get(0))).gdObject.Y() - 16;
                    }
                    break;
            }
            case "ClearTarget": {
                    this.pointing = false;
                    break;
            }
            default: {
                    return false;
            }
            }
            return true;
        }
        

        void paint(Graphics graphics, int x, int y)
        {
            if (jstring_endsWith(this.type, "Dialog") && !this.opened) {
                return;
            }
            Font oldFont = graphics.getFont();
            int oldColor = graphics.getColor();
            { bool jthrown0; void jfinally0() {
                graphics.setFont(oldFont);
                graphics.setColor(oldColor);
            }
            try {
                graphics.setFont(Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_BOLD, 16));
                if (jstring_equals(this.type, "ObjectiveMarker")) {
                    if (this.pointing) {
                        GDSettingsDialog.center(graphics, "V", this.markerX, this.markerY);
                    }
                    return;
                }
                if (jstring_equals(this.type, "MissionBanner")) {
                    if (System.currentTimeMillis() < this.until) {
                        GDSettingsDialog.box(graphics, x, y, this.width_jfield, 46, 0x263e5b);
                        GDSettingsDialog.center(graphics, this.banner, x + this.width_jfield / 2, y + 23);
                    }
                    return;
                }
                GDSettingsDialog.box(graphics, x, y, this.width_jfield, this.height_jfield, 0x162840);
                GDSettingsDialog.center(graphics, this.title, x + this.width_jfield / 2, y + 18);
                if (jstring_equals(this.type, "PauseDialog")) {
                    GDSettingsDialog.center(graphics, "Resume", x + this.width_jfield / 2, y + this.height_jfield / 2);
                } else if (jstring_startsWith(this.type, "Inventory")) {
                    int slot = 0;
                    foreach (GDQuestUI.Item item; jiterableOf!(GDQuestUI.Item)(this.ui.items.values())) {
                        if (item.count < 1) {
                            continue;
                        }
                        bool bar = jstring_equals(this.type, "InventoryBar");
                        int left = (bar ? x + slot * 84 + 2 : x + 12);
                        int top = (bar ? y + 10 : y + 54 + slot * 44);
                        int w = (bar ? 80 : this.width_jfield - 24);
                        GDSettingsDialog.box(graphics, left, top, w, (bar ? 86 : 40), (item.equipped_jfield ? 0x236e72 : 0x34516c));
                        GDSettingsDialog.center(graphics, item.name, left + w / 2, top + ((bar ? 26 : 20)));
                        if (bar) {
                            GDSettingsDialog.center(graphics, "x" ~ jstr(item.count), left + w / 2, top + 60);
                        }
                        slot++;
                    }
                } else {
                    int row = 0;
                    foreach (GDQuestUI.Task task; jiterableOf!(GDQuestUI.Task)(this.tasks.values())) {
                        string progress = jstr(Math.min(task.progress, task.target_jfield)) ~ " / " ~ jstr(task.target_jfield);
                        bool done = task.progress >= task.target_jfield;
                        bool claim = !task.claimed && done && task.reward > 0;
                        GDSettingsDialog.text(graphics, jstr(task.title) ~ "   " ~ jstr(((claim ? "Claim " ~ jstr(task.reward) : progress))), x + 15, y + ((this.opened ? 74 + 44 * row : 45 + 25 * row)), (done ? 0x8ce6aa : 0xe4edf4));
                        row++;
                    }
                }
            } catch (Throwable jthrowable0) { jthrown0 = true; jfinally0(); throw jthrowable0; } finally { if (!jthrown0) { jfinally0(); } } }
        }
    }
}

