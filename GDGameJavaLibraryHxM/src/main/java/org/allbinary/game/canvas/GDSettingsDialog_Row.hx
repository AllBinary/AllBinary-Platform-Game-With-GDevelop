// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.HashMap;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.json.me.JSONObject;

@:allow(org.allbinary.game.canvas) class GDSettingsDialog_Row {
    public final item : GDSettingsDialog_Item;
    public final caption : String;
    public final category : String;
    public var description : String = "";
    public function new(item : GDSettingsDialog_Item, caption : String, category : String) {
        this.item = item;
        this.caption = caption;
        this.category = category;
    }

}

