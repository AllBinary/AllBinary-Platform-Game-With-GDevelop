// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/java/util/LinkedHashMap.dart';
import 'package:allbinary/javax/microedition/lcdui/Font.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstruction.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSettingsDialog.dart' hide Item;

// Shared state of the objective, inventory and pause panels in a scene. 
class GDQuestUI {
    dynamic items;
    bool enabled = false;

    // Java field initializers run after the base constructor
    void initFieldsGDQuestUI() {
    this.items = LinkedHashMap();
    this.enabled = false;
    }

    GDQuestUI() {
        this.initFieldsGDQuestUI();
    }
    

    Panel panel(String type, String title, String inventory, int w, int h) {
        this.enabled = true;
        return Panel(this, type, title, inventory, w, h);
    }
    

    void reset() {
        this.items.clear();
        this.enabled = false;
    }
    

    void quantity(dynamic data, dynamic inventory, dynamic id, int count) {
        if (!this.items.containsKey(id)) {
            this.items.put(id, Item(id, false));
        }
        final int total = (0 > count ? 0 : count);
        this.items.get(id).count = total;
        data.variables.set(data.scene, "Inventories." + jstr(inventory) + "." + jstr(id) + ".Count", total);
    }
    

    bool process(GDInstruction data, String instruction) {
        if (("InventoryUI::DefineItem" == instruction)) {
            this.items.put(data.text(data.p(1)), Item(data.text(data.p(2)), ("Consumable" == data.text(data.p(5)))));
            return true;
        }
        if (("Inventories::SetItemCount" == instruction)) {
            this.quantity(data, data.text(data.p(3)), data.text(data.p(4)), JMath.toInt32(data.n(2)));
            return true;
        }
        if (("InventoryUI::AddItems" == instruction) || ("Inventories::RemoveItem" == instruction)) {
            final String id = data.text(data.p(2));
            final int current = (this.items.containsKey(id) ? this.items.get(id).count : 0);
            this.quantity(data, data.text(data.p(1)), id, jint(current + ((instruction.endsWith("RemoveItem") ? -1 : JMath.toInt32(data.n(3))))));
            return true;
        }
        if (("Inventories::SetIsItemEquipped" == instruction)) {
            final dynamic item = this.items.get(data.text(data.p(2)));
            if (item == null) {
                return false;
            }
            item.equipped = ("yes".toLowerCase() == data.p(3).toLowerCase());
            return true;
        }
        data.collect(data.p(0), data.selection);
        bool accepted = false;
        final String operation = instruction.substring(jint(JString.lastIndexOf(instruction, "::") + 2));
        for (GDGameLayer layer in jiterate<GDGameLayer>(data.selection)) {
            if (!identical(layer.questPanel, Panel.EMPTY)) {
                accepted |= layer.questPanel.process(data, layer, operation);
            }
        }
        return accepted;
    }
}

class Task {
    dynamic title;
    int target = 0;
    int reward = 0;
    int progress = 0;
    bool claimed = false;

    // Java field initializers run after the base constructor
    void initFieldsTask() {
        
        
        
        this.progress = 0;
        this.claimed = false;
    }
        

        Task(dynamic title, int target, int reward) {
            this.initFieldsTask();
            this.title = title;
            this.target = (1 > target ? 1 : target);
            this.reward = reward;
        }
}

class Item {
    dynamic name;
    bool consumable = false;
    int count = 0;
    bool equipped = false;

    // Java field initializers run after the base constructor
    void initFieldsItem() {
        
        
        this.count = 0;
        this.equipped = false;
    }
        

        Item(dynamic name, bool consumable) {
            this.initFieldsItem();
            this.name = name;
            this.consumable = consumable;
        }
}

class Panel {
        static final Panel EMPTY = Panel(GDQuestUI(), "", "", "", 0, 0);
    late GDQuestUI ui;
    late String type;
    dynamic title;
    dynamic inventory;
    int width = 0;
    int height = 0;
    late LinkedHashMap tasks;
    bool opened = false;
    bool interactive = false;
    int closed = 0;
    int used = 0;
    int claimed = 0;
    int sampled = 0;
    late String banner;
    int until = 0;
    double previousScale = 0.0;
    int markerX = 0;
    int markerY = 0;
    bool pointing = false;

