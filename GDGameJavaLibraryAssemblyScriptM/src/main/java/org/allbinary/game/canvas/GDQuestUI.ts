// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import java.util.LinkedHashMap
// import javax.microedition.lcdui.Font
// import javax.microedition.lcdui.Graphics
// import org.allbinary.game.layer.GDGameLayer

// Shared state of the objective, inventory and pause panels in a scene. 
@global export class GDQuestUI extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDQuestUI";
    }
    items: LinkedHashMap | null = null;
    enabled: bool = false;

    jfields_GDQuestUI(): void {
    this.items = new LinkedHashMap().jinit_LinkedHashMap_0();
    this.enabled = false;
    }

    jinit_GDQuestUI_0(): GDQuestUI {
        super.jinit_JObject_0();
        this.jfields_GDQuestUI();
        return this;
    }
    

    panel(type: string | null, title: string | null, inventory: string | null, w: i32, h: i32): Panel | null {
        if (JThrowable.pending !== null) return null;
        this.enabled = true;
        return new Panel().jinit_Panel_6(this, type, title, inventory, w, h);
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        this.items!.clear(); if (JThrowable.pending !== null) return;
        this.enabled = false;
    }
    

    quantity(data: GDInstruction | null, inventory: string | null, id: string | null, count: i32): void {
        if (JThrowable.pending !== null) return;
        if (!this.items!.containsKey(id)) { if (JThrowable.pending !== null) return;
            this.items!.put(id, new Item().jinit_Item_2(id, false)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let total: i32 = JMath.max(0, count); if (JThrowable.pending !== null) return;
        { const jo = this.items!.get(id); if (JThrowable.pending !== null) return; jnp(jo).count = total; }; if (JThrowable.pending !== null) return;
        data!.variables!.set(data!.scene, jstr(jstr(jstr(jstr("Inventories.") + jstr(inventory)) + jstr(".")) + jstr(id)) + jstr(".Count"), jbox(total)); if (JThrowable.pending !== null) return;
    }
    

    process(data: GDInstruction | null, instruction: string | null): bool {
        if (JThrowable.pending !== null) return false;
        if (JString.equals1("InventoryUI::DefineItem", instruction)) { if (JThrowable.pending !== null) return false;
            this.items!.put(data!.text(data!.p(1)), new Item().jinit_Item_2(data!.text(data!.p(2)), JString.equals1("Consumable", data!.text(data!.p(5))))); if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("Inventories::SetItemCount", instruction)) { if (JThrowable.pending !== null) return false;
            this.quantity(data, data!.text(data!.p(3)), data!.text(data!.p(4)), JMath.toInt(data!.n(2))); if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("InventoryUI::AddItems", instruction) || JString.equals1("Inventories::RemoveItem", instruction)) { if (JThrowable.pending !== null) return false;
            let id: string | null = data!.text(data!.p(2)); if (JThrowable.pending !== null) return false;
            let current: i32 = (this.items!.containsKey(id) ? jnp(this.items!.get(id)).count : 0); if (JThrowable.pending !== null) return false;
            this.quantity(data, data!.text(data!.p(1)), id, current + ((JString.endsWith1(instruction, "RemoveItem") ? -1 : JMath.toInt(data!.n(3))))); if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("Inventories::SetIsItemEquipped", instruction)) { if (JThrowable.pending !== null) return false;
            let item: Item | null = changetype<Item | null>(this.items!.get(data!.text(data!.p(2)))); if (JThrowable.pending !== null) return false;
            if (item == null) {
                return false;
            }
            { const jo = item; const jt = JString.equalsIgnoreCase1("yes", data!.p(3)); if (JThrowable.pending !== null) return false; jo!.equipped = jt; }; if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        data!.collect(data!.p(0), data!.selection); if (JThrowable.pending !== null) return false;
        let accepted: bool = false;
        let operation: string | null = JString.substring1(instruction, JString.lastIndexOf1(instruction, "::") + 2); if (JThrowable.pending !== null) return false;
        const jiterable_5 = data!.selection;
        const jiterator_5 = jiterable_5!.iterator()!;
        while (jiterator_5.hasNext()) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_5.next());
            if (layer!.questPanel != Panel.EMPTY) {
                { const jt = layer!.questPanel!.process(data, layer, operation); if (JThrowable.pending !== null) return false; accepted |= jt; }; if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return accepted;
    }
}

@global export class Task extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Task";
    }
    title: string | null = null;
    target: i32 = 0;
    reward: i32 = 0;
    progress: i32 = 0;
    claimed: bool = false;

    jfields_Task(): void {
        
        
        
        this.progress = 0;
        this.claimed = false;
    }
        

        jinit_Task_3(title: string | null, target: i32, reward: i32): Task {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Task();
            this.title = title;
            { const jt = JMath.max(1, target); if (JThrowable.pending !== null) return this; this.target = jt; }; if (JThrowable.pending !== null) return this;
            this.reward = reward;
            return this;
        }
}

