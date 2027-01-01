// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using Font = javax.microedition.lcdui.Font;
using Graphics = javax.microedition.lcdui.Graphics;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;

namespace org.allbinary.game.canvas;

// Shared state of the objective, inventory and pause panels in a scene. 
public class GDQuestUI
{
    public class Task
    {
        public readonly string title;
        public readonly int target;
        public readonly int reward;
        public int progress = 0;
        public bool claimed = false;
        public Task(string title, int target, int reward)
        {
            this.title = title;
            this.target = Math.Max(1, target);
            this.reward = reward;
        }

    }
    public class Item
    {
        public readonly string name;
        public readonly bool consumable;
        public int count = 0;
        public bool equipped = false;
        public Item(string name, bool consumable)
        {
            this.name = name;
            this.consumable = consumable;
        }

    }
    public class Panel
    {
        public static readonly Panel EMPTY = new Panel(new GDQuestUI(), "", "", "", 0, 0);
        internal readonly GDQuestUI ui;
        internal readonly string type;
        internal readonly string title;
        internal readonly string inventory;
        internal readonly int width;
        internal readonly int height;
        internal readonly LinkedHashMap<string, Task> tasks = new LinkedHashMap<string, Task>();
        internal bool opened = false;
        internal bool interactive = true;
        internal long closed = unchecked(((long) (-1)));
        internal long used = unchecked(((long) (-1)));
        internal long claimed = unchecked(((long) (-1)));
        internal long sampled = unchecked(((long) (-1)));
        internal string banner = "";
        internal long until = 0L;
        internal double previousScale = 1.0;
        internal int markerX = 0;
        internal int markerY = 0;
        internal bool pointing = false;
        public Panel(GDQuestUI ui, string type, string title, string inventory, int width, int height)
        {
            this.ui = ui;
            this.type = type;
            this.title = title;
            this.inventory = inventory;
            this.width = width;
            this.height = height;
        }

        internal void show(GDInstructionState state, bool open)
        {
            if (this.opened == open) {
                return;
            }
            if ("PauseDialog".Equals(this.type)) {
                if (open) {
                    this.previousScale = state.timeScale;
                }
                state.timeScale = (open ? 0 : this.previousScale);
            }
            this.opened = open;
            if (!open) {
                this.closed = state.frameIndex();
            }
        }

        // throws Exception
        internal void input(GDInstruction data, GDGameLayer layer)
        {
            GDInstructionState state = data.state;
            long frame = state.frameIndex();
            if (frame == this.sampled) {
                return;
            }
            this.sampled = frame;
            if (this.opened && state.justPressed("Escape") && !"PauseDialog".Equals(this.type)) {
                this.show(state, false);
            }
            if (!this.opened && !"InventoryBar".Equals(this.type)) {
                return;
            }
            if ("MissionsDialog".Equals(this.type)) {
                int row = 0;
                foreach (Task task in this.tasks.values()) {
                    if (!task.claimed && task.progress >= task.target && state.titleHit(layer, new int[] { this.width, this.height, 12, 54 + row * 44, this.width - 24, 40 }) == 0) {
                        this.claimed = frame;
                        task.claimed = true;
                        data.variables.set(layer.gdObject, "ClaimedAmount", task.reward);
                    }
                    row++;
                }
            } else if ("PauseDialog".Equals(this.type)) {
                if (state.titleHit(layer, new int[] { this.width, this.height, 0, 50, this.width, this.height - 50 }) == 0) {
                    this.show(state, false);
                }
            } else if (this.interactive) {
                int slot = 0;
                foreach (string key in this.ui.items.keySet()) {
                    Item item = this.ui.items.get(key);
                    if (item.count < 1) {
                        continue;
                    }
                    bool bar = "InventoryBar".Equals(this.type);
                    int x = (bar ? slot * 84 : 12);
                    int y = (bar ? 8 : 54 + slot * 44);
                    int w = (bar ? 80 : this.width - 24);
                    if (item.consumable && (state.justPressed("Num" + (slot + 1)) || state.titleHit(layer, new int[] { this.width, this.height, x, y, w, (bar ? 88 : 40) }) == 0)) {
                        this.ui.quantity(data, this.inventory, key, item.count - 1);
                        this.used = frame;
                        break;
                    }
                    slot++;
                }
            }
        }

