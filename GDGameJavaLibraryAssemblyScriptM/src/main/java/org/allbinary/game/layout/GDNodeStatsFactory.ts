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
// package org.allbinary.game.layout
// import org.allbinary.logic.string.StringMaker

@global export class GDNodeStatsFactory extends BaseGDNodeStats {

    jclassName(): string {
        return "org.allbinary.game.layout.GDNodeStatsFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDNodeStatsFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GDNodeStatsFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDNodeStatsFactory.jclinitDone = true;
        GDNodeStatsFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: BaseGDNodeStats | null = null;
    static get instance(): BaseGDNodeStats | null {
        GDNodeStatsFactory.jclinit();
        return GDNodeStatsFactory.jv_instance;
    }
    static set instance(value: BaseGDNodeStats | null) {
        GDNodeStatsFactory.jclinit();
        GDNodeStatsFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDNodeStatsFactory.jv_instance = new BaseGDNodeStats().jinit_BaseGDNodeStats_0();
    }
    callCountGDNodeStats: CallCountGDNodeStats | null = null;
    callStackGDNodeStats: CallStackGDNodeStats | null = null;

    jfields_GDNodeStatsFactory(): void {
    this.callCountGDNodeStats = new CallCountGDNodeStats().jinit_CallCountGDNodeStats_0();
    this.callStackGDNodeStats = new CallStackGDNodeStats().jinit_CallStackGDNodeStats_0();
    }

    jinit_GDNodeStatsFactory_0(): GDNodeStatsFactory {
        super.jinit_BaseGDNodeStats_0();
        this.jfields_GDNodeStatsFactory();
        return this;
    }
    

    static getInstance(): BaseGDNodeStats | null {
        return GDNodeStatsFactory.instance;
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        this.callCountGDNodeStats!.reset(); if (JThrowable.pending !== null) return;
        this.callStackGDNodeStats!.reset(); if (JThrowable.pending !== null) return;
    }
    

    push(index: i32, name: i32): void {
        if (JThrowable.pending !== null) return;
        this.callCountGDNodeStats!.push(index, name); if (JThrowable.pending !== null) return;
        this.callStackGDNodeStats!.push(index, name); if (JThrowable.pending !== null) return;
    }
    

    log(stringBuilder: StringMaker | null, anyType: Object | null): void {
        if (JThrowable.pending !== null) return;
        this.callCountGDNodeStats!.log(stringBuilder); if (JThrowable.pending !== null) return;
        this.callStackGDNodeStats!.log(stringBuilder, anyType); if (JThrowable.pending !== null) return;
    }
}