@global export class Item extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Item";
    }
    name: string | null = null;
    consumable: bool = false;
    count: i32 = 0;
    equipped: bool = false;

    jfields_Item(): void {
        
        
        this.count = 0;
        this.equipped = false;
    }
        

        jinit_Item_2(name: string | null, consumable: bool): Item {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Item();
            this.name = name;
            this.consumable = consumable;
            return this;
        }
}

@global export class Panel extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Panel";
    }

    @lazy static jclinitDone: bool = false;

        static jclinit(): void {
            if (Panel.jclinitDone) return;
            const jsaved = JThrowable.take(); Panel.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
        }
        static jclinitRun(): void {
            Panel.jclinitDone = true;
            Panel.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
        }
        @lazy static jv_EMPTY: Panel | null = null;
        static get EMPTY(): Panel | null {
            Panel.jclinit();
            return Panel.jv_EMPTY;
        }
        static set EMPTY(value: Panel | null) {
            Panel.jclinit();
            Panel.jv_EMPTY = value;
        }
        static jclinit_EMPTY(): void {
            Panel.jv_EMPTY = new Panel().jinit_Panel_6(new GDQuestUI().jinit_GDQuestUI_0(), "", "", "", 0, 0);
        }
    ui: GDQuestUI | null = null;
    type: string | null = null;
    title: string | null = null;
    inventory: string | null = null;
    width: i32 = 0;
    height: i32 = 0;
    tasks: LinkedHashMap | null = null;
    opened: bool = false;
    interactive: bool = false;
    closed: i64 = 0;
    used: i64 = 0;
    claimed: i64 = 0;
    sampled: i64 = 0;
    banner: string | null = null;
    until: i64 = 0;
    previousScale: f64 = 0.0;
    markerX: i32 = 0;
    markerY: i32 = 0;
    pointing: bool = false;

    jfields_Panel(): void {
        
        
        
        
        
        
        this.tasks = new LinkedHashMap().jinit_LinkedHashMap_0();
        this.opened = false;
        this.interactive = true;
        this.closed = (<i64>(-1));
        this.used = (<i64>(-1));
        this.claimed = (<i64>(-1));
        this.sampled = (<i64>(-1));
        this.banner = "";
        this.until = 0;
        this.previousScale = 1.0;
        this.markerX = 0;
        this.markerY = 0;
        this.pointing = false;
    }
        

        jinit_Panel_6(ui: GDQuestUI | null, type: string | null, title: string | null, inventory: string | null, width: i32, height: i32): Panel {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Panel();
            this.ui = ui;
            this.type = type;
            this.title = title;
            this.inventory = inventory;
            this.width = width;
            this.height = height;
            return this;
        }
        

        show(state: GDInstructionState | null, open: bool): void {
            if (JThrowable.pending !== null) return;
            if (this.opened == open) {
                return;
            }
            if (JString.equals1("PauseDialog", this.type)) { if (JThrowable.pending !== null) return;
                if (open) {
                    this.previousScale = state!.timeScale;
                }
                state!.timeScale = (open ? 0 : this.previousScale);
            } if (JThrowable.pending !== null) return;
            this.opened = open;
            if (!open) {
                { const jt = state!.frameIndex(); if (JThrowable.pending !== null) return; this.closed = jt; }; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
        

        input(data: GDInstruction | null, layer: GDGameLayer | null): void {
            if (JThrowable.pending !== null) return;
            let state: GDInstructionState | null = data!.state;
            let frame: i64 = state!.frameIndex(); if (JThrowable.pending !== null) return;
            if (frame == this.sampled) {
                return;
            }
            this.sampled = frame;
            if (this.opened && state!.justPressed("Escape") && !JString.equals1("PauseDialog", this.type)) { if (JThrowable.pending !== null) return;
                this.show(state, false); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (!this.opened && !JString.equals1("InventoryBar", this.type)) { if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            if (JString.equals1("MissionsDialog", this.type)) { if (JThrowable.pending !== null) return;
                let row: i32 = 0;
                const jiterable_2 = this.tasks!.values(); if (JThrowable.pending !== null) return;
                const jiterator_2 = jiterable_2!.iterator()!;
                while (jiterator_2.hasNext()) {
                    let task: Task | null = changetype<Task | null>(jiterator_2.next());
                    if (!task!.claimed && task!.progress >= task!.target && state!.titleHit(layer, StaticArray.fromArray<i32>([this.width, this.height, 12, 54 + row * 44, this.width - 24, 40])) == 0) { if (JThrowable.pending !== null) return;
                        this.claimed = frame;
                        task!.claimed = true;
                        data!.variables!.set(layer!.gdObject, "ClaimedAmount", task!.reward); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    row++;
                } if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (JString.equals1("PauseDialog", this.type)) { if (JThrowable.pending !== null) return;
                if (state!.titleHit(layer, StaticArray.fromArray<i32>([this.width, this.height, 0, 50, this.width, this.height - 50])) == 0) { if (JThrowable.pending !== null) return;
                    this.show(state, false); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (this.interactive) {
                let slot: i32 = 0;
                const jiterable_1 = this.ui!.items!.keySet(); if (JThrowable.pending !== null) return;
                const jiterator_1 = jiterable_1!.iterator()!;
                while (jiterator_1.hasNext()) {
                    let key: string | null = changetype<string | null>(jiterator_1.next());
                    let item: Item | null = this.ui!.items!.get(key); if (JThrowable.pending !== null) return;
                    if (item!.count < 1) {
                        continue;
                    }
                    let bar: bool = JString.equals1("InventoryBar", this.type); if (JThrowable.pending !== null) return;
                    let x: i32 = (bar ? slot * 84 : 12);
                    let y: i32 = (bar ? 8 : 54 + slot * 44);
                    let w: i32 = (bar ? 80 : this.width - 24);
                    if (item!.consumable && (state!.justPressed(jstr("Num") + jstr((slot + 1))) || state!.titleHit(layer, StaticArray.fromArray<i32>([this.width, this.height, x, y, w, (bar ? 88 : 40)])) == 0)) { if (JThrowable.pending !== null) return;
                        this.ui!.quantity(data, this.inventory, key, item!.count - 1); if (JThrowable.pending !== null) return;
                        this.used = frame;
                        break;
                    } if (JThrowable.pending !== null) return;
                    slot++;
                } if (JThrowable.pending !== null) return;
            } } } if (JThrowable.pending !== null) return;
        }
        

        process(data: GDInstruction | null, layer: GDGameLayer | null, op: string | null): bool {
            if (JThrowable.pending !== null) return false;
            let state: GDInstructionState | null = data!.state;
            this.input(data, layer); if (JThrowable.pending !== null) return false;
            switch (op) {
                case "IsOpen":
                    return this.opened;
                case "WasClosed":
                    return this.closed == state!.frameIndex();
                case "WasItemUsed":
                    return this.used == state!.frameIndex();
                case "WasRewardClaimed":
                    return this.claimed == state!.frameIndex();
                case "Toggle":
                    this.show(state, !this.opened); if (JThrowable.pending !== null) return false;
                    break;
                case "Open":
                    this.show(state, true); if (JThrowable.pending !== null) return false;
                    break;
                case "Close":
                    this.show(state, false); if (JThrowable.pending !== null) return false;
                    break;
                case "SetInteractive":
                    { const jt = JString.equalsIgnoreCase1("yes", data!.p(1)); if (JThrowable.pending !== null) return false; this.interactive = jt; }; if (JThrowable.pending !== null) return false;
                    break;
                case "StartMission":
                    { const jt = jstr(jstr(data!.text(data!.p(1))) + jstr("  -  ")) + jstr(data!.text(data!.p(2))); if (JThrowable.pending !== null) return false; this.banner = jt; }; if (JThrowable.pending !== null) return false;
                    { const jt = JSystem.currentTimeMillis() + (<i64>4000); if (JThrowable.pending !== null) return false; this.until = jt; }; if (JThrowable.pending !== null) return false;
                    break;
                case "CompleteMission":
                    this.banner = "Mission complete!";
                    { const jt = JSystem.currentTimeMillis() + (<i64>4000); if (JThrowable.pending !== null) return false; this.until = jt; }; if (JThrowable.pending !== null) return false;
                    break;
                case "AddMission":
                case "AddObjective":
                    let mission: bool = JString.equals1(op, "AddMission"); if (JThrowable.pending !== null) return false;
                    this.tasks!.put(data!.text(data!.p(1)), new Task().jinit_Task_3(data!.text(data!.p(2)), JMath.toInt(data!.n((mission ? 4 : 3))), (mission ? JMath.toInt(data!.n(5)) : 0))); if (JThrowable.pending !== null) return false;
                    break;
                case "AddObjectiveProgress":
                case "CompleteObjective":
                case "SetMissionProgress":
                case "AddMissionProgress":
                    let task: Task | null = changetype<Task | null>(this.tasks!.get(data!.text(data!.p(1)))); if (JThrowable.pending !== null) return false;
                    if (task == null) {
                        return false;
                    }
                    if (JString.equals1(op, "CompleteObjective")) { if (JThrowable.pending !== null) return false;
                        task!.progress = task!.target;
                    } else { if (JThrowable.pending !== null) return false; if (JString.equals1(op, "SetMissionProgress")) { if (JThrowable.pending !== null) return false;
                        { const jo = task; const jt = JMath.toInt(data!.n(2)); if (JThrowable.pending !== null) return false; jo!.progress = jt; }; if (JThrowable.pending !== null) return false;
                    } else { if (JThrowable.pending !== null) return false;
                        { const jo = task; const jl = jo!.progress; const jt = JMath.toInt(data!.n(2)); if (JThrowable.pending !== null) return false; jo!.progress = jl + jt; }; if (JThrowable.pending !== null) return false;
                    } } if (JThrowable.pending !== null) return false;
                    break;
                case "PointToObject":
                    let targets: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
                    data!.collect(data!.p(2), targets); if (JThrowable.pending !== null) return false;
                    { const jt = !targets!.isEmpty(); if (JThrowable.pending !== null) return false; this.pointing = jt; }; if (JThrowable.pending !== null) return false;
                    if (this.pointing) {
                        { const jt = jnp(targets!.get(0)).gdObject!.CenterX(); if (JThrowable.pending !== null) return false; this.markerX = jt; }; if (JThrowable.pending !== null) return false;
                        { const jt = jnp(targets!.get(0)).gdObject!.Y() - 16; if (JThrowable.pending !== null) return false; this.markerY = jt; }; if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                    break;
                case "ClearTarget":
                    this.pointing = false;
                    break;
                default:
                    return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        paint(graphics: Graphics | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            if (JString.endsWith1(this.type, "Dialog") && !this.opened) { if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            let oldFont: Font | null = graphics!.getFont(); if (JThrowable.pending !== null) return;
            let oldColor: i32 = graphics!.getColor(); if (JThrowable.pending !== null) return;
            { do {
                graphics!.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 16)); if (JThrowable.pending !== null) break;
                if (JString.equals1(this.type, "ObjectiveMarker")) { if (JThrowable.pending !== null) break;
                    if (this.pointing) {
                        GDSettingsDialog.center(graphics, "V", this.markerX, this.markerY); if (JThrowable.pending !== null) break;
                    } if (JThrowable.pending !== null) break;
                    { if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; }
                } if (JThrowable.pending !== null) break;
                if (JString.equals1(this.type, "MissionBanner")) { if (JThrowable.pending !== null) break;
                    if (JSystem.currentTimeMillis() < this.until) { if (JThrowable.pending !== null) break;
                        GDSettingsDialog.box(graphics, x, y, this.width, 46, 0x263e5b); if (JThrowable.pending !== null) break;
                        GDSettingsDialog.center(graphics, this.banner, x + this.width / 2, y + 23); if (JThrowable.pending !== null) break;
                    } if (JThrowable.pending !== null) break;
                    { if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; }
                } if (JThrowable.pending !== null) break;
                GDSettingsDialog.box(graphics, x, y, this.width, this.height, 0x162840); if (JThrowable.pending !== null) break;
                GDSettingsDialog.center(graphics, this.title, x + this.width / 2, y + 18); if (JThrowable.pending !== null) break;
                if (JString.equals1(this.type, "PauseDialog")) { if (JThrowable.pending !== null) break;
                    GDSettingsDialog.center(graphics, "Resume", x + this.width / 2, y + this.height / 2); if (JThrowable.pending !== null) break;
                } else { if (JThrowable.pending !== null) break; if (JString.startsWith1(this.type, "Inventory")) { if (JThrowable.pending !== null) break;
                    let slot: i32 = 0;
                    const jiterable_4 = this.ui!.items!.values(); if (JThrowable.pending !== null) break;
                    const jiterator_4 = jiterable_4!.iterator()!;
                    while (jiterator_4.hasNext()) {
                        let item: Item | null = changetype<Item | null>(jiterator_4.next());
                        if (item!.count < 1) {
                            continue;
                        }
                        let bar: bool = JString.equals1(this.type, "InventoryBar"); if (JThrowable.pending !== null) break;
                        let left: i32 = (bar ? x + slot * 84 + 2 : x + 12);
                        let top: i32 = (bar ? y + 10 : y + 54 + slot * 44);
                        let w: i32 = (bar ? 80 : this.width - 24);
                        GDSettingsDialog.box(graphics, left, top, w, (bar ? 86 : 40), (item!.equipped ? 0x236e72 : 0x34516c)); if (JThrowable.pending !== null) break;
                        GDSettingsDialog.center(graphics, item!.name, left + w / 2, top + ((bar ? 26 : 20))); if (JThrowable.pending !== null) break;
                        if (bar) {
                            GDSettingsDialog.center(graphics, jstr("x") + jstr(item!.count), left + w / 2, top + 60); if (JThrowable.pending !== null) break;
                        } if (JThrowable.pending !== null) break;
                        slot++;
                    } if (JThrowable.pending !== null) break;
                } else { if (JThrowable.pending !== null) break;
                    let row: i32 = 0;
                    const jiterable_3 = this.tasks!.values(); if (JThrowable.pending !== null) break;
                    const jiterator_3 = jiterable_3!.iterator()!;
                    while (jiterator_3.hasNext()) {
                        let task: Task | null = changetype<Task | null>(jiterator_3.next());
                        let progress: string | null = jstr(jstr(JMath.min(task!.progress, task!.target)) + jstr(" / ")) + jstr(task!.target); if (JThrowable.pending !== null) break;
                        let done: bool = task!.progress >= task!.target;
                        let claim: bool = !task!.claimed && done && task!.reward > 0;
                        GDSettingsDialog.text(graphics, jstr(jstr(task!.title) + jstr("   ")) + jstr(((claim ? jstr("Claim ") + jstr(task!.reward) : progress))), x + 15, y + ((this.opened ? 74 + 44 * row : 45 + 25 * row)), (done ? 0x8ce6aa : 0xe4edf4)); if (JThrowable.pending !== null) break;
                        row++;
                    } if (JThrowable.pending !== null) break;
                } } if (JThrowable.pending !== null) break;
            } while (false);
            { const jfin_N90898 = JThrowable.take();
                graphics!.setFont(oldFont); if (JThrowable.pending !== null) return;
                graphics!.setColor(oldColor); if (JThrowable.pending !== null) return; if (JThrowable.pending === null) JThrowable.pending = jfin_N90898;
            } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return; } if (JThrowable.pending !== null) return; }
        }
}