        // throws Exception
        internal bool process(GDInstruction data, GDGameLayer layer, string op)
        {
            GDInstructionState state = data.state;
            this.input(data, layer);
            switch (op) {
                case "IsOpen":
                    return this.opened;
                case "WasClosed":
                    return this.closed == state.frameIndex();
                case "WasItemUsed":
                    return this.used == state.frameIndex();
                case "WasRewardClaimed":
                    return this.claimed == state.frameIndex();
                case "Toggle":
                    this.show(state, !this.opened);
                    break;
                case "Open":
                    this.show(state, true);
                    break;
                case "Close":
                    this.show(state, false);
                    break;
                case "SetInteractive":
                    this.interactive = string.Equals("yes", data.p(1), StringComparison.OrdinalIgnoreCase);
                    break;
                case "StartMission":
                    this.banner = JavaText.of(data.text(data.p(1))) + "  -  " + JavaText.of(data.text(data.p(2)));
                    this.until = DateTimeOffset.Now.ToUnixTimeMilliseconds() + 4000;
                    break;
                case "CompleteMission":
                    this.banner = "Mission complete!";
                    this.until = DateTimeOffset.Now.ToUnixTimeMilliseconds() + 4000;
                    break;
                case "AddMission":
                case "AddObjective": {
                    bool mission = op.Equals("AddMission");
                    this.tasks.put(data.text(data.p(1)), new Task(data.text(data.p(2)), ((int) data.n((mission ? 4 : 3))), (mission ? ((int) data.n(5)) : 0)));
                    break;
                }
                case "AddObjectiveProgress":
                case "CompleteObjective":
                case "SetMissionProgress":
                case "AddMissionProgress": {
                    Task task = this.tasks.get(data.text(data.p(1)));
                    if (task == null) {
                        return false;
                    }
                    if (op.Equals("CompleteObjective")) {
                        task.progress = task.target;
                    } else if (op.Equals("SetMissionProgress")) {
                        task.progress = ((int) data.n(2));
                    } else {
                        task.progress += ((int) data.n(2));
                    }
                    break;
                }
                case "PointToObject": {
                    ArrayList<GDGameLayer> targets = new ArrayList<GDGameLayer>();
                    data.collect(data.p(2), targets);
                    this.pointing = !targets.isEmpty();
                    if (this.pointing) {
                        this.markerX = targets.get(0).gdObject.CenterX();
                        this.markerY = targets.get(0).gdObject.Y() - 16;
                    }
                    break;
                }
                case "ClearTarget":
                    this.pointing = false;
                    break;
                default:
                    return false;
            }
            return true;
        }

