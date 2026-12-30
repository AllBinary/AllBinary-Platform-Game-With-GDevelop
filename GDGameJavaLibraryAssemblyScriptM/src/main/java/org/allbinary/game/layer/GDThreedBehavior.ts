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
// import org.allbinary.animation.RotationAnimation
// import org.allbinary.game.layout.GDObject
// import org.allbinary.logic.string.StringMaker

@global export class GDThreedBehavior extends GDTwodBehavior {

    jclassName(): string {
        return "org.allbinary.game.layer.GDThreedBehavior";
    }
    rotationAnimationInterfaceArray: StaticArray<RotationAnimation | null> | null = null;
    rotationRemainderZ: f32 = 0.0;

    jfields_GDThreedBehavior(): void {
    
    this.rotationRemainderZ = 0.0;
    }
    

    jinit_GDThreedBehavior_2(animationBehavior: GDAnimationBehaviorBase | null, rotationAnimationInterfaceArray: StaticArray<RotationAnimation | null> | null): GDThreedBehavior {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDTwodBehavior_1(animationBehavior);
        this.jfields_GDThreedBehavior();
        this.rotationAnimationInterfaceArray = rotationAnimationInterfaceArray;
        return this;
    }
    

    reset(gameLayer: GDGameLayer | null, gdObject: GDObject | null): void {
        if (JThrowable.pending !== null) return;
        super.reset(gameLayer, gdObject); if (JThrowable.pending !== null) return;
        this.rotationRemainderZ = (<f32>0.0);
    }
    

    updateRotation(gameLayer: GDGameLayer | null, timeDelta: i64): void {
        if (JThrowable.pending !== null) return;
        super.updateRotation(gameLayer, timeDelta); if (JThrowable.pending !== null) return;
        let gdObject: GDObject | null = gameLayer!.gdObject;
        let newPortion: f32 = (gdObject!.rotationZP * (<f32>(timeDelta)) / (<f32>1000.0)); if (JThrowable.pending !== null) return;
        this.rotationRemainderZ = this.rotationRemainderZ + newPortion;
        let angleAdjustment: i16 = (<i16>JMath.toInt(this.rotationRemainderZ));
        if ((<i32>(angleAdjustment)) != 0) {
            gdObject!.angleP = (<i16>(((<i32>(gdObject!.angleP)) + angleAdjustment)));
            this.setRotationZ(gdObject, angleAdjustment); if (JThrowable.pending !== null) return;
            this.rotationRemainderZ -= (<f32>(angleAdjustment));
        } else {
        } if (JThrowable.pending !== null) return;
    }
    

    setRotationZ(gdObject: GDObject | null, angleAdjustment: i16): void {
        if (JThrowable.pending !== null) return;
        let rotationAnimation: RotationAnimation | null = JArrays.get(this.rotationAnimationInterfaceArray, gdObject!.animation); if (JThrowable.pending !== null) return;
        if ((<i32>(angleAdjustment)) > 0) {
            let value: i16 = angleAdjustment;
            while ((<i32>(value)) > 0) {
                rotationAnimation!.nextRotationZ(); if (JThrowable.pending !== null) return;
                value--;
            } if (JThrowable.pending !== null) return;
        } else {
            let value: i16 = angleAdjustment;
            while ((<i32>(value)) < 0) {
                rotationAnimation!.previousRotationZ(); if (JThrowable.pending !== null) return;
                value++;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

