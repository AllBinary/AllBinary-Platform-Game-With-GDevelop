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

@global export class ScalableBaseProcessor extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.ScalableBaseProcessor";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (ScalableBaseProcessor.jclinitDone) return;
        const jsaved = JThrowable.take(); ScalableBaseProcessor.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        ScalableBaseProcessor.jclinitDone = true;
        ScalableBaseProcessor.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: ScalableBaseProcessor | null = null;
    static get instance(): ScalableBaseProcessor | null {
        ScalableBaseProcessor.jclinit();
        return ScalableBaseProcessor.jv_instance;
    }
    static set instance(value: ScalableBaseProcessor | null) {
        ScalableBaseProcessor.jclinit();
        ScalableBaseProcessor.jv_instance = value;
    }
    static jclinit_instance(): void {
        ScalableBaseProcessor.jv_instance = new ScalableBaseProcessor().jinit_ScalableBaseProcessor_0();
    }

    jinit_ScalableBaseProcessor_0(): ScalableBaseProcessor {
        super.jinit_JObject_0();
        return this;
    }
    

    static getInstance(): ScalableBaseProcessor | null {
        return ScalableBaseProcessor.instance;
    }
    

    process(gameLayer: GDGameLayer | null, initIndexedAnimationInterface: IndexedAnimation | null): void {
    }
}

