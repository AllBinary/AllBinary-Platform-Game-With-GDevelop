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
// package org.allbinary.game.layer
// import org.allbinary.animation.Animation
// import org.allbinary.animation.AnimationInterfaceFactoryInterface
// import org.allbinary.animation.IndexedAnimation
// import org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimation
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.game.layout.GDObject
// import org.allbinary.graphics.GPoint
// import org.allbinary.graphics.PointFactory
// import org.allbinary.input.motion.gesture.TouchMotionGestureFactory

@global export class GDSoftJoystickAnimationBehavior extends GDAnimationBehaviorBase {

    jclassName(): string {
        return "org.allbinary.game.layer.GDSoftJoystickAnimationBehavior";
    }
    touchMotionGestureFactory: TouchMotionGestureFactory | null = null;
    initialX: i32 = 0;
    initialY: i32 = 0;

    jfields_GDSoftJoystickAnimationBehavior(): void {
    this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
    this.initialX = 0;
    this.initialY = 0;
    }

    jinit_GDSoftJoystickAnimationBehavior_0(): GDSoftJoystickAnimationBehavior {
        super.jinit_GDAnimationBehaviorBase_0();
        this.jfields_GDSoftJoystickAnimationBehavior();
        return this;
    }
    

    init(gdObject: GDObject | null, animationInterfaceFactoryInterfaceArray: StaticArray<AnimationInterfaceFactoryInterface | null> | null): StaticArray<IndexedAnimation | null> | null {
        if (JThrowable.pending !== null) return null;
        let indexedAnimationArray: StaticArray<IndexedAnimation | null> | null = super.init(gdObject, animationInterfaceFactoryInterfaceArray); if (JThrowable.pending !== null) return null;
        let simultaneousCompoundIndexedAnimation: SimultaneousCompoundIndexedAnimation | null = changetype<SimultaneousCompoundIndexedAnimation | null>(JArrays.get(indexedAnimationArray, 0)); if (JThrowable.pending !== null) return null;
        let animation: Animation | null = JArrays.get(simultaneousCompoundIndexedAnimation!.getAnimationInterfaceArray(), 1); if (JThrowable.pending !== null) return null;
        if (jnp<GDConfig | null>(GDConfig.getInstance()).isFingerControls()) { if (JThrowable.pending !== null) return null;
            animation!.setDx(gdObject!.width >> 2); if (JThrowable.pending !== null) return null;
            animation!.setDy(gdObject!.height >> 2); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        { const jt = animation!.getDx(); if (JThrowable.pending !== null) return null; this.initialX = jt; }; if (JThrowable.pending !== null) return null;
        { const jt = animation!.getDy(); if (JThrowable.pending !== null) return null; this.initialY = jt; }; if (JThrowable.pending !== null) return null;
        return indexedAnimationArray;
    }
    

    set(gameLayer: GDGameLayer | null, gdObject: GDObject | null): void {
        if (JThrowable.pending !== null) return;
        let simultaneousCompoundIndexedAnimation: SimultaneousCompoundIndexedAnimation | null = changetype<SimultaneousCompoundIndexedAnimation | null>(JArrays.get(gameLayer!.getIndexedAnimationInterfaceArray(), 0)); if (JThrowable.pending !== null) return;
        let animation: Animation | null = JArrays.get(simultaneousCompoundIndexedAnimation!.getAnimationInterfaceArray(), 1); if (JThrowable.pending !== null) return;
        let softJoystickInterface: SoftJoystickInterface | null = changetype<SoftJoystickInterface | null>(gdObject);
        let point: GPoint | null = softJoystickInterface!.getPoint(); if (JThrowable.pending !== null) return;
        if (point == jnp(PointFactory.getInstance()).ZERO_ZERO) { if (JThrowable.pending !== null) return;
            animation!.setDx(this.initialX); if (JThrowable.pending !== null) return;
            animation!.setDy(this.initialY); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            animation!.setDx(point!.getX() - gameLayer!.getXP() - (gameLayer!.getWidth() >> 2)); if (JThrowable.pending !== null) return;
            animation!.setDy(point!.getY() - gameLayer!.getYP() - (gameLayer!.getHeight() >> 2)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

