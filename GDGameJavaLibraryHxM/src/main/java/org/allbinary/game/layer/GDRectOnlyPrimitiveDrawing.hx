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
import org.allbinary.animation.vector.ARectangleFilledAnimation;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.logic.communication.log.LogUtil;

class GDRectOnlyPrimitiveDrawing extends Animation {
    public final logUtil : LogUtil;
    private final rectangleFilledAnimation : ARectangleFilledAnimation;
    public var x : Int = 0;
    public var y : Int = 0;
    public override function nextFrame() : Void {
    }

    public function addFillColor(basicColor : BasicColor) : Void {
        this.rectangleFilledAnimation.setBasicColorP(basicColor);
    }

    public function addFillRectangle(x : Int, y : Int, x2 : Int, y2 : Int) : Void {
        this.rectangleFilledAnimation.x = x;
        this.rectangleFilledAnimation.y = y;
        this.rectangleFilledAnimation.setWidth(x2 - x);
        this.rectangleFilledAnimation.setHeight(y2 - y);
    }

    public override function paintXY(graphics : Graphics, x : Int, y : Int) : Void {
        this.rectangleFilledAnimation.paintXY(graphics, this.x, this.y);
    }

    public override function paintThreedXYZ(graphics : Graphics, x : Int, y : Int, z : Int) : Void {
    }

    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
        this.rectangleFilledAnimation = new ARectangleFilledAnimation();
    }
}

