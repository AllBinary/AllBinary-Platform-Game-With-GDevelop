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
// package org.allbinary.game.canvas
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation

@global export class GDSpecialAnimation extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDSpecialAnimation";
    }
    

    jinit_GDSpecialAnimation_0(): GDSpecialAnimation {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance()); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    getGlobals(): GDSceneGlobals | null {
        if (JThrowable.pending !== null) return null;
        { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return null; }
        return null;
    }
}

