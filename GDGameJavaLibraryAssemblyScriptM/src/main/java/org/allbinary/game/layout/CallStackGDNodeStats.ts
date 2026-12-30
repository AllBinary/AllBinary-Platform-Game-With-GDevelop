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
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.string.CommonSeps

@global export class CallStackGDNodeStats extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layout.CallStackGDNodeStats";
    }
    logUtil: LogUtil | null = null;
    SIZE: i32 = 0;
    callStack: StaticArray<StaticArray<i32> | null> | null = null;
    total: i32 = 0;

    jfields_CallStackGDNodeStats(): void {
    this.logUtil = LogUtil.getInstance();
    this.SIZE = 16;
    this.callStack = JArrays.new2<i32>(this.SIZE, 6000);
    this.total = 0;
    }

    jinit_CallStackGDNodeStats_0(): CallStackGDNodeStats {
        super.jinit_JObject_0();
        this.jfields_CallStackGDNodeStats();
        return this;
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        for (let index2: i32 = 0; index2 < this.SIZE; index2++) {
            for (let index: i32 = 0; index < this.total; index++) {
                JArrays.put(JArrays.get(this.callStack, index2), index, 0); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.total = 0;
    }
    

    push(index: i32, name: i32): void {
        if (JThrowable.pending !== null) return;
        JArrays.put(JArrays.get(this.callStack, index), this.total++, name); if (JThrowable.pending !== null) return;
    }
    

    log(stringBuilder: StringMaker | null, anyType: Object | null): void {
        if (JThrowable.pending !== null) return;
        let commonStrings: CommonStrings | null = CommonStrings.getInstance(); if (JThrowable.pending !== null) return;
        let commonSeps: CommonSeps | null = CommonSeps.getInstance(); if (JThrowable.pending !== null) return;
        stringBuilder!.delete_(0, stringBuilder!.length()); if (JThrowable.pending !== null) return;
        for (let index2: i32 = 0; index2 < this.total; index2++) {
            for (let index: i32 = 0; index < this.SIZE; index++) {
                if (JArrays.get(JArrays.get(this.callStack, index), index2) != 0) { if (JThrowable.pending !== null) return;
                    stringBuilder!.appendint(index2); if (JThrowable.pending !== null) return;
                    stringBuilder!.append(commonSeps!.COLON); if (JThrowable.pending !== null) return;
                    stringBuilder!.appendint(index); if (JThrowable.pending !== null) return;
                    stringBuilder!.append(commonSeps!.COLON); if (JThrowable.pending !== null) return;
                    stringBuilder!.appendint((<i32>(JArrays.get(JArrays.get(this.callStack, index), index2)))); if (JThrowable.pending !== null) return;
                    stringBuilder!.append(commonSeps!.SEMICOLON); if (JThrowable.pending !== null) return;
                    if (stringBuilder!.length() > 256) { if (JThrowable.pending !== null) return;
                        this.logUtil!.putF(JObject.jtoString(stringBuilder), anyType, commonStrings!.PROCESS); if (JThrowable.pending !== null) return;
                        stringBuilder!.delete_(0, stringBuilder!.length()); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (stringBuilder!.length() > 0) { if (JThrowable.pending !== null) return;
            this.logUtil!.putF(JObject.jtoString(stringBuilder), anyType, commonStrings!.PROCESS); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

