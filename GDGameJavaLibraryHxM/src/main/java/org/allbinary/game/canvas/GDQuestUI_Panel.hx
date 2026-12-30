// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.LinkedHashMap;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
using StringTools;
using jre.lang.JavaStringMethods;

#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.game.canvas) class GDQuestUI_Panel {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_EMPTY = new GDQuestUI_Panel(new GDQuestUI(), "", "", "", 0, 0);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_EMPTY : GDQuestUI_Panel;
    private static function get_EMPTY() : GDQuestUI_Panel { ensureJavaStaticFields(); return jvalue_EMPTY; }
    public static var EMPTY(get, never) : GDQuestUI_Panel
    #else
    public static final EMPTY : GDQuestUI_Panel = new GDQuestUI_Panel(new GDQuestUI(), "", "", "", 0, 0)
    #end
    ;
    private final ui : GDQuestUI;
    private final type : String;
    private final title : String;
    private final inventory : String;
    private final width : Int;
    private final height : Int;
    private final tasks : LinkedHashMap<String, GDQuestUI_Task> = new LinkedHashMap();
    private var opened : Bool = false;
    private var interactive : Bool = true;
    private var closed : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var used : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var claimed : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var sampled : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var banner : String = "";
    private var until : haxe.Int64 = haxe.Int64.ofInt(0);
    private var previousScale : Float = 1.0;
    private var markerX : Int = 0;
    private var markerY : Int = 0;
    private var pointing : Bool = false;
    public function new(ui : GDQuestUI, type : String, title : String, inventory : String, width : Int, height : Int) {
        this.ui = ui;
        this.type = type;
        this.title = title;
        this.inventory = inventory;
        this.width = width;
        this.height = height;
    }

    private function show(state : GDInstructionState, open : Bool) : Void {
        if (this.opened == open) {
            return;
        }
        if (("PauseDialog" == this.type)) {
            if (open) {
                this.previousScale = jre.lang.JavaNumber.toFloat(state.timeScale);
            }
            state.timeScale = (open ? 0 : this.previousScale);
        }
        this.opened = open;
        if (!open) {
            this.closed = state.frameIndex();
        }
    }

    // throws Exception
    private function input(data : GDInstruction, layer : GDGameLayer) : Void {
        final state : GDInstructionState = data.state;
        final frame : haxe.Int64 = state.frameIndex();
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
            var row : Int = 0;
            for (jforeachN68508 in jre.lang.JavaIterable.of(this.tasks.values())) {
                var task : GDQuestUI_Task = jforeachN68508;
                if (!task.claimed && task.progress >= task.target && state.titleHit(layer, haxe.ds.Vector.fromArrayCopy(([this.width, this.height, 12, 54 + row * 44, this.width - 24, 40] : Array<Int>))) == 0) {
                    this.claimed = frame;
                    task.claimed = true;
                    data.variables.set(layer.gdObject, "ClaimedAmount", task.reward);
                }
                row++;
            }
        } else if (("PauseDialog" == this.type)) {
            if (state.titleHit(layer, haxe.ds.Vector.fromArrayCopy(([this.width, this.height, 0, 50, this.width, this.height - 50] : Array<Int>))) == 0) {
                this.show(state, false);
            }
        } else if (this.interactive) {
            var slot : Int = 0;
            for (jforeachN67531 in jre.lang.JavaIterable.of(this.ui.items.keySet())) {
                var key : String = jforeachN67531;
                final item : GDQuestUI_Item = this.ui.items.get(key);
                if (item.count < 1) {
                    continue;
                }
                final bar : Bool = ("InventoryBar" == this.type);
                final x : Int = (bar ? slot * 84 : 12);
                final y : Int = (bar ? 8 : 54 + slot * 44);
                final w : Int = (bar ? 80 : this.width - 24);
                if (item.consumable && (state.justPressed("Num" + (slot + 1)) || state.titleHit(layer, haxe.ds.Vector.fromArrayCopy(([this.width, this.height, x, y, w, (bar ? 88 : 40)] : Array<Int>))) == 0)) {
                    this.ui.quantity(data, this.inventory, key, item.count - 1);
                    this.used = frame;
                    break;
                }
                slot++;
            }
        }
    }

    // throws Exception
    private function process(data : GDInstruction, layer : GDGameLayer, op : String) : Bool {
        final state : GDInstructionState = data.state;
        this.input(data, layer);
        switch (op) {
            case switchValue if (switchValue == "IsOpen"):
                return this.opened;
            case switchValue if (switchValue == "WasClosed"):
                return this.closed == state.frameIndex();
            case switchValue if (switchValue == "WasItemUsed"):
                return this.used == state.frameIndex();
            case switchValue if (switchValue == "WasRewardClaimed"):
                return this.claimed == state.frameIndex();
            case switchValue if (switchValue == "Toggle"):
                this.show(state, !this.opened);
                
            case switchValue if (switchValue == "Open"):
                this.show(state, true);
                
            case switchValue if (switchValue == "Close"):
                this.show(state, false);
                
            case switchValue if (switchValue == "SetInteractive"):
                this.interactive = ("yes".toLowerCase() == data.p(1).toLowerCase());
                
            case switchValue if (switchValue == "StartMission"):
                this.banner = data.text(data.p(1)) + "  -  " + data.text(data.p(2));
                this.until = haxe.Int64.fromFloat(Date.now().getTime()) + 4000;
                
            case switchValue if (switchValue == "CompleteMission"):
                this.banner = "Mission complete!";
                this.until = haxe.Int64.fromFloat(Date.now().getTime()) + 4000;
                
            case switchValue if (switchValue == "AddMission" || switchValue == "AddObjective"):
                final mission : Bool = (op == "AddMission");
                this.tasks.put(data.text(data.p(1)), new GDQuestUI_Task(data.text(data.p(2)), jre.lang.JavaNumber.toInt(data.n((mission ? 4 : 3))), (mission ? jre.lang.JavaNumber.toInt(data.n(5)) : 0)));
                
            case switchValue if (switchValue == "AddObjectiveProgress" || switchValue == "CompleteObjective" || switchValue == "SetMissionProgress" || switchValue == "AddMissionProgress"):
                final task : GDQuestUI_Task = this.tasks.get(data.text(data.p(1)));
                if (task == null) {
                    return false;
                }
                if ((op == "CompleteObjective")) {
                    task.progress = task.target;
                } else if ((op == "SetMissionProgress")) {
                    task.progress = jre.lang.JavaNumber.toInt(data.n(2));
                } else {
                    jre.lang.JavaField.op(task.progress += jre.lang.JavaNumber.toInt(data.n(2)));
                }
                
            case switchValue if (switchValue == "PointToObject"):
                final targets : ArrayList<GDGameLayer> = new ArrayList();
                data.collect(data.p(2), targets);
                this.pointing = !targets.isEmpty();
                if (this.pointing) {
                    this.markerX = targets.get(0).gdObject.CenterX();
                    this.markerY = jre.lang.JavaNumber.toInt(targets.get(0).gdObject.Y() - 16);
                }
                
            case switchValue if (switchValue == "ClearTarget"):
                this.pointing = false;
                
            default:
                return false;
        }
        return true;
    }

    public function paint(graphics : Graphics, x : Int, y : Int) : Void {
        if (StringTools.endsWith(this.type, "Dialog") && !this.opened) {
            return;
        }
        final oldFont : Font = graphics.getFont();
        final oldColor : Int = graphics.getColor();
        var jfin_N71185 : Int = 0; var jfinExc_N71185 : Dynamic = null;
        do {
            try {
            {
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 16));
            if ((this.type == "ObjectiveMarker")) {
                if (this.pointing) {
                    GDSettingsDialog.center(graphics, "V", this.markerX, this.markerY);
                }
                { jfin_N71185 = 2; break; }
            }
            if ((this.type == "MissionBanner")) {
                if (haxe.Int64.fromFloat(Date.now().getTime()) < this.until) {
                    GDSettingsDialog.box(graphics, x, y, this.width, 46, 0x263e5b);
                    GDSettingsDialog.center(graphics, this.banner, x + Std.int(this.width / 2), y + 23);
                }
                { jfin_N71185 = 2; break; }
            }
            GDSettingsDialog.box(graphics, x, y, this.width, this.height, 0x162840);
            GDSettingsDialog.center(graphics, this.title, x + Std.int(this.width / 2), y + 18);
            if ((this.type == "PauseDialog")) {
                GDSettingsDialog.center(graphics, "Resume", x + Std.int(this.width / 2), y + Std.int(this.height / 2));
            } else if (StringTools.startsWith(this.type, "Inventory")) {
                var slot : Int = 0;
                for (jforeachN72573 in jre.lang.JavaIterable.of(this.ui.items.values())) {
                    var item : GDQuestUI_Item = jforeachN72573;
                    if (item.count < 1) {
                        continue;
                    }
                    final bar : Bool = (this.type == "InventoryBar");
                    final left : Int = (bar ? x + slot * 84 + 2 : x + 12);
                    final top : Int = (bar ? y + 10 : y + 54 + slot * 44);
                    final w : Int = (bar ? 80 : this.width - 24);
                    GDSettingsDialog.box(graphics, left, top, w, (bar ? 86 : 40), (item.equipped ? 0x236e72 : 0x34516c));
                    GDSettingsDialog.center(graphics, item.name, left + Std.int(w / 2), top + ((bar ? 26 : 20)));
                    if (bar) {
                        GDSettingsDialog.center(graphics, "x" + jre.lang.JavaField.text(item.count), left + Std.int(w / 2), top + 60);
                    }
                    slot++;
                }
            } else {
                var row : Int = 0;
                for (jforeachN71955 in jre.lang.JavaIterable.of(this.tasks.values())) {
                    var task : GDQuestUI_Task = jforeachN71955;
                    final progress : String = jre.lang.JavaMath.min(task.progress, task.target) + " / " + jre.lang.JavaField.text(task.target);
                    final done : Bool = task.progress >= task.target;
                    final claim : Bool = !task.claimed && done && task.reward > 0;
                    GDSettingsDialog.text(graphics, jre.lang.JavaField.text(task.title) + "   " + ((claim ? "Claim " + jre.lang.JavaField.text(task.reward) : progress)), x + 15, y + ((this.opened ? 74 + 44 * row : 45 + 25 * row)), (done ? 0x8ce6aa : 0xe4edf4));
                    row++;
                }
            }
        }
            } catch (jfinx_N71185 : Dynamic) { jfin_N71185 = 1; jfinExc_N71185 = jfinx_N71185; }
        } while (false);
        {
            graphics.setFont(oldFont);
            graphics.setColor(oldColor);
        }
        if (jfin_N71185 == 1) throw jfinExc_N71185;
        if (jfin_N71185 == 2) return;
    }

}

