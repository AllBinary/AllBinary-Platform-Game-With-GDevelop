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
// package org.allbinary.game.layer.special
// import org.allbinary.game.layer.CollidableCompositeLayer

@global export class TempGameLayerUtil extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.special.TempGameLayerUtil";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (TempGameLayerUtil.jclinitDone) return;
        const jsaved = JThrowable.take(); TempGameLayerUtil.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        TempGameLayerUtil.jclinitDone = true;
        TempGameLayerUtil.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: TempGameLayerUtil | null = null;
    static get instance(): TempGameLayerUtil | null {
        TempGameLayerUtil.jclinit();
        return TempGameLayerUtil.jv_instance;
    }
    static set instance(value: TempGameLayerUtil | null) {
        TempGameLayerUtil.jclinit();
        TempGameLayerUtil.jv_instance = value;
    }
    static jclinit_instance(): void {
        TempGameLayerUtil.jv_instance = new TempGameLayerUtil().jinit_TempGameLayerUtil_0();
    }
    gameLayerArray: StaticArray<CollidableCompositeLayer | null> | null = null;

    jfields_TempGameLayerUtil(): void {
    this.gameLayerArray = new StaticArray<CollidableCompositeLayer | null>(5);
    }

    jinit_TempGameLayerUtil_0(): TempGameLayerUtil {
        super.jinit_JObject_0();
        this.jfields_TempGameLayerUtil();
        return this;
    }
    

    static getInstance(): TempGameLayerUtil | null {
        return TempGameLayerUtil.instance;
    }
    

    clear(): void {
        if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index < 5; index++) {
            JArrays.put(this.gameLayerArray, index, null); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    clear2(): void {
        if (JThrowable.pending !== null) return;
        this.clear(); if (JThrowable.pending !== null) return;
    }
}