        public virtual void paint(Graphics graphics, int x, int y)
        {
            if (this.type.endsWith("Dialog") && !this.opened) {
                return;
            }
            Font oldFont = graphics.getFont();
            int oldColor = graphics.getColor();
            try {
                graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 16));
                if (this.type.Equals("ObjectiveMarker")) {
                    if (this.pointing) {
                        GDSettingsDialog.center(graphics, "V", this.markerX, this.markerY);
                    }
                    return;
                }
                if (this.type.Equals("MissionBanner")) {
                    if (DateTimeOffset.Now.ToUnixTimeMilliseconds() < this.until) {
                        GDSettingsDialog.box(graphics, x, y, this.width, 46, 0x263e5b);
                        GDSettingsDialog.center(graphics, this.banner, x + this.width / 2, y + 23);
                    }
                    return;
                }
                GDSettingsDialog.box(graphics, x, y, this.width, this.height, 0x162840);
                GDSettingsDialog.center(graphics, this.title, x + this.width / 2, y + 18);
                if (this.type.Equals("PauseDialog")) {
                    GDSettingsDialog.center(graphics, "Resume", x + this.width / 2, y + this.height / 2);
                } else if (this.type.startsWith("Inventory")) {
                    int slot = 0;
                    foreach (Item item in this.ui.items.values()) {
                        if (item.count < 1) {
                            continue;
                        }
                        bool bar = this.type.Equals("InventoryBar");
                        int left = (bar ? x + slot * 84 + 2 : x + 12);
                        int top = (bar ? y + 10 : y + 54 + slot * 44);
                        int w = (bar ? 80 : this.width - 24);
                        GDSettingsDialog.box(graphics, left, top, w, (bar ? 86 : 40), (item.equipped ? 0x236e72 : 0x34516c));
                        GDSettingsDialog.center(graphics, item.name, left + w / 2, top + ((bar ? 26 : 20)));
                        if (bar) {
                            GDSettingsDialog.center(graphics, "x" + JavaText.of(item.count), left + w / 2, top + 60);
                        }
                        slot++;
                    }
                } else {
                    int row = 0;
                    foreach (Task task in this.tasks.values()) {
                        string progress = JavaText.of(Math.Min(task.progress, task.target)) + " / " + JavaText.of(task.target);
                        bool done = task.progress >= task.target;
                        bool claim = !task.claimed && done && task.reward > 0;
                        GDSettingsDialog.text(graphics, JavaText.of(task.title) + "   " + JavaText.of(((claim ? "Claim " + JavaText.of(task.reward) : progress))), x + 15, y + ((this.opened ? 74 + 44 * row : 45 + 25 * row)), (done ? 0x8ce6aa : 0xe4edf4));
                        row++;
                    }
                }
            } finally {
                graphics.setFont(oldFont);
                graphics.setColor(oldColor);
            }
        }

    }
    private readonly LinkedHashMap<string, Item> items = new LinkedHashMap<string, Item>();
    public bool enabled = false;
    public virtual Panel panel(string type, string title, string inventory, int w, int h)
    {
        this.enabled = true;
        return new Panel(this, type, title, inventory, w, h);
    }

    public virtual void reset()
    {
        this.items.clear();
        this.enabled = false;
    }

    // throws Exception
    private void quantity(GDInstruction data, string inventory, string id, int count)
    {
        if (!this.items.containsKey(id)) {
            this.items.put(id, new Item(id, false));
        }
        int total = Math.Max(0, count);
        this.items.get(id).count = total;
        data.variables.set(data.scene, "Inventories." + JavaText.of(inventory) + "." + JavaText.of(id) + ".Count", total);
    }

    // throws Exception
    public virtual bool process(GDInstruction data, string instruction)
    {
        if ("InventoryUI::DefineItem".Equals(instruction)) {
            this.items.put(data.text(data.p(1)), new Item(data.text(data.p(2)), "Consumable".Equals(data.text(data.p(5)))));
            return true;
        }
        if ("Inventories::SetItemCount".Equals(instruction)) {
            this.quantity(data, data.text(data.p(3)), data.text(data.p(4)), ((int) data.n(2)));
            return true;
        }
        if ("InventoryUI::AddItems".Equals(instruction) || "Inventories::RemoveItem".Equals(instruction)) {
            string id = data.text(data.p(2));
            int current = (this.items.containsKey(id) ? this.items.get(id).count : 0);
            this.quantity(data, data.text(data.p(1)), id, current + ((instruction.endsWith("RemoveItem") ? -1 : ((int) data.n(3)))));
            return true;
        }
        if ("Inventories::SetIsItemEquipped".Equals(instruction)) {
            Item item = this.items.get(data.text(data.p(2)));
            if (item == null) {
                return false;
            }
            item.equipped = string.Equals("yes", data.p(3), StringComparison.OrdinalIgnoreCase);
            return true;
        }
        data.collect(data.p(0), data.selection);
        bool accepted = false;
        string operation = instruction.Substring(instruction.lastIndexOf("::") + 2);
        foreach (GDGameLayer layer in data.selection) {
            if (layer.questPanel != Panel.EMPTY) {
                accepted |= layer.questPanel.process(data, layer, operation);
            }
        }
        return accepted;
    }

}

