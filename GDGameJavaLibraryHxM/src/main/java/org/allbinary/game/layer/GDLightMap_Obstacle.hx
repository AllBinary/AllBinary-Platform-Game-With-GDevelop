// Generated Code Do Not Modify
package org.allbinary.game.layer;

import jre.util.ArrayList;
import jre.util.Arrays;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.allbinary.util.BasicArrayList;

@:allow(org.allbinary.game.layer) class GDLightMap_Obstacle {
    public final layer : GDGameLayer;
    public final vertices : haxe.ds.Vector<Float>;
    public final world : haxe.ds.Vector<Float>;
    public final width : Float;
    public final height : Float;
    public function new(layer : GDGameLayer, width : Float, height : Float, vertices : haxe.ds.Vector<Float>) {
        this.layer = layer;
        this.width = width;
        this.height = height;
        this.vertices = vertices;
        this.world = haxe.ds.Vector.fromArrayCopy([for (index in 0...vertices.length) 0.0]);
    }

    public function update() : Void {
        final angle : Float = ((this.layer.gdObject.Angle()) * Math.PI / 180);
        final cos : Float = Math.cos(angle);
        final sin : Float = Math.sin(angle);
        final w : Int = this.layer.gdObject.width;
        final h : Int = this.layer.gdObject.height;
        {
            var i : Int = 0;
            while (i < this.vertices.length) {
            final x : Float = (this.vertices[i] / this.width - 0.5) * w;
            final y : Float = (this.vertices[i + 1] / this.height - 0.5) * h;
            this.world[i] = jre.lang.JavaNumber.toFloat(this.layer.getXP() + w * 0.5 + cos * x) -sin * y;
            this.world[i + 1] = this.layer.getYP() + h * 0.5 + sin * x + cos * y;
                i += 2;
            }
        }
    }

}

