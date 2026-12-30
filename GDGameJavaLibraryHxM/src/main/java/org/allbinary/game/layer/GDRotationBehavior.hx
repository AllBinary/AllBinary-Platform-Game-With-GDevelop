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

import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.IndexedAnimation;
import org.allbinary.animation.NullRotationAnimationFactory;
import org.allbinary.animation.RotationAnimation;
import org.allbinary.game.layout.GDObject;
import org.allbinary.graphics.GraphicsStrings;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.math.FrameUtil;

class GDRotationBehavior extends GDAnimationBehaviorBase {
    public final frameUtil : FrameUtil;
    public var rotationAnimationInterfaceArrayP : haxe.ds.Vector<RotationAnimation>;
    public override function init(gdObject : GDObject, animationInterfaceFactoryInterfaceArray : haxe.ds.Vector<AnimationInterfaceFactoryInterface>) : haxe.ds.Vector<IndexedAnimation> {
        final size : Int = animationInterfaceFactoryInterfaceArray.length;
        final initIndexedAnimationInterfaceArray : haxe.ds.Vector<RotationAnimation> = haxe.ds.Vector.fromArrayCopy([for (index in 0...size) null]);
        for (index in 0...size) {
            try {
                initIndexedAnimationInterfaceArray[index] = (cast animationInterfaceFactoryInterfaceArray[index].getInstanceFor(0) : RotationAnimation);
            } catch (e : haxe.Exception) {
                final commonStrings : CommonStrings = CommonStrings.getInstance();
                this.logUtil.put(Std.string(new StringMaker().append(Std.string(animationInterfaceFactoryInterfaceArray[index])).append(" index: ").appendint(index)), this, commonStrings.CONSTRUCTOR, e);
                this.logUtil.put(Std.string(gdObject), this, commonStrings.CONSTRUCTOR, e);
            }
        }
        this.rotationAnimationInterfaceArrayP = initIndexedAnimationInterfaceArray;
        return cast initIndexedAnimationInterfaceArray;
    }

    public override function setAnimationArray(rotationAnimationInterfaceArray : haxe.ds.Vector<IndexedAnimation>) : Void {
        this.rotationAnimationInterfaceArrayP = (cast rotationAnimationInterfaceArray : haxe.ds.Vector<RotationAnimation>);
    }

    public function getRotationAnimationInterfaceArray() : haxe.ds.Vector<RotationAnimation> {
        return this.rotationAnimationInterfaceArrayP;
    }

    // throws Exception
    public override function set(gameLayer : GDGameLayer, gdObject : GDObject) : Void {
        final size : Int = this.rotationAnimationInterfaceArrayP.length;
        for (index in 0...size) {
            this.rotationAnimationInterfaceArrayP[index].setFrame(this.frameUtil.getFrameForAngle(0, 1));
        }
    }

    public override function setRotation(gameLayer : GDGameLayer, angleAdjustment : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        var rotationAnimation : RotationAnimation = null;
        rotationAnimation = this.rotationAnimationInterfaceArrayP[gdObject.animation];
        if (angleAdjustment > 0) {
            var value : Int = angleAdjustment;
            while (value > 0) {
                rotationAnimation.nextRotation();
                value = ((value - 1) << 16) >> 16;
            }
        } else {
            var value : Int = angleAdjustment;
            while (value < 0) {
                rotationAnimation.previousRotation();
                value = ((value + 1) << 16) >> 16;
            }
        }
    }

    public override function toString(gdObject : GDObject, stringBuffer : StringMaker) : Void {
        final rotationAnimation : RotationAnimation = this.rotationAnimationInterfaceArrayP[gdObject.animation];
        stringBuffer.append(GraphicsStrings.getInstance().ANGLE).appendint(jre.lang.JavaNumber.toInt(rotationAnimation.getAngleInfoP().getAngle()));
    }

    public function new() {
        super();
        this.frameUtil = FrameUtil.getInstance();
        this.rotationAnimationInterfaceArrayP = NullRotationAnimationFactory.getFactoryInstance().NULL_ROTATION_ANIMATION_ARRAY;
    }
}

