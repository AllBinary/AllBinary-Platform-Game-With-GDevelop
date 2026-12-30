// Generated Code Do Not Modify
package org.allbinary.game.layer;

import jre.util.HashMap;
import jre.util.Arrays;
import javax.microedition.lcdui.Image;

@:allow(org.allbinary.game.layer) class GDTiledScene_MapData {
    public final layers : haxe.ds.Vector<haxe.ds.Vector<Int>>;
    public final animated : Bool;
    public final tileSize : Int;
    public function new(tileSize : Int, animated : Bool, layers : haxe.ds.Vector<String>) {
        this.tileSize = tileSize;
        this.animated = animated;
        this.layers = new haxe.ds.Vector<haxe.ds.Vector<Int>>(layers.length);
        for (i in 0...layers.length) {
            final tokens : haxe.ds.Vector<String> = jre.lang.JavaString.split(layers[i], ",");
            this.layers[i] = haxe.ds.Vector.fromArrayCopy([for (index in 0...tokens.length) 0]);
            for (k in 0...tokens.length) {
                this.layers[i][k] = jre.lang.Integer.parseInt(tokens[k]);
            }
        }
    }

}

