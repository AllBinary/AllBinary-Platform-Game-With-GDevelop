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
// import org.allbinary.animation.IndexedAnimation
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.math.FrameUtil
// import org.allbinary.string.CommonStrings

@global export class ResetAnimationBehavior extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.ResetAnimationBehavior";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (ResetAnimationBehavior.jclinitDone) return;
        const jsaved = JThrowable.take(); ResetAnimationBehavior.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        ResetAnimationBehavior.jclinitDone = true;
        ResetAnimationBehavior.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: ResetAnimationBehavior | null = null;
    static get instance(): ResetAnimationBehavior | null {
        ResetAnimationBehavior.jclinit();
        return ResetAnimationBehavior.jv_instance;
    }
    static set instance(value: ResetAnimationBehavior | null) {
        ResetAnimationBehavior.jclinit();
        ResetAnimationBehavior.jv_instance = value;
    }
    static jclinit_instance(): void {
        ResetAnimationBehavior.jv_instance = new ResetAnimationBehavior().jinit_ResetAnimationBehavior_0();
    }

    jinit_ResetAnimationBehavior_0(): ResetAnimationBehavior {
        super.jinit_JObject_0();
        return this;
    }
    

    static getInstance(): ResetAnimationBehavior | null {
        return ResetAnimationBehavior.instance;
    }
    

    resetAnimation(indexedAnimationInterfaceArray: StaticArray<IndexedAnimation | null> | null, animationIndex: i32): void {
        if (JThrowable.pending !== null) return;
        jnp(JArrays.get(indexedAnimationInterfaceArray, animationIndex)).setFrame(0); if (JThrowable.pending !== null) return;
    }
}

