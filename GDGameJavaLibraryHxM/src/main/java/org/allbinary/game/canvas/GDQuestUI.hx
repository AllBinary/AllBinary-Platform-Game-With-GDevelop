// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.LinkedHashMap;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
using StringTools;
using jre.lang.JavaStringMethods;

// Shared state of the objective, inventory and pause panels in a scene. 
@:allow(org.allbinary.game.canvas) class GDQuestUI {
    private final items : LinkedHashMap<String, GDQuestUI_Item> = new LinkedHashMap();
    public var enabled : Bool = false;
    public function panel(type : String, title : String, inventory : String, w : Int, h : Int) : GDQuestUI_Panel {
        this.enabled = true;
        return new GDQuestUI_Panel(this, type, title, inventory, w, h);
    }

    public function reset() : Void {
        this.items.clear();
        this.enabled = false;
    }

    // throws Exception
    private function quantity(data : GDInstruction, inventory : String, id : String, count : Int) : Void {
        if (!this.items.containsKey(id)) {
            this.items.put(id, new GDQuestUI_Item(id, false));
        }
        final total : Int = jre.lang.JavaMath.imax(0, count);
        this.items.get(id).count = total;
        data.variables.set(data.scene, "Inventories." + inventory + "." + id + ".Count", total);
    }

    // throws Exception
    public function process(data : GDInstruction, instruction : String) : Bool {
        if (("InventoryUI::DefineItem" == instruction)) {
            this.items.put(data.text(data.p(1)), new GDQuestUI_Item(data.text(data.p(2)), ("Consumable" == data.text(data.p(5)))));
            return true;
        }
        if (("Inventories::SetItemCount" == instruction)) {
            this.quantity(data, data.text(data.p(3)), data.text(data.p(4)), jre.lang.JavaNumber.toInt(data.n(2)));
            return true;
        }
        if (("InventoryUI::AddItems" == instruction) || ("Inventories::RemoveItem" == instruction)) {
            final id : String = data.text(data.p(2));
            final current : Int = (this.items.containsKey(id) ? this.items.get(id).count : 0);
            this.quantity(data, data.text(data.p(1)), id, current + ((StringTools.endsWith(instruction, "RemoveItem") ? -1 : jre.lang.JavaNumber.toInt(data.n(3)))));
            return true;
        }
        if (("Inventories::SetIsItemEquipped" == instruction)) {
            final item : GDQuestUI_Item = this.items.get(data.text(data.p(2)));
            if (item == null) {
                return false;
            }
            item.equipped = ("yes".toLowerCase() == data.p(3).toLowerCase());
            return true;
        }
        data.collect(data.p(0), data.selection);
        var accepted : Bool = false;
        final operation : String = instruction.substring(instruction.lastIndexOf("::") + 2);
        for (jforeachN76237 in jre.lang.JavaIterable.of(data.selection)) {
            var layer : GDGameLayer = jforeachN76237;
            if (layer.questPanel != GDQuestUI_Panel.EMPTY) {
                accepted = (layer.questPanel.process(data, layer, operation)) || accepted;
            }
        }
        return accepted;
    }

    public function new() {
    }
}

