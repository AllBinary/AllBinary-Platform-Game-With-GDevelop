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
// package org.allbinary.game.layer
// import org.allbinary.animation.AnimationInterfaceFactoryInterface
// import org.allbinary.animation.IndexedAnimation
// import org.allbinary.animation.NullRotationAnimationFactory
// import org.allbinary.animation.RotationAnimation
// import org.allbinary.game.layout.GDObject
// import org.allbinary.graphics.GraphicsStrings
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.math.FrameUtil

@global export class GDRotationBehavior extends GDAnimationBehaviorBase {

    jclassName(): string {
        return "org.allbinary.game.layer.GDRotationBehavior";
    }
    frameUtil: FrameUtil | null = null;
    rotationAnimationInterfaceArrayP: StaticArray<RotationAnimation | null> | null = null;

    jfields_GDRotationBehavior(): void {
    this.frameUtil = FrameUtil.getInstance();
    this.rotationAnimationInterfaceArrayP = jnp(NullRotationAnimationFactory.getFactoryInstance()).NULL_ROTATION_ANIMATION_ARRAY;
    }

    jinit_GDRotationBehavior_0(): GDRotationBehavior {
        super.jinit_GDAnimationBehaviorBase_0();
        this.jfields_GDRotationBehavior();
        return this;
    }
    

    init(gdObject: GDObject | null, animationInterfaceFactoryInterfaceArray: StaticArray<AnimationInterfaceFactoryInterface | null> | null): StaticArray<IndexedAnimation | null> | null {
        if (JThrowable.pending !== null) return null;
        let size: i32 = animationInterfaceFactoryInterfaceArray!.length;
        let initIndexedAnimationInterfaceArray: StaticArray<RotationAnimation | null> | null = new StaticArray<RotationAnimation | null>(size);
        for (let index: i32 = 0; index < size; index++) {
            do {
                JArrays.putn(initIndexedAnimationInterfaceArray, index, changetype<RotationAnimation | null>(jnn(JArrays.getn(animationInterfaceFactoryInterfaceArray, index)).getInstance1(0))); if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype<JException | null>(JThrowable.take());
                let commonStrings: CommonStrings | null = CommonStrings.getInstance(); if (JThrowable.pending !== null) return null;
                this.logUtil!.put(JObject.jtoString(jnp(jnp(new StringMaker().jinit_StringMaker_0()!.append(JObject.jtoString(JArrays.get(animationInterfaceFactoryInterfaceArray, index)))).append(" index: ")).appendint(index)), this, commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return null;
                this.logUtil!.put(JObject.jtoString(gdObject), this, commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        this.rotationAnimationInterfaceArrayP = initIndexedAnimationInterfaceArray;
        return changetype<StaticArray<IndexedAnimation | null> | null>(initIndexedAnimationInterfaceArray);
    }
    

    setAnimationArray(rotationAnimationInterfaceArray: StaticArray<IndexedAnimation | null> | null): void {
        if (JThrowable.pending !== null) return;
        this.rotationAnimationInterfaceArrayP = changetype<StaticArray<RotationAnimation | null> | null>(rotationAnimationInterfaceArray);
    }
    

    getRotationAnimationInterfaceArray(): StaticArray<RotationAnimation | null> | null {
        return this.rotationAnimationInterfaceArrayP;
    }
    

    set(gameLayer: GDGameLayer | null, gdObject: GDObject | null): void {
        if (JThrowable.pending !== null) return;
        let size: i32 = this.rotationAnimationInterfaceArrayP!.length;
        for (let index: i32 = 0; index < size; index++) {
            jnp(JArrays.get(this.rotationAnimationInterfaceArrayP, index)).setFrame(this.frameUtil!.getFrameForAngle((<i16>(0)), 1)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    setRotation(gameLayer: GDGameLayer | null, angleAdjustment: i16): void {
        if (JThrowable.pending !== null) return;
        let gdObject: GDObject | null = gameLayer!.gdObject;
        let rotationAnimation: RotationAnimation | null = null;
        rotationAnimation = JArrays.get(this.rotationAnimationInterfaceArrayP, gdObject!.animation); if (JThrowable.pending !== null) return;
        if ((<i32>(angleAdjustment)) > 0) {
            let value: i16 = angleAdjustment;
            while ((<i32>(value)) > 0) {
                rotationAnimation!.nextRotation(); if (JThrowable.pending !== null) return;
                value--;
            } if (JThrowable.pending !== null) return;
        } else {
            let value: i16 = angleAdjustment;
            while ((<i32>(value)) < 0) {
                rotationAnimation!.previousRotation(); if (JThrowable.pending !== null) return;
                value++;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    toString2(gdObject: GDObject | null, stringBuffer: StringMaker | null): void {
        if (JThrowable.pending !== null) return;
        let rotationAnimation: RotationAnimation | null = JArrays.get(this.rotationAnimationInterfaceArrayP, gdObject!.animation); if (JThrowable.pending !== null) return;
        jnp(stringBuffer!.append(jnp(GraphicsStrings.getInstance()).ANGLE)).appendint((<i32>(jnp(rotationAnimation!.getAngleInfoP()).getAngle()))); if (JThrowable.pending !== null) return;
    }
}

