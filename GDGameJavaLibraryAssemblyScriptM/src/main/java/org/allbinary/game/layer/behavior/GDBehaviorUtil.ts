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
// package org.allbinary.game.layer.behavior

@global export class GDBehaviorUtil extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.behavior.GDBehaviorUtil";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDBehaviorUtil.jclinitDone) return;
        const jsaved = JThrowable.take(); GDBehaviorUtil.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDBehaviorUtil.jclinitDone = true;
        GDBehaviorUtil.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDBehaviorUtil | null = null;
    static get instance(): GDBehaviorUtil | null {
        GDBehaviorUtil.jclinit();
        return GDBehaviorUtil.jv_instance;
    }
    static set instance(value: GDBehaviorUtil | null) {
        GDBehaviorUtil.jclinit();
        GDBehaviorUtil.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDBehaviorUtil.jv_instance = new GDBehaviorUtil().jinit_GDBehaviorUtil_0();
    }
    PATHFINDING_BEHAVIOR_INDEX: i32 = 0;
    DRAGGABLE_BEHAVIOR_INDEX: i32 = 0;
    PHYSICS2_BEHAVIOR_INDEX: i32 = 0;
    TOPDOWNMOVEMENT_BEHAVIOR_INDEX: i32 = 0;
    SPRITEPROJECTION_BEHAVIOR_INDEX: i32 = 0;
    MAX: i32 = 0;

    jfields_GDBehaviorUtil(): void {
    this.PATHFINDING_BEHAVIOR_INDEX = 0;
    this.DRAGGABLE_BEHAVIOR_INDEX = 1;
    this.PHYSICS2_BEHAVIOR_INDEX = 2;
    this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX = this.PHYSICS2_BEHAVIOR_INDEX + 1;
    this.SPRITEPROJECTION_BEHAVIOR_INDEX = this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX + 1;
    this.MAX = this.SPRITEPROJECTION_BEHAVIOR_INDEX + 1;
    }

    jinit_GDBehaviorUtil_0(): GDBehaviorUtil {
        super.jinit_JObject_0();
        this.jfields_GDBehaviorUtil();
        return this;
    }
    

    static getInstance(): GDBehaviorUtil | null {
        return GDBehaviorUtil.instance;
    }
    

    getInstance1(index: i32): GDBehavior | null {
        if (JThrowable.pending !== null) return null;
        if (index == this.PATHFINDING_BEHAVIOR_INDEX) {
            return PathFindingBehavior.getInstance();
        } else if (index == this.DRAGGABLE_BEHAVIOR_INDEX) {
            return DraggableBehavior.getInstance();
        } else {
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return null; }
        } if (JThrowable.pending !== null) return null;
        return null;
    }
}

