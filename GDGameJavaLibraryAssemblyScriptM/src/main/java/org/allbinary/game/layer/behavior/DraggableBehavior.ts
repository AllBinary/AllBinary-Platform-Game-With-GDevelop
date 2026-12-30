/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.layer.behavior
// import javax.microedition.lcdui.Graphics
// import org.allbinary.util.BasicArrayList

@global export class DraggableBehavior extends GDBehavior {

    jclassName(): string {
        return "org.allbinary.game.layer.behavior.DraggableBehavior";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (DraggableBehavior.jclinitDone) return;
        const jsaved = JThrowable.take(); DraggableBehavior.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        DraggableBehavior.jclinitDone = true;
        DraggableBehavior.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: DraggableBehavior | null = null;
    static get instance(): DraggableBehavior | null {
        DraggableBehavior.jclinit();
        return DraggableBehavior.jv_instance;
    }
    static set instance(value: DraggableBehavior | null) {
        DraggableBehavior.jclinit();
        DraggableBehavior.jv_instance = value;
    }
    static jclinit_instance(): void {
        DraggableBehavior.jv_instance = new DraggableBehavior().jinit_DraggableBehavior_0();
    }
    

    static getInstance(): DraggableBehavior | null {
        return DraggableBehavior.instance;
    }
    

    jinit_DraggableBehavior_0(): DraggableBehavior {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDBehavior_0();
        return this;
    }
    

    process(gameLayerList: BasicArrayList | null, index: i32, graphics: Graphics | null): bool {
        return false;
    }
}

