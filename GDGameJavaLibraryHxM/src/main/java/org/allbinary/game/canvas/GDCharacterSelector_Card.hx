// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDWorldImage;

@:allow(org.allbinary.game.canvas) class GDCharacterSelector_Card {
    public final id : String;
    public final name : String;
    public final description : String;
    public final animation : String;
    public final stats : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...3) 0]);
    public var images : haxe.ds.Vector<GDWorldImage> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    public var locked : Bool = false;
    public var price : Int = 0;
    public function new(id : String, name : String, description : String, animation : String) {
        this.id = id;
        this.name = name;
        this.description = description;
        this.animation = animation;
    }

}

