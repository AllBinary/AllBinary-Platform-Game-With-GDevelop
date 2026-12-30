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

import org.allbinary.animation.Animation;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.media.ScaleProperties;

class GDPrimitiveDrawingAnimationFactory implements AnimationInterfaceFactoryInterface implements ProceduralAnimationInterfaceFactoryInterface {
    private var clearBetweenFrames : Bool;
    private var absolute : Bool;
    private var filled : Bool;
    private var outlineSize : Int;
    private var outlineColor : Int;
    private var fillColor : Int;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(GDPrimitiveDrawingAnimationFactory);
        if (args.length == 0) {
            {
                final absolute : Bool = false;
                final filled : Bool = true;
                final outlineSize : Int = 1;
                final outlineColor : Int = 0;
                final fillColor : Int = 0xffffff;
                {
                    final absolute : Bool = absolute;
                    final filled : Bool = filled;
                    final outlineSize : Int = outlineSize;
                    final outlineColor : Int = outlineColor;
                    final fillColor : Int = fillColor;
                    final clearBetweenFrames : Bool = true;
                }
            }
            this._newGDPrimitiveDrawingAnimationFactory0();
        }
        else if (args.length == 5) {
            final absolute : Bool = args[0];
            final filled : Bool = args[1];
            final outlineSize : Int = args[2];
            final outlineColor : Int = args[3];
            final fillColor : Int = args[4];
            {
                final absolute : Bool = absolute;
                final filled : Bool = filled;
                final outlineSize : Int = outlineSize;
                final outlineColor : Int = outlineColor;
                final fillColor : Int = fillColor;
                final clearBetweenFrames : Bool = true;
            }
            this._newGDPrimitiveDrawingAnimationFactory1(absolute, filled, outlineSize, outlineColor, fillColor);
        }
        else if (args.length == 6) {
            final absolute : Bool = args[0];
            final filled : Bool = args[1];
            final outlineSize : Int = args[2];
            final outlineColor : Int = args[3];
            final fillColor : Int = args[4];
            final clearBetweenFrames : Bool = args[5];
            this._newGDPrimitiveDrawingAnimationFactory2(absolute, filled, outlineSize, outlineColor, fillColor, clearBetweenFrames);
        }
    }

    private function _newGDPrimitiveDrawingAnimationFactory0() : Void {
        this._newGDPrimitiveDrawingAnimationFactory1(false, true, 1, 0, 0xffffff);
    }

    private function _newGDPrimitiveDrawingAnimationFactory1(absolute : Bool, filled : Bool, outlineSize : Int, outlineColor : Int, fillColor : Int) : Void {
        this._newGDPrimitiveDrawingAnimationFactory2(absolute, filled, outlineSize, outlineColor, fillColor, true);
    }

    private function _newGDPrimitiveDrawingAnimationFactory2(absolute : Bool, filled : Bool, outlineSize : Int, outlineColor : Int, fillColor : Int, clearBetweenFrames : Bool) : Void {
        this.clearBetweenFrames = clearBetweenFrames;
        this.absolute = absolute;
        this.filled = filled;
        this.outlineSize = jre.lang.JavaMath.imax(0, outlineSize);
        this.outlineColor = outlineColor;
        this.fillColor = fillColor;
    }

    private function drawing() : GDPrimitiveDrawing {
        final drawing : GDPrimitiveDrawing = new GDPrimitiveDrawing();
        drawing.clearBetweenFrames = this.clearBetweenFrames;
        drawing.absolute = this.absolute;
        drawing.filled = this.filled;
        drawing.outlineSize = this.outlineSize;
        drawing.color(false, this.outlineColor);
        drawing.color(true, this.fillColor);
        return drawing;
    }

    // throws Exception
    public function getInstanceFor(instanceId : Int) : Animation {
        return this.drawing();
    }

    // throws Exception
    public function getInstanceAnimation(animationInterface : Animation) : Animation {
        return this.drawing();
    }

    public function setInitialScale(scaleProperties : ScaleProperties) : Void {
    }

}

