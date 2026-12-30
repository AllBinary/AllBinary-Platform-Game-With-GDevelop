/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import org.allbinary.animation.IndexedAnimation;
import org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimation;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDObject;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;

class GDSoftJoystickAnimationBehavior extends GDAnimationBehaviorBase {
    private final touchMotionGestureFactory : TouchMotionGestureFactory;
    private var initialX : Int = 0;
    private var initialY : Int = 0;
    public override function init(gdObject : GDObject, animationInterfaceFactoryInterfaceArray : haxe.ds.Vector<AnimationInterfaceFactoryInterface>) : haxe.ds.Vector<IndexedAnimation> {
        final indexedAnimationArray : haxe.ds.Vector<IndexedAnimation> = super.init(gdObject, animationInterfaceFactoryInterfaceArray);
        final simultaneousCompoundIndexedAnimation : SimultaneousCompoundIndexedAnimation = (cast indexedAnimationArray[0] : SimultaneousCompoundIndexedAnimation);
        final animation : Animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray()[1];
        if (GDConfig.getInstance().isFingerControls()) {
            animation.setDx(gdObject.width >> 2);
            animation.setDy(gdObject.height >> 2);
        }
        this.initialX = animation.getDx();
        this.initialY = animation.getDy();
        return indexedAnimationArray;
    }

    // throws Exception
    public override function set(gameLayer : GDGameLayer, gdObject : GDObject) : Void {
        final simultaneousCompoundIndexedAnimation : SimultaneousCompoundIndexedAnimation = (cast gameLayer.getIndexedAnimationInterfaceArray()[0] : SimultaneousCompoundIndexedAnimation);
        final animation : Animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray()[1];
        final softJoystickInterface : SoftJoystickInterface = (cast gdObject : SoftJoystickInterface);
        final point : GPoint = softJoystickInterface.getPoint();
        if (point == PointFactory.getInstance().ZERO_ZERO) {
            animation.setDx(this.initialX);
            animation.setDy(this.initialY);
        } else {
            animation.setDx(point.getX() - gameLayer.getXP() - (gameLayer.getWidth() >> 2));
            animation.setDy(point.getY() - gameLayer.getYP() - (gameLayer.getHeight() >> 2));
        }
    }

    public function new() {
        super();
        this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
    }
}

