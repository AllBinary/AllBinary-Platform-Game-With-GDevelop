/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.input.motion.gesture.observer
// import org.allbinary.logic.util.event.AllBinaryEventObject

@global export class GDMotionGestureEventListener extends JObject implements BaseMotionGestureEventListener {

    jclassName(): string {
        return "org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDMotionGestureEventListener.jclinitDone) return;
        const jsaved = JThrowable.take(); GDMotionGestureEventListener.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDMotionGestureEventListener.jclinitDone = true;
        GDMotionGestureEventListener.jclinit_NULL_GD_MOTION_GESTURE_EVENT_LISTENER(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_NULL_GD_MOTION_GESTURE_EVENT_LISTENER: GDMotionGestureEventListener | null = null;
    static get NULL_GD_MOTION_GESTURE_EVENT_LISTENER(): GDMotionGestureEventListener | null {
        GDMotionGestureEventListener.jclinit();
        return GDMotionGestureEventListener.jv_NULL_GD_MOTION_GESTURE_EVENT_LISTENER;
    }
    static set NULL_GD_MOTION_GESTURE_EVENT_LISTENER(value: GDMotionGestureEventListener | null) {
        GDMotionGestureEventListener.jclinit();
        GDMotionGestureEventListener.jv_NULL_GD_MOTION_GESTURE_EVENT_LISTENER = value;
    }
    static jclinit_NULL_GD_MOTION_GESTURE_EVENT_LISTENER(): void {
        GDMotionGestureEventListener.jv_NULL_GD_MOTION_GESTURE_EVENT_LISTENER = new GDMotionGestureEventListener().jinit_GDMotionGestureEventListener_0();
    }
    initialized: bool = false;

    jfields_GDMotionGestureEventListener(): void {
    this.initialized = false;
    }

    jinit_GDMotionGestureEventListener_0(): GDMotionGestureEventListener {
        super.jinit_JObject_0();
        this.jfields_GDMotionGestureEventListener();
        return this;
    }
    

    onEvent(eventObject: AllBinaryEventObject | null): void {
    }
    

    onMotionGestureEvent(motionGestureEvent: MotionGestureEvent | null): void {
    }
    

    onScrolledMotionGestureEvent(motionGestureEvent: MotionGestureEvent | null): void {
    }
}

