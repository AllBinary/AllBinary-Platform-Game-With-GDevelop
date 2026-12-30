// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.HashMap;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDWorldImage;
import org.json.me.JSONObject;

@:allow(org.allbinary.game.canvas) class GDShopDialog_Item {
    public final id : String;
    public final title : String;
    public final description : String;
    public final icon : String;
    public final category : String;
    public final base : Int;
    public var currency : String = "Coins";
    public var lockReason : String = "";
    public var multiplier : Float = 1.0;
    public var level : Int = 0;
    public var max : Int = 1;
    public var equip : Bool = false;
    public var locked : Bool = false;
    public function new(id : String, title : String, description : String, price : Int, icon : String, category : String) {
        this.id = id;
        this.title = title;
        this.description = description;
        this.base = jre.lang.JavaMath.imax(0, price);
        this.icon = icon;
        this.category = category;
    }

    public function price() : Int {
        return jre.lang.JavaNumber.toInt(jre.lang.JavaMath.min(Integer.MAX_VALUE, jre.lang.JavaMath.roundD(this.base * Math.pow(this.multiplier, this.level))));
    }

    public function maxed() : Bool {
        return this.max > 0 && this.level >= this.max;
    }

}

