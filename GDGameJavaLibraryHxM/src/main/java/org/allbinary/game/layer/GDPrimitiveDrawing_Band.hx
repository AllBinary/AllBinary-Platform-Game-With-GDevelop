/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
package org.allbinary.game.layer;

import jre.util.ArrayList;
import jre.util.Arrays;
import javax.microedition.lcdui.Graphics;
import org.allbinary.animation.Animation;
import org.allbinary.animation.vector.ARectangleFilledAnimation;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.util.CircularIndexUtil;

// A filled strip between two sampled curves sharing ascending horizontal coordinates. 
@:allow(org.allbinary.game.layer) class GDPrimitiveDrawing_Band extends Animation {
    private final x : haxe.ds.Vector<Int>;
    private final upper : haxe.ds.Vector<Int>;
    private final lower : haxe.ds.Vector<Int>;
    private final fill : Int;
    private final outline : Int;
    private final thickness : Int;
    public function new(x : haxe.ds.Vector<Int>, upper : haxe.ds.Vector<Int>, lower : haxe.ds.Vector<Int>, painter : GDPrimitiveDrawing) {
        super();
        this.x = x;
        this.upper = upper;
        this.lower = lower;
        this.fill = (painter.filled && painter.fillOpacity > 0 ? painter.fill : -1);
        this.outline = (painter.outlineOpacity > 0 ? painter.outline : -1);
        this.thickness = painter.outlineSize;
    }

    public override function paintXY(graphics : Graphics, left : Int, top : Int) : Void {
        if (this.fill >= 0) {
            graphics.setColor(0xff000000 | this.fill);
            final min : Int = jre.lang.JavaNumber.toInt(graphics.getClipX() - left);
            final max : Int = min + graphics.getClipWidth();
            for (i in 1...this.x.length) {
                final start : Int = this.x[i - 1];
                final width : Int = this.x[i] - start;
                final end : Int = jre.lang.JavaMath.imin(max, this.x[i]);
                for (column in jre.lang.JavaMath.imax(min, start)...end) {
                    final fraction : Float = (column - start) / width;
                    final a : Int = this.upper[i - 1] + (jre.lang.JavaMath.roundD(fraction * (this.upper[i] - this.upper[i - 1]))).low;
                    final b : Int = this.lower[i - 1] + (jre.lang.JavaMath.roundD(fraction * (this.lower[i] - this.lower[i - 1]))).low;
                    graphics.drawLine(left + column, top + a, left + column, top + b);
                }
            }
        }
        if (this.outline < 0) {
            return;
        }
        graphics.setColor(0xff000000 | this.outline);
        for (offset in 0...this.thickness) {
            for (i in 1...this.x.length) {
                graphics.drawLine(left + this.x[i - 1], top + this.upper[i - 1] - offset, left + this.x[i], top + this.upper[i] - offset);
                graphics.drawLine(left + this.x[i - 1], top + this.lower[i - 1] + offset, left + this.x[i], top + this.lower[i] + offset);
            }
            final last : Int = this.x.length - 1;
            graphics.drawLine(left + this.x[last] + offset, top + this.upper[last], left + this.x[last] + offset, top + this.lower[last]);
        }
    }

}

