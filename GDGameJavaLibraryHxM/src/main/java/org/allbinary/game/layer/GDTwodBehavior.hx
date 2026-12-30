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

import org.allbinary.animation.RotationAnimation;
import org.allbinary.game.layout.GDObject;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;

class GDTwodBehavior {
    private final animationBehavior : GDAnimationBehaviorBase;
    private var rotationRemainder : Float = 0.0;
    public function new(animationBehavior : GDAnimationBehaviorBase) {
        this.animationBehavior = animationBehavior;
    }

    public function process(gdObject : GDObject, rotationAnimation : RotationAnimation) : Void {
    }

    // throws Exception
    public function reset(gameLayer : GDGameLayer, gdObject : GDObject) : Void {
        this.rotationRemainder = 0.0;
        this.animationBehavior.set(gameLayer, gdObject);
    }

    public function updateRotation(gameLayer : GDGameLayer, timeDelta : haxe.Int64) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        final newPortion : Float = (jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.promoted(gdObject.rotationP * timeDelta)) /1000.0);
        this.rotationRemainder = this.rotationRemainder + newPortion;
        final angleAdjustment : Int = (((jre.lang.JavaMath.d2i(this.rotationRemainder)) << 16) >> 16);
        if (angleAdjustment != 0) {
            var adjustedAngle2 : Int = gdObject.angleP + angleAdjustment;
            while (adjustedAngle2 > 359) {
                adjustedAngle2 -= 360;
            }
            while (adjustedAngle2 < 0) {
                adjustedAngle2 += 360;
            }
            gdObject.setAngle_short((((adjustedAngle2) << 16) >> 16));
            gdObject.angleP = (((adjustedAngle2) << 16) >> 16);
            this.getAnimationBehavior().setRotation(gameLayer, angleAdjustment);
            this.rotationRemainder -= angleAdjustment;
        } else {
        }
    }

    public function getAnimationBehavior() : GDAnimationBehaviorBase {
        return this.animationBehavior;
    }

}

