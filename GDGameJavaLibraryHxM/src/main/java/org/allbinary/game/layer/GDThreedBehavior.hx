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
import org.allbinary.logic.string.StringMaker;

class GDThreedBehavior extends GDTwodBehavior {
    private final rotationAnimationInterfaceArray : haxe.ds.Vector<RotationAnimation>;
    private var rotationRemainderZ : Float = 0.0;
    public function new(animationBehavior : GDAnimationBehaviorBase, rotationAnimationInterfaceArray : haxe.ds.Vector<RotationAnimation>) {
        super(animationBehavior);
        this.rotationAnimationInterfaceArray = rotationAnimationInterfaceArray;
    }

    // throws Exception
    public override function reset(gameLayer : GDGameLayer, gdObject : GDObject) : Void {
        super.reset(gameLayer, gdObject);
        this.rotationRemainderZ = 0.0;
    }

    public override function updateRotation(gameLayer : GDGameLayer, timeDelta : haxe.Int64) : Void {
        super.updateRotation(gameLayer, timeDelta);
        final gdObject : GDObject = gameLayer.gdObject;
        final newPortion : Float = (jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.promoted(gdObject.rotationZP * timeDelta)) /1000.0);
        this.rotationRemainderZ = this.rotationRemainderZ + newPortion;
        final angleAdjustment : Int = (((jre.lang.JavaMath.d2i(this.rotationRemainderZ)) << 16) >> 16);
        if (angleAdjustment != 0) {
            gdObject.angleP = (((jre.lang.JavaNumber.toInt((gdObject.angleP + angleAdjustment))) << 16) >> 16);
            this.setRotationZ(gdObject, angleAdjustment);
            this.rotationRemainderZ -= angleAdjustment;
        } else {
        }
    }

    public function setRotationZ(gdObject : GDObject, angleAdjustment : Int) : Void {
        final rotationAnimation : RotationAnimation = this.rotationAnimationInterfaceArray[gdObject.animation];
        if (angleAdjustment > 0) {
            var value : Int = angleAdjustment;
            while (value > 0) {
                rotationAnimation.nextRotationZ();
                value = ((value - 1) << 16) >> 16;
            }
        } else {
            var value : Int = angleAdjustment;
            while (value < 0) {
                rotationAnimation.previousRotationZ();
                value = ((value + 1) << 16) >> 16;
            }
        }
    }

}

