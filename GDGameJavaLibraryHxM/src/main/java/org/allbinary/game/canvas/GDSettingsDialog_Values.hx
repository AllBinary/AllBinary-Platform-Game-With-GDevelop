// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.HashMap;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.json.me.JSONObject;
using StringTools;
using jre.lang.JavaStringMethods;

@:allow(org.allbinary.game.canvas) class GDSettingsDialog_Values {
    private final settings : HashMap<String, GDSettingsDialog_Item> = new HashMap();
    private var active : String = "";
    private var client : AbeClientInformationInterface = null;
    public function bind(client : AbeClientInformationInterface) : Void {
        this.client = client;
    }

    public function clear() : Void {
        this.settings.clear();
        this.active = "";
    }

    // throws Exception
    private function register(state : GDInstructionState, dialog : GDSettingsDialog, item : GDSettingsDialog_Item) : GDSettingsDialog_Item {
        this.active = dialog.storage;
        final key : String = this.active + "/" + jre.lang.JavaField.text(item.id);
        if (this.settings.containsKey(key)) {
            return this.settings.get(key);
        }
        if (dialog.save && !(this.active.length == 0)) {
            final record : JSONObject = state.load(this.active, this.client, true);
            if (record.has(item.id)) {
                final entry : Any = record.get(item.id);
                final number : Any = (Std.isOfType(entry, JSONObject) ? ((cast entry : JSONObject)).get("value") : entry);
                item.assign(Std.parseFloat(Std.string(number)));
            }
        }
        this.settings.put(key, item);
        return item;
    }

    // throws Exception
    private function write(state : GDInstructionState, dialog : GDSettingsDialog, item : GDSettingsDialog_Item) : Void {
        this.active = dialog.storage;
        if (dialog.save && !(this.active.length == 0)) {
            state.storeValue(this.active, state.load(this.active, this.client, false), item.id, item.value, this.client);
        }
    }

    public function number(id : String) : Float {
        final key : String = this.active + "/" + id;
        return (this.settings.containsKey(key) ? this.settings.get(key).value : 0);
    }

    public function label(id : String) : String {
        final key : String = this.active + "/" + id;
        return (this.settings.containsKey(key) ? this.settings.get(key).label() : "");
    }

    public function new() {
    }
}

