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

@global export class GDTwodBehavior2 extends GDTwodBehavior {

    jclassName(): string {
        return "org.allbinary.game.layer.GDTwodBehavior2";
    }
    rotationRemainder_GDTwodBehavior2: f32 = 0.0;

    jfields_GDTwodBehavior2(): void {
    this.rotationRemainder_GDTwodBehavior2 = 0.0;
    }
    

    jinit_GDTwodBehavior2_1(animationBehavior: GDAnimationBehaviorBase | null): GDTwodBehavior2 {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDTwodBehavior_1(animationBehavior);
        this.jfields_GDTwodBehavior2();
        return this;
    }
}

