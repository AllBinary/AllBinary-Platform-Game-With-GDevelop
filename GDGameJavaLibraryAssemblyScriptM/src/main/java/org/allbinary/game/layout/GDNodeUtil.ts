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
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD

@global export class GDNodeUtil extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layout.GDNodeUtil";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDNodeUtil.jclinitDone) return;
        const jsaved = JThrowable.take(); GDNodeUtil.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDNodeUtil.jclinitDone = true;
        GDNodeUtil.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDNodeUtil | null = null;
    static get instance(): GDNodeUtil | null {
        GDNodeUtil.jclinit();
        return GDNodeUtil.jv_instance;
    }
    static set instance(value: GDNodeUtil | null) {
        GDNodeUtil.jclinit();
        GDNodeUtil.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDNodeUtil.jv_instance = new GDNodeUtil().jinit_GDNodeUtil_0();
    }
    NULL_GDNODE: GDNode | null = null;
    gdNodesList: BasicArrayList | null = null;

    jfields_GDNodeUtil(): void {
    this.NULL_GDNODE = new GDNode().jinit_GDNode_1(JInteger.MIN_VALUE);
    this.gdNodesList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }

    jinit_GDNodeUtil_0(): GDNodeUtil {
        super.jinit_JObject_0();
        this.jfields_GDNodeUtil();
        return this;
    }
    

    static getInstance(): GDNodeUtil | null {
        return GDNodeUtil.instance;
    }
    

    getOrCreateInstance(index: i32): GDNodes | null {
        if (JThrowable.pending !== null) return null;
        while ((index > this.gdNodesList!.size() - 1) && JThrowable.pending === null) {
            this.gdNodesList!.add(new GDNodes().jinit_GDNodes_0()); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype<GDNodes | null>(this.gdNodesList!.get(index));
    }
}

