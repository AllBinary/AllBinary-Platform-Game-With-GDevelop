// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;

@:allow(org.allbinary.game.canvas) class GDUpgradePicker_Card {
    public final id : String;
    public final title : String;
    public final description : String;
    public final icon : String;
    public final rarity : String;
    public final badge : String;
    public final stat : String;
    public function new(id : String, title : String, description : String, icon : String, rarity : String, badge : String, stat : String) {
        this.id = id;
        this.title = title;
        this.description = description;
        this.icon = icon;
        this.rarity = rarity;
        this.badge = badge;
        this.stat = stat;
    }

    public function color() : Int {
        if (("Legendary".toLowerCase() == this.rarity.toLowerCase())) {
            return 0xffbd42;
        }
        if (("Epic".toLowerCase() == this.rarity.toLowerCase())) {
            return 0xc48aff;
        }
        if (("Rare".toLowerCase() == this.rarity.toLowerCase())) {
            return 0x61c9ff;
        }
        return 0x7be3b2;
    }

}