    // Java field initializers run after the base constructor
    void initFieldsPanel() {
        
        
        
        
        
        
        this.tasks = LinkedHashMap();
        this.opened = false;
        this.interactive = true;
        this.closed = -1;
        this.used = -1;
        this.claimed = -1;
        this.sampled = -1;
        this.banner = "";
        this.until = 0;
        this.previousScale = 1.0;
        this.markerX = 0;
        this.markerY = 0;
        this.pointing = false;
    }
        

        Panel(GDQuestUI ui, String type, String title, String inventory, int width, int height) {
            this.initFieldsPanel();
            this.ui = ui;
            this.type = type;
            this.title = title;
            this.inventory = inventory;
            this.width = width;
            this.height = height;
        }
        

        void show(GDInstructionState state, bool open) {
            if (this.opened == open) {
                return;
            }
            if (("PauseDialog" == this.type)) {
                if (open) {
                    this.previousScale = state.timeScale;
                }
                state.timeScale = (open ? 0.0 : this.previousScale);
            }
            this.opened = open;
            if (!open) {
                this.closed = state.frameIndex();
            }
        }
        

        void input(dynamic data, GDGameLayer layer) {
            final GDInstructionState state = data.state;
            final int frame = state.frameIndex();
            if (frame == this.sampled) {
                return;
            }
            this.sampled = frame;
            if (this.opened && state.justPressed("Escape") && !("PauseDialog" == this.type)) {
                this.show(state, false);
            }
            if (!this.opened && !("InventoryBar" == this.type)) {
                return;
            }
            if (("MissionsDialog" == this.type)) {
                int row = 0;
                for (Task task in jiterate<Task>(this.tasks.values())) {
                    if (!task.claimed && task.progress >= task.target && state.titleHit(layer, jTagJavaArray('INT', <int>[this.width, this.height, 12, jint(54 + row * 44), jint(this.width - 24), 40])) == 0) {
                        this.claimed = frame;
                        task.claimed = true;
                        data.variables.set(layer.gdObject, "ClaimedAmount", task.reward);
                    }
                    row = jint(row + 1);
                }
            } else if (("PauseDialog" == this.type)) {
                if (state.titleHit(layer, jTagJavaArray('INT', <int>[this.width, this.height, 0, 50, this.width, jint(this.height - 50)])) == 0) {
                    this.show(state, false);
                }
            } else if (this.interactive) {
                int slot = 0;
                for (String key in jiterate<String>(this.ui.items.keySet())) {
                    final Item item = this.ui.items.get(key);
                    if (item.count < 1) {
                        continue;
                    }
                    final bool bar = ("InventoryBar" == this.type);
                    final int x = (bar ? jint(slot * 84) : 12);
                    final int y = (bar ? 8 : jint(54 + slot * 44));
                    final int w = (bar ? 80 : jint(this.width - 24));
                    if (item.consumable && (state.justPressed("Num" + jstr(jint((slot + 1)))) || state.titleHit(layer, jTagJavaArray('INT', <int>[this.width, this.height, x, y, w, (bar ? 88 : 40)])) == 0)) {
                        this.ui.quantity(data, this.inventory, key, jint(item.count - 1));
                        this.used = frame;
                        break;
                    }
                    slot = jint(slot + 1);
                }
            }
        }
        

