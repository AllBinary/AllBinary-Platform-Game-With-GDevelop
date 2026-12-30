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

@global export class ScalableProcessor extends ScalableBaseProcessor {

    jclassName(): string {
        return "org.allbinary.game.layer.ScalableProcessor";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (ScalableProcessor.jclinitDone) return;
        const jsaved = JThrowable.take(); ScalableProcessor.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        ScalableProcessor.jclinitDone = true;
        ScalableProcessor.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: ScalableProcessor | null = null;
    static get instance(): ScalableProcessor | null {
        ScalableProcessor.jclinit();
        return ScalableProcessor.jv_instance;
    }
    static set instance(value: ScalableProcessor | null) {
        ScalableProcessor.jclinit();
        ScalableProcessor.jv_instance = value;
    }
    static jclinit_instance(): void {
        ScalableProcessor.jv_instance = new ScalableProcessor().jinit_ScalableProcessor_0();
    }

    jinit_ScalableProcessor_0(): ScalableProcessor {
        super.jinit_ScalableBaseProcessor_0();
        return this;
    }
    

    static getInstance(): ScalableProcessor | null {
        return ScalableProcessor.instance;
    }
    

    process(gameLayer: GDGameLayer | null, initIndexedAnimationInterface: IndexedAnimation | null): void {
        if (JThrowable.pending !== null) return;
        let gdObject: GDObject | null = gameLayer!.gdObject;
        initIndexedAnimationInterface!.setScale(gdObject!.scaleX, gdObject!.scaleY); if (JThrowable.pending !== null) return;
    }
}

