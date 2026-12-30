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

@global export class CallCountGDNodeStats extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layout.CallCountGDNodeStats";
    }
    logUtil: LogUtil | null = null;
    TOTAL_CALLS: string | null = null;
    SIZE: i32 = 0;
    totalCalls: StaticArray<StaticArray<i64> | null> | null = null;

    jfields_CallCountGDNodeStats(): void {
    this.logUtil = LogUtil.getInstance();
    this.TOTAL_CALLS = "total calls: ";
    this.SIZE = 16;
    this.totalCalls = JArrays.new2<i64>(this.SIZE, 15000);
    }

    jinit_CallCountGDNodeStats_0(): CallCountGDNodeStats {
        super.jinit_JObject_0();
        this.jfields_CallCountGDNodeStats();
        return this;
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        for (let index2: i32 = 0; index2 < this.SIZE; index2++) {
            for (let index: i32 = 0; index < 15000; index++) {
                JArrays.put(JArrays.get(this.totalCalls, index2), index, 0); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    push(index: i32, name: i32): void {
        if (JThrowable.pending !== null) return;
        JArrays.at(JArrays.get(this.totalCalls, index), name)[JArrays.ci]++; if (JThrowable.pending !== null) return;
    }
    

    log(stringBuilder: StringMaker | null): void {
        if (JThrowable.pending !== null) return;
        let commonStrings: CommonStrings | null = CommonStrings.getInstance(); if (JThrowable.pending !== null) return;
        let commonSeps: CommonSeps | null = CommonSeps.getInstance(); if (JThrowable.pending !== null) return;
        stringBuilder!.delete_(0, stringBuilder!.length()); if (JThrowable.pending !== null) return;
        stringBuilder!.append(this.TOTAL_CALLS); if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index < this.SIZE; index++) {
            for (let index2: i32 = 0; index2 < 15000; index2++) {
                if (JArrays.get(JArrays.get(this.totalCalls, index), index2) > 20) { if (JThrowable.pending !== null) return;
                    stringBuilder!.appendint(index); if (JThrowable.pending !== null) return;
                    stringBuilder!.append(commonSeps!.COLON); if (JThrowable.pending !== null) return;
                    stringBuilder!.appendint(index2); if (JThrowable.pending !== null) return;
                    stringBuilder!.append(commonSeps!.COLON); if (JThrowable.pending !== null) return;
                    stringBuilder!.appendlong((<i64>(JArrays.get(JArrays.get(this.totalCalls, index), index2)))); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        stringBuilder!.append(commonSeps!.NEW_LINE); if (JThrowable.pending !== null) return;
        if (stringBuilder!.length() > JString.length0(this.TOTAL_CALLS) + 1) { if (JThrowable.pending !== null) return;
            this.logUtil!.putF(JObject.jtoString(stringBuilder), this, commonStrings!.PROCESS); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

