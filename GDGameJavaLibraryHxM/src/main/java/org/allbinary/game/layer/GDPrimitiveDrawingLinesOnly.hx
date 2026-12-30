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

import javax.microedition.lcdui.Graphics;
import org.allbinary.animation.Animation;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

class GDPrimitiveDrawingLinesOnly extends Animation {
    public final logUtil : LogUtil;
    private final pointFactory : PointFactory;
    private final NULL_ALLBINARY_LAYER : AllBinaryLayer;
    private final colorAnimation : Animation;
    private final linePathAnimation : LinePathAnimation;
    private final pointList : BasicArrayList;
    public override function nextFrame() : Void {
    }

    public function clear() : Void {
        this.pointList.clear();
    }

    public function addFillColor(basicColor : BasicColor) : Void {
        this.colorAnimation.setBasicColorP(basicColor);
    }

    public function addLineV2(x : Int, y : Int, x2 : Int, y2 : Int, thickness : Int) : Void {
        this.pointList.add(this.pointFactory.createXY(x, y));
        this.pointList.add(this.pointFactory.createXY(x2, y2));
    }

    public override function paintXY(graphics : Graphics, x : Int, y : Int) : Void {
        this.colorAnimation.paintXY(graphics, x, y);
        final size : Int = this.pointList.size();
        var point : GPoint = null;
        var nextPoint : GPoint = null;
        {
            var index : Int = 1;
            while (index < size) {
            point = (cast this.pointList.get(index - 1) : GPoint);
            nextPoint = (cast this.pointList.get(index) : GPoint);
            this.linePathAnimation.paint(graphics, point, nextPoint, this.NULL_ALLBINARY_LAYER);
                index += 2;
            }
        }
    }

    public override function paintThreedXYZ(graphics : Graphics, x : Int, y : Int, z : Int) : Void {
    }

    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
        this.pointFactory = PointFactory.getInstance();
        this.NULL_ALLBINARY_LAYER = AllBinaryLayer.NULL_ALLBINARY_LAYER;
        this.colorAnimation = new Animation();
        this.linePathAnimation = new LinePathAnimation();
        this.pointList = new BasicArrayListD();
    }
}

