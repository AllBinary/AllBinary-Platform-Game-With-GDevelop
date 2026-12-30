// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.IdentityHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.util.BasicArrayList;

@:allow(org.allbinary.game.canvas) class GDLinkedGrid_Node {
    public final layer : GDGameLayer;
    public final cost : Float;
    public final depth : Int;
    public function new(layer : GDGameLayer, cost : Float, depth : Int) {
        this.layer = layer;
        this.cost = cost;
        this.depth = depth;
    }

}

