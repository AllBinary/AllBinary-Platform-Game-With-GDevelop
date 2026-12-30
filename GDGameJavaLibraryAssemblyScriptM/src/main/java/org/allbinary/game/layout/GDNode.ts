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
// package org.allbinary.game.layout
// import org.allbinary.game.input.event.GameKeyEvent
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.logic.NullUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.string.CommonStrings
// import org.allbinary.thread.NullRunnable

@global export class GDNode extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layout.GDNode";
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    nodeStatsFactory: BaseGDNodeStats | null = null;
    currentRunnable: JRunnable | null = null;
    matchedForElse: bool = false;
    name: i32 = 0;

    jfields_GDNode(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.nodeStatsFactory = GDNodeStatsFactory.getInstance();
    this.currentRunnable = NullRunnable.getInstance();
    this.matchedForElse = false;
    
    }
    

    jinit_GDNode_1(name: i32): GDNode {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDNode();
        this.name = name;
        this.init(); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    init(): void {
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        { const jt = NullRunnable.getInstance(); if (JThrowable.pending !== null) return; this.currentRunnable = jt; }; if (JThrowable.pending !== null) return;
    }
    

    process(): bool {
        return true;
    }
    

    processExtensionParams(objecArray: StaticArray<Object | null> | null, intArray: StaticArray<i32> | null, longArray: StaticArray<i64> | null, floatArray: StaticArray<f32> | null): bool {
        return true;
    }
    

    processStats(): void {
        if (JThrowable.pending !== null) return;
        this.nodeStatsFactory!.push(2, this.name); if (JThrowable.pending !== null) return;
    }
    

    processStatsE(): void {
        if (JThrowable.pending !== null) return;
        this.nodeStatsFactory!.push(3, this.name); if (JThrowable.pending !== null) return;
    }
    

    processReleased_0(): bool {
        if (JThrowable.pending !== null) return false;
        this.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
        return true;
    }
    

    processReleasedStats_0(): void {
        if (JThrowable.pending !== null) return;
        this.nodeStatsFactory!.push(4, this.name); if (JThrowable.pending !== null) return;
    }
    

    processGameKey(gameKeyEvent: GameKeyEvent | null): bool {
        return false;
    }
    

    processReleased_1_GameKeyEvent(gameKeyEvent: GameKeyEvent | null): bool {
        return false;
    }
    

    processKeyAsInteger(keyAsInteger: JInteger | null): bool {
        return false;
    }
    

    processReleased_1_Integer(keyAsInteger: JInteger | null): bool {
        return false;
    }
    

    processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
        return false;
    }
    

    processScrolling(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
        return false;
    }
    

    processMotionStats(motionGestureEvent: MotionGestureEvent | null): void {
        if (JThrowable.pending !== null) return;
        this.nodeStatsFactory!.push(5, this.name); if (JThrowable.pending !== null) return;
    }
    

    processIndex(index: i32): bool {
        return false;
    }
    

    processIndexStats(index: i32): void {
        if (JThrowable.pending !== null) return;
        this.nodeStatsFactory!.push(6, this.name); if (JThrowable.pending !== null) return;
    }
    

    processEnd(): void {
    }
    

    processIndexEnd(index: i32, createIndex: i32): void {
    }
    

    processEndStats(): void {
        if (JThrowable.pending !== null) return;
        this.nodeStatsFactory!.push(7, this.name); if (JThrowable.pending !== null) return;
    }
    

    processCreate(): bool {
        if (JThrowable.pending !== null) return false;
        if (true) {
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return false; }
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    processCreateWithGDObject(gdObject: GDObject | null): bool {
        if (JThrowable.pending !== null) return false;
        if (true) {
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return false; }
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    processCreateByName(gdObject: GDObject | null, createString: string | null, createIndex: i32): bool {
        if (JThrowable.pending !== null) return false;
        if (true) {
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return false; }
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    processCreateGD(gameLayerArray: StaticArray<GDGameLayer | null> | null): bool {
        if (JThrowable.pending !== null) return false;
        if (true) {
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return false; }
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    processCreateStats(gdObject: GDObject | null): void {
        if (JThrowable.pending !== null) return;
        this.nodeStatsFactory!.push(10, this.name); if (JThrowable.pending !== null) return;
    }
    

    processReleasedStats_1(gdObject: GDObject | null): void {
        if (JThrowable.pending !== null) return;
        this.nodeStatsFactory!.push(11, this.name); if (JThrowable.pending !== null) return;
    }
    

    processGD(gameLayerArray: StaticArray<GDGameLayer | null> | null): bool {
        if (JThrowable.pending !== null) return false;
        this.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
        return false;
    }
    

    processGDStats(gameLayerArray: StaticArray<GDGameLayer | null> | null): void {
        if (JThrowable.pending !== null) return;
        this.nodeStatsFactory!.push(14, this.name); if (JThrowable.pending !== null) return;
    }
    

    processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
    }
    

    processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
    }
    

    processSub(): void {
        if (JThrowable.pending !== null) return;
        { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
    }
    

    processMotionSub(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): void {
        if (JThrowable.pending !== null) return;
        { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
    }
    

    processArraySub(gameLayerArray: StaticArray<GDGameLayer | null> | null): void {
        if (JThrowable.pending !== null) return;
        { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
    }
    

    processC(): bool {
        if (JThrowable.pending !== null) return false;
        { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return false; }
        return false;
    }
    

    getReturnValue(): Object | null {
        if (JThrowable.pending !== null) return null;
        return jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    

    getName(): i64 {
        return (<i64>(this.name));
    }
}

