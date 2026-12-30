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
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.string.StringMaker

@global export class GDTwodBehavior extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDTwodBehavior";
    }
    animationBehavior: GDAnimationBehaviorBase | null = null;
    rotationRemainder: f32 = 0.0;

    jfields_GDTwodBehavior(): void {
    
    this.rotationRemainder = 0.0;
    }
    

    jinit_GDTwodBehavior_1(animationBehavior: GDAnimationBehaviorBase | null): GDTwodBehavior {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDTwodBehavior();
        this.animationBehavior = animationBehavior;
        return this;
    }
    

    process(gdObject: GDObject | null, rotationAnimation: RotationAnimation | null): void {
    }
    

    reset(gameLayer: GDGameLayer | null, gdObject: GDObject | null): void {
        if (JThrowable.pending !== null) return;
        this.rotationRemainder = (<f32>0.0);
        this.animationBehavior!.set(gameLayer, gdObject); if (JThrowable.pending !== null) return;
    }
    

    updateRotation(gameLayer: GDGameLayer | null, timeDelta: i64): void {
        if (JThrowable.pending !== null) return;
        let gdObject: GDObject | null = gameLayer!.gdObject;
        let newPortion: f32 = (gdObject!.rotationP * (<f32>(timeDelta)) / (<f32>1000.0)); if (JThrowable.pending !== null) return;
        this.rotationRemainder = this.rotationRemainder + newPortion;
        let angleAdjustment: i16 = (<i16>JMath.toInt(this.rotationRemainder));
        if ((<i32>(angleAdjustment)) != 0) {
            let adjustedAngle2: i32 = (<i32>(gdObject!.angleP)) + angleAdjustment;
            while (adjustedAngle2 > 359) {
                adjustedAngle2 -= 360;
            }
            while (adjustedAngle2 < 0) {
                adjustedAngle2 += 360;
            }
            gdObject!.setAngle_1((<i16>(adjustedAngle2))); if (JThrowable.pending !== null) return;
            gdObject!.angleP = (<i16>(adjustedAngle2));
            jnp(this.getAnimationBehavior()).setRotation(gameLayer, angleAdjustment); if (JThrowable.pending !== null) return;
            this.rotationRemainder -= (<f32>(angleAdjustment));
        } else {
        } if (JThrowable.pending !== null) return;
    }
    

    getAnimationBehavior(): GDAnimationBehaviorBase | null {
        return this.animationBehavior;
    }
}