        bool process(dynamic data, GDGameLayer layer, String op) {
            final GDInstructionState state = data.state;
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
                    this.interactive = ("yes".toLowerCase() == data.p(1).toLowerCase());
                    break;
                case "StartMission":
                    this.banner = jstr(data.text(data.p(1))) + "  -  " + jstr(data.text(data.p(2)));
                    this.until = JSystem.currentTimeMillis() + 4000;
                    break;
                case "CompleteMission":
                    this.banner = "Mission complete!";
                    this.until = JSystem.currentTimeMillis() + 4000;
                    break;
                case "AddMission":
                case "AddObjective":
                    final bool mission = (op == "AddMission");
                    this.tasks.put(data.text(data.p(1)), Task(data.text(data.p(2)), JMath.toInt32(data.n((mission ? 4 : 3))), (mission ? JMath.toInt32(data.n(5)) : 0)));
                    break;
                case "AddObjectiveProgress":
                case "CompleteObjective":
                case "SetMissionProgress":
                case "AddMissionProgress":
                    final dynamic task = this.tasks.get(data.text(data.p(1)));
                    if (task == null) {
                        return false;
                    }
                    if ((op == "CompleteObjective")) {
                        task.progress = task.target;
                    } else if ((op == "SetMissionProgress")) {
                        task.progress = JMath.toInt32(data.n(2));
                    } else {
                        task.progress = jint(task.progress + JMath.toInt32(data.n(2)));
                    }
                    break;
                case "PointToObject":
                    final ArrayList targets = ArrayList();
                    data.collect(data.p(2), targets);
                    this.pointing = !targets.isEmpty();
                    if (this.pointing) {
                        this.markerX = targets.get(0).gdObject.CenterX();
                        this.markerY = jint(targets.get(0).gdObject.Y() - 16);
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
        

        void paint(dynamic graphics, int x, int y) {
            if (this.type.endsWith("Dialog") && !this.opened) {
                return;
            }
            final dynamic oldFont = graphics.getFont();
            final int oldColor = graphics.getColor();
            try {
                graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 16));
                if ((this.type == "ObjectiveMarker")) {
                    if (this.pointing) {
                        GDSettingsDialog.center(graphics, "V", this.markerX, this.markerY);
                    }
                    return;
                }
                if ((this.type == "MissionBanner")) {
                    if (JSystem.currentTimeMillis() < this.until) {
                        GDSettingsDialog.box(graphics, x, y, this.width, 46, 0x263e5b);
                        GDSettingsDialog.center(graphics, this.banner, jint(x + this.width ~/ 2), jint(y + 23));
                    }
                    return;
                }
                GDSettingsDialog.box(graphics, x, y, this.width, this.height, 0x162840);
                GDSettingsDialog.center(graphics, this.title, jint(x + this.width ~/ 2), jint(y + 18));
                if ((this.type == "PauseDialog")) {
                    GDSettingsDialog.center(graphics, "Resume", jint(x + this.width ~/ 2), jint(y + this.height ~/ 2));
                } else if (this.type.startsWith("Inventory")) {
                    int slot = 0;
                    for (Item item in jiterate<Item>(this.ui.items.values())) {
                        if (item.count < 1) {
                            continue;
                        }
                        final bool bar = (this.type == "InventoryBar");
                        final int left = (bar ? jint(x + slot * 84 + 2) : jint(x + 12));
                        final int top = (bar ? jint(y + 10) : jint(y + 54 + slot * 44));
                        final int w = (bar ? 80 : jint(this.width - 24));
                        GDSettingsDialog.box(graphics, left, top, w, (bar ? 86 : 40), (item.equipped ? 0x236e72 : 0x34516c));
                        GDSettingsDialog.center(graphics, item.name, jint(left + w ~/ 2), jint(top + ((bar ? 26 : 20))));
                        if (bar) {
                            GDSettingsDialog.center(graphics, "x" + jstr(item.count), jint(left + w ~/ 2), jint(top + 60));
                        }
                        slot = jint(slot + 1);
                    }
                } else {
                    int row = 0;
                    for (Task task in jiterate<Task>(this.tasks.values())) {
                        final String progress = jstr(JMath.minInt(task.progress, task.target)) + " / " + jstr(task.target);
                        final bool done = task.progress >= task.target;
                        final bool claim = !task.claimed && done && task.reward > 0;
                        GDSettingsDialog.text(graphics, jfieldstr(() => task.title) + "   " + jstr(((claim ? "Claim " + jstr(task.reward) : progress))), jint(x + 15), jint(y + ((this.opened ? jint(74 + 44 * row) : jint(45 + 25 * row)))), (done ? 0x8ce6aa : 0xe4edf4));
                        row = jint(row + 1);
                    }
                }
            } finally {
                graphics.setFont(oldFont);
                graphics.setColor(oldColor);
            }
        }
}

