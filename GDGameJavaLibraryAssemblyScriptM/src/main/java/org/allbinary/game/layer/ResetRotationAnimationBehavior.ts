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
// import org.allbinary.math.FrameUtil

@global export class ResetRotationAnimationBehavior extends ResetAnimationBehavior {

    jclassName(): string {
        return "org.allbinary.game.layer.ResetRotationAnimationBehavior";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (ResetRotationAnimationBehavior.jclinitDone) return;
        const jsaved = JThrowable.take(); ResetRotationAnimationBehavior.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        ResetRotationAnimationBehavior.jclinitDone = true;
        ResetRotationAnimationBehavior.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: ResetRotationAnimationBehavior | null = null;
    static get instance(): ResetRotationAnimationBehavior | null {
        ResetRotationAnimationBehavior.jclinit();
        return ResetRotationAnimationBehavior.jv_instance;
    }
    static set instance(value: ResetRotationAnimationBehavior | null) {
        ResetRotationAnimationBehavior.jclinit();
        ResetRotationAnimationBehavior.jv_instance = value;
    }
    static jclinit_instance(): void {
        ResetRotationAnimationBehavior.jv_instance = new ResetRotationAnimationBehavior().jinit_ResetRotationAnimationBehavior_0();
    }
    frameUtil: FrameUtil | null = null;

    jfields_ResetRotationAnimationBehavior(): void {
    this.frameUtil = FrameUtil.getInstance();
    }

    jinit_ResetRotationAnimationBehavior_0(): ResetRotationAnimationBehavior {
        super.jinit_ResetAnimationBehavior_0();
        this.jfields_ResetRotationAnimationBehavior();
        return this;
    }
    

    static getInstance(): ResetRotationAnimationBehavior | null {
        return ResetRotationAnimationBehavior.instance;
    }
    

    resetAnimation(indexedAnimationInterfaceArray: StaticArray<IndexedAnimation | null> | null, animationIndex: i32): void {
        if (JThrowable.pending !== null) return;
        jnp(JArrays.get(indexedAnimationInterfaceArray, animationIndex)).setFrame(this.frameUtil!.getFrameForAngle((<i16>(0)), 1)); if (JThrowable.pending !== null) return;
    }
}

