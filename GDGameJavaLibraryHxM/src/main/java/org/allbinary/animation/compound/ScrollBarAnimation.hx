/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
package org.allbinary.animation.compound;

import javax.microedition.lcdui.Graphics;
import org.allbinary.J2MEUtil;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.IndexedAnimation;
import org.allbinary.logic.math.PrimitiveIntUtil;

//Similar to Slider
class ScrollBarAnimation extends IndexedAnimation {
    private var animationInterfaceArray : haxe.ds.Vector<IndexedAnimation>;
    private final width : Int;
    private final height : Int;
    private var dy : Int;
    private var value : Int = 0;
    public var hasFocus : Bool = false;
    public function new(animationInterfaceArray : haxe.ds.Vector<IndexedAnimation>, width : Int, height : Int, animationBehavior : AnimationBehavior) {
        super(animationBehavior);
        this.animationInterfaceArray = animationInterfaceArray;
        this.dy = this.animationInterfaceArray[3].getDy();
        this.width = width;
        this.height = height;
    }

    private function dxhack() : Int {
        if (J2MEUtil.isHTML()) {
            return Std.int(this.height * 2 / 3);
        } else {
            return this.height;
        }
    }

    public override function setFrame(frameIndex : Int) : Void {
        {
            var index : Int = this.animationInterfaceArray.length;
            while (--index >= 0) {
            this.animationInterfaceArray[index].setFrame(frameIndex);
            }
        }
    }

    public override function getFrame() : Int {
        return this.animationInterfaceArray[0].getFrame();
    }

    public override function getSize() : Int {
        return this.animationInterfaceArray[0].getSize();
    }

    public override function previousFrame() : Void {
        {
            var index : Int = this.animationInterfaceArray.length;
            while (--index >= 0) {
            this.animationInterfaceArray[index].previousFrame();
            }
        }
    }

    public override function setSequence(sequence : haxe.ds.Vector<Int>) : Void {
    }

    public override function getSequence() : haxe.ds.Vector<Int> {
        return PrimitiveIntUtil.getArrayInstance();
    }

    // throws Exception
    public override function nextFrame() : Void {
        {
            var index : Int = this.animationInterfaceArray.length;
            while (--index >= 0) {
            this.animationInterfaceArray[index].nextFrame();
            }
        }
    }

    public override function paintXY(graphics : Graphics, x : Int, y : Int) : Void {
        var size : Int = this.animationInterfaceArray.length;
        for (index in 0...size) {
            this.animationInterfaceArray[index].paintXY(graphics, x, y);
        }
    }

    public override function paintThreedXYZ(graphics : Graphics, x : Int, y : Int, z : Int) : Void {
        var size : Int = this.animationInterfaceArray.length;
        for (index in 0...size) {
            this.animationInterfaceArray[index].paintThreedXYZ(graphics, x, y, z);
        }
    }

    public function getAnimationInterfaceArray() : haxe.ds.Vector<IndexedAnimation> {
        return this.animationInterfaceArray;
    }

    public function setAnimationInterfaceArray(animationInterfaceArray : haxe.ds.Vector<IndexedAnimation>) : Void {
        this.animationInterfaceArray = animationInterfaceArray;
    }

    public function setValue(value : Int) : Void {
        if (value >= 0 && value < 101) {
            this.value = value;
            final newDy : Int = this.dy + (Std.int(value * this.height / 100));
            this.animationInterfaceArray[3].setDy(newDy);
        }
    }

    public function setValue2(thumbY : Int) : Void {
        var usedThumbX : Int = thumbY;
        final maxY : Int = this.height;
        if (thumbY >= this.dy && thumbY < this.dy + this.height) {
        } else if (thumbY < 0) {
            usedThumbX = 0;
        } else if (thumbY > maxY) {
            usedThumbX = maxY;
        }
        var value : Int = (jre.lang.JavaMath.idiv(100 * usedThumbX, this.height));
        if (value > 100) {
            value = 100;
        }
        this.setValue(value);
    }

    public function getThumbDy() : Int {
        return this.animationInterfaceArray[3].getDy();
    }

    public function getThumbHeight() : Int {
        return this.animationInterfaceArray[3].getHeight();
    }

    public function getValue() : Int {
        return this.value;
    }

    public function setFocus(hasFocus : Bool) : Void {
        this.hasFocus = hasFocus;
    }

}

