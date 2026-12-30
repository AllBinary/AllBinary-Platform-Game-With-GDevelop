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
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.string.CommonStrings
// import org.allbinary.thread.NullRunnable
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD

@global export class GDNodes extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layout.GDNodes";
    }
    runnableList: BasicArrayList | null = null;

    jfields_GDNodes(): void {
    this.runnableList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }

    jinit_GDNodes_0(): GDNodes {
        super.jinit_JObject_0();
        this.jfields_GDNodes();
        return this;
    }
    

    process(): void {
        if (JThrowable.pending !== null) return;
        let gdNode: GDNode | null = null;
        let size2: i32 = this.runnableList!.size(); if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index < size2; index++) {
            { const jt = changetype<GDNode | null>(this.runnableList!.get(index)); if (JThrowable.pending !== null) return; gdNode = jt; }; if (JThrowable.pending !== null) return;
            gdNode!.currentRunnable!.run(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    clear(): void {
        if (JThrowable.pending !== null) return;
        let gdNode: GDNode | null = null;
        let size2: i32 = this.runnableList!.size(); if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index < size2; index++) {
            { const jt = changetype<GDNode | null>(this.runnableList!.get(index)); if (JThrowable.pending !== null) return; gdNode = jt; }; if (JThrowable.pending !== null) return;
            { const jo = gdNode; const jt = NullRunnable.getInstance(); if (JThrowable.pending !== null) return; jo!.currentRunnable = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

