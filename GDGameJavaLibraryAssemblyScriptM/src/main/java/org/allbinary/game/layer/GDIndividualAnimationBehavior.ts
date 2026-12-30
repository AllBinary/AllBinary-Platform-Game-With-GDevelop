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
// import org.allbinary.animation.IndexedAnimationBehavior
// import org.allbinary.game.layout.GDObject
// import org.allbinary.string.CommonStrings

@global export class GDIndividualAnimationBehavior extends GDAnimationBehaviorBase {

    jclassName(): string {
        return "org.allbinary.game.layer.GDIndividualAnimationBehavior";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDIndividualAnimationBehavior.jclinitDone) return;
        const jsaved = JThrowable.take(); GDIndividualAnimationBehavior.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDIndividualAnimationBehavior.jclinitDone = true;
        GDIndividualAnimationBehavior.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDIndividualAnimationBehavior | null = null;
    static get instance(): GDIndividualAnimationBehavior | null {
        GDIndividualAnimationBehavior.jclinit();
        return GDIndividualAnimationBehavior.jv_instance;
    }
    static set instance(value: GDIndividualAnimationBehavior | null) {
        GDIndividualAnimationBehavior.jclinit();
        GDIndividualAnimationBehavior.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDIndividualAnimationBehavior.jv_instance = new GDIndividualAnimationBehavior().jinit_GDIndividualAnimationBehavior_0();
    }

    jinit_GDIndividualAnimationBehavior_0(): GDIndividualAnimationBehavior {
        super.jinit_GDAnimationBehaviorBase_0();
        return this;
    }
    

    static getInstance(): GDIndividualAnimationBehavior | null {
        return GDIndividualAnimationBehavior.instance;
    }
    

    static hasAnimationEnded(current: IndexedAnimation | null): bool {
        if (JThrowable.pending !== null) return false;
        if (!current!.isLastFrame() || !((current!.getAnimationBehavior() instanceof IndexedAnimationBehavior))) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        let behavior: IndexedAnimationBehavior | null = changetype<IndexedAnimationBehavior | null>(current!.getAnimationBehavior()); if (JThrowable.pending !== null) return false;
        return behavior!.loopTotal >= 0 && behavior!.elapsedTime >= behavior!.frameDelayTime;
    }
    

    animate(gdObject: GDObject | null, initIndexedAnimationInterfaceArray: StaticArray<IndexedAnimation | null> | null, timeDelta: i64): void {
        if (JThrowable.pending !== null) return;
        do {
            if (timeDelta <= (<i64>0) || jnn(gdObject).timeScale == (<f32>0.0)) { if (JThrowable.pending !== null) break;
                return;
            } if (JThrowable.pending !== null) break;
            let indexedAnimation: IndexedAnimation | null = JArrays.getn(initIndexedAnimationInterfaceArray, jnn(gdObject).animation); if (JThrowable.pending !== null) break;
            let expected: i32 = jnn(gdObject).animationFrameCount(); if (JThrowable.pending !== null) break;
            if (expected > 0 && expected != jnn(indexedAnimation).getSize()) { if (JThrowable.pending !== null) break;
                return;
            } if (JThrowable.pending !== null) break;
            let timing: IndexedAnimationBehavior | null = changetype<IndexedAnimationBehavior | null>(jnn(indexedAnimation).getAnimationBehavior()); if (JThrowable.pending !== null) break;
            let forward: bool = jnn(gdObject).timeScale > (<f32>0.0); if (JThrowable.pending !== null) break;
            let looping: bool = jnn(timing).loopTotal < 0; if (JThrowable.pending !== null) break;
            let delay: i64 = jnn(timing).frameDelayTime; if (JThrowable.pending !== null) break;
            let scaledDelta: i64 = JMath.round(timeDelta * JMath.abs((<f64>(jnn(gdObject).timeScale)))); if (JThrowable.pending !== null) break;
            let elapsed: i64 = JMath.min(jnn(timing).elapsedTime, JLong.MAX_VALUE - scaledDelta) + scaledDelta; if (JThrowable.pending !== null) break;
            let steps: i64 = (delay > (<i64>0) ? jldiv(<i64>(elapsed), <i64>(delay)) : 1); if (JThrowable.pending !== null) break;
            { const jo = timing; const jt = (delay > (<i64>0) ? jlrem(<i64>(elapsed), <i64>(delay)) : 0); if (JThrowable.pending !== null) break; jnn(jo).elapsedTime = jt; }; if (JThrowable.pending !== null) break;
            let size: i32 = jnn(indexedAnimation).getSize(); if (JThrowable.pending !== null) break;
            if (looping && size > 0) {
                { const jq = jlrem(<i64>(steps), <i64>(size)); if (JThrowable.pending !== null) break; steps = jq; }; if (JThrowable.pending !== null) break;
            } else {
                { const jt = JMath.min(steps, JMath.max(1, size)); if (JThrowable.pending !== null) break; steps = jt; }; if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            while (steps > (<i64>0)) {
                if (!looping && forward && jnn(indexedAnimation).isLastFrame()) { if (JThrowable.pending !== null) break;
                    jnn(timing).elapsedTime = delay; if (JThrowable.pending !== null) break;
                    break;
                } if (JThrowable.pending !== null) break;
                if (forward) {
                    jnn(indexedAnimation).nextFrame(); if (JThrowable.pending !== null) break;
                } else {
                    jnn(indexedAnimation).previousFrame(); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                steps--;
            } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype<JException | null>(JThrowable.take());
            let commonStrings: CommonStrings | null = CommonStrings.getInstance(); if (JThrowable.pending !== null) return;
            this.logUtil!.put(commonStrings!.EXCEPTION, this, "animate", e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

