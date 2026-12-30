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
// import org.allbinary.animation.IndexedAnimation
// import org.allbinary.game.layout.GDObject
// import org.allbinary.string.CommonStrings

@global export class GDSingleAnimationBehavior extends GDAnimationBehaviorBase {

    jclassName(): string {
        return "org.allbinary.game.layer.GDSingleAnimationBehavior";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDSingleAnimationBehavior.jclinitDone) return;
        const jsaved = JThrowable.take(); GDSingleAnimationBehavior.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDSingleAnimationBehavior.jclinitDone = true;
        GDSingleAnimationBehavior.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDSingleAnimationBehavior | null = null;
    static get instance(): GDSingleAnimationBehavior | null {
        GDSingleAnimationBehavior.jclinit();
        return GDSingleAnimationBehavior.jv_instance;
    }
    static set instance(value: GDSingleAnimationBehavior | null) {
        GDSingleAnimationBehavior.jclinit();
        GDSingleAnimationBehavior.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDSingleAnimationBehavior.jv_instance = new GDSingleAnimationBehavior().jinit_GDSingleAnimationBehavior_0();
    }
    elapsedTime: i64 = 0;

    jfields_GDSingleAnimationBehavior(): void {
    this.elapsedTime = (<i64>0);
    }

    jinit_GDSingleAnimationBehavior_0(): GDSingleAnimationBehavior {
        super.jinit_GDAnimationBehaviorBase_0();
        this.jfields_GDSingleAnimationBehavior();
        return this;
    }
    

    static getInstance(): GDSingleAnimationBehavior | null {
        return GDSingleAnimationBehavior.instance;
    }
    

    animate(gdObject: GDObject | null, initIndexedAnimationInterfaceArray: StaticArray<IndexedAnimation | null> | null, timeDelta: i64): void {
        if (JThrowable.pending !== null) return;
        do {
            this.elapsedTime += timeDelta;
            if (this.elapsedTime > (<i64>200)) {
                this.elapsedTime = this.elapsedTime - (<i64>200);
                jnn(JArrays.getn(initIndexedAnimationInterfaceArray, jnn(gdObject).animation)).nextFrame(); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype<JException | null>(JThrowable.take());
            let commonStrings: CommonStrings | null = CommonStrings.getInstance(); if (JThrowable.pending !== null) return;
            this.logUtil!.put(commonStrings!.EXCEPTION, this, "animate", e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

