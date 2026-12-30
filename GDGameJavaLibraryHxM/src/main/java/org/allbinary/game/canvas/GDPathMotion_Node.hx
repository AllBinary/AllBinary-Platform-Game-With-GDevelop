// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import jre.util.ArrayList;
import jre.util.Collections;
import jre.util.PriorityQueue;
import jre.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.util.BasicArrayList;

@:allow(org.allbinary.game.canvas) class GDPathMotion_Node implements Comparable<GDPathMotion_Node> {
    public final id : Int;
    public final score : Float;
    public function new(id : Int, score : Float) {
        this.id = id;
        this.score = score;
    }

    public function compareTo(other : GDPathMotion_Node) : Int {
        return Double.compare(this.score, other.score);
    }

}

