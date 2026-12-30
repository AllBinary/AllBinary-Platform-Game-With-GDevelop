// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.LinkedHashMap;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;

@:allow(org.allbinary.game.canvas) class GDQuestUI_Item {
    public final name : String;
    public final consumable : Bool;
    public var count : Int = 0;
    public var equipped : Bool = false;
    public function new(name : String, consumable : Bool) {
        this.name = name;
        this.consumable = consumable;
    }

}

