// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.IdentityHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;

@:allow(org.allbinary.game.canvas) class GDHedgehogMotion_Profile {
    private final edges : ArrayList<haxe.ds.Vector<Int>> = new ArrayList();
    public function new(encoded : String) {
        var index : Int = 0;
        while (index < encoded.length) {
            final edge : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...4) 0]);
            for (i in 0...edge.length) {
                final end : Int = encoded.indexOf(String.fromCharCode(",".code), index);
                edge[i] = jre.lang.Integer.parseInt(encoded.substring(index, end));
                index = end + 1;
            }
            this.edges.add(edge);
        }
    }

    private function support(x : Float, bottom : Float, above : Float, below : Float) : Float {
        var nearest : Float = jre.lang.JavaNumber.toFloat(Math.POSITIVE_INFINITY);
        for (i in 0...this.edges.size()) {
            final edge : haxe.ds.Vector<Int> = this.edges.get(i);
            if (x < edge[0] || x >= edge[2]) {
                continue;
            }
            final y : Float = edge[1] + (x - edge[0]) * (edge[3] - edge[1]) / (edge[2] - edge[0]);
            if (bottom - above <= y && y <= bottom + below) {
                nearest = jre.lang.JavaMath.dmin(nearest, y);
            }
        }
        return nearest;
    }

}

