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
// package org.allbinary.input.motion.gesture.observer
// import org.allbinary.game.canvas.ABToGBUtil
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
// import org.allbinary.graphics.GPoint
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
// import org.allbinary.logic.communication.log.ForcedLogUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.util.event.AllBinaryEventObject
// import org.allbinary.math.RectangleCollisionUtil
// import org.allbinary.string.CommonStrings
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD

@global export class GDGameMotionGestureListener extends JObject implements MotionGestureEventListener {

    jclassName(): string {
        return "org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener";
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    rectangleCollisionUtil: RectangleCollisionUtil | null = null;
    gameLayerDraggedList: BasicArrayList | null = null;

    jfields_GDGameMotionGestureListener(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
    this.gameLayerDraggedList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    jinit_GDGameMotionGestureListener_0(): GDGameMotionGestureListener {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDGameMotionGestureListener();
        this.logUtil!.putF(this.commonStrings!.START, this, this.commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    onEvent(eventObject: AllBinaryEventObject | null): void {
        if (JThrowable.pending !== null) return;
        ForcedLogUtil.log(this.commonStrings!.NOT_IMPLEMENTED, this); if (JThrowable.pending !== null) return;
    }
    

    onUpMotionGestureEvent(ev: MotionGestureEvent | null): void {
        if (JThrowable.pending !== null) return;
        this.onMotionGestureEvent(ev); if (JThrowable.pending !== null) return;
    }
    

    onDownMotionGestureEvent(ev: MotionGestureEvent | null): void {
        if (JThrowable.pending !== null) return;
        this.onMotionGestureEvent(ev); if (JThrowable.pending !== null) return;
    }
    

    onLeftMotionGestureEvent(ev: MotionGestureEvent | null): void {
        if (JThrowable.pending !== null) return;
        this.onMotionGestureEvent(ev); if (JThrowable.pending !== null) return;
    }
    

    onRightMotionGestureEvent(ev: MotionGestureEvent | null): void {
        if (JThrowable.pending !== null) return;
        this.onMotionGestureEvent(ev); if (JThrowable.pending !== null) return;
    }
    

    onDiagonalDownRightMotionGestureEvent(ev: MotionGestureEvent | null): void {
        if (JThrowable.pending !== null) return;
        this.onMotionGestureEvent(ev); if (JThrowable.pending !== null) return;
    }
    

    onDiagonalDownLeftMotionGestureEvent(ev: MotionGestureEvent | null): void {
        if (JThrowable.pending !== null) return;
        this.onMotionGestureEvent(ev); if (JThrowable.pending !== null) return;
    }
    

    onDiagonalUpRightMotionGestureEvent(ev: MotionGestureEvent | null): void {
        if (JThrowable.pending !== null) return;
        this.onMotionGestureEvent(ev); if (JThrowable.pending !== null) return;
    }
    

    onDiagonalUpLeftMotionGestureEvent(ev: MotionGestureEvent | null): void {
        if (JThrowable.pending !== null) return;
        this.onMotionGestureEvent(ev); if (JThrowable.pending !== null) return;
    }
    

    onScrolledMotionGestureEvent(motionGestureEvent: MotionGestureEvent | null): void {
    }
    

    onPressedMotionGestureEvent(ev: MotionGestureEvent | null): void {
        if (JThrowable.pending !== null) return;
        let abToGBUtil: ABToGBUtil | null = ABToGBUtil.getInstance(); if (JThrowable.pending !== null) return;
        let allBinaryGameLayerManager: AllBinaryGameLayerManager | null = abToGBUtil!.allBinaryGameLayerManager;
        let point: GPoint | null = ev!.getCurrentPoint(); if (JThrowable.pending !== null) return;
        let size: i32 = allBinaryGameLayerManager!.getSize(); if (JThrowable.pending !== null) return;
        let draggableGameLayer: CollidableDestroyableDamageableLayer | null = null;
        for (let index: i32 = 0; index < size; index++) {
            if (!((allBinaryGameLayerManager!.getLayerAt(index) instanceof CollidableDestroyableDamageableLayer))) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            { const jt = changetype<CollidableDestroyableDamageableLayer | null>(allBinaryGameLayerManager!.getLayerAt(index)); if (JThrowable.pending !== null) return; draggableGameLayer = jt; }; if (JThrowable.pending !== null) return;
            if (this.gameLayerDraggedList!.size() == 0) { if (JThrowable.pending !== null) return;
                if (draggableGameLayer!.isDraggable) {
                    if (this.rectangleCollisionUtil!.isInside(draggableGameLayer!.getXP(), draggableGameLayer!.getYP(), draggableGameLayer!.getX2(), draggableGameLayer!.getY2(), point!.getX(), point!.getY())) { if (JThrowable.pending !== null) return;
                        draggableGameLayer!.isDropped = false;
                        draggableGameLayer!.isDragged = true;
                        this.gameLayerDraggedList!.add(draggableGameLayer); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    released(ev: MotionGestureEvent | null): void {
        if (JThrowable.pending !== null) return;
        do {
            let size: i32 = jnn(this.gameLayerDraggedList).size(); if (JThrowable.pending !== null) break;
            let draggableGameLayer: CollidableDestroyableDamageableLayer | null = null;
            for (let index: i32 = 0; index < size; index++) {
                { const jt = changetype<CollidableDestroyableDamageableLayer | null>(jnn(this.gameLayerDraggedList).get(index)); if (JThrowable.pending !== null) break; draggableGameLayer = jt; }; if (JThrowable.pending !== null) break;
                jnn(draggableGameLayer).isDragged = false; if (JThrowable.pending !== null) break;
                jnn(draggableGameLayer).isDropped = true; if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            jnn(this.gameLayerDraggedList).clear(); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype<JException | null>(JThrowable.take());
            let stringBuffer: StringMaker | null = new StringMaker().jinit_StringMaker_0(); if (JThrowable.pending !== null) return;
            stringBuffer!.append(this.commonStrings!.EXCEPTION_LABEL); if (JThrowable.pending !== null) return;
            stringBuffer!.append(jnp(StringUtil.getInstance()).toString1(ev!.getMotionGesture())); if (JThrowable.pending !== null) return;
            this.logUtil!.put(JObject.jtoString(stringBuffer), this, "release", e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    onMotionGestureEvent(ev: MotionGestureEvent | null): void {
        if (JThrowable.pending !== null) return;
        do {
            let motionGestureInput: MotionGestureInput | null = jnn(ev).getMotionGesture(); if (JThrowable.pending !== null) break;
            if (motionGestureInput == jnn(TouchMotionGestureFactory.getInstance()).PRESSED) { if (JThrowable.pending !== null) break;
                this.onPressedMotionGestureEvent(ev); if (JThrowable.pending !== null) break;
            } else { if (JThrowable.pending !== null) break; if (motionGestureInput == jnn(TouchMotionGestureFactory.getInstance()).RELEASED) { if (JThrowable.pending !== null) break;
                this.released(ev); if (JThrowable.pending !== null) break;
            } } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype<JException | null>(JThrowable.take());
            let stringBuffer: StringMaker | null = new StringMaker().jinit_StringMaker_0(); if (JThrowable.pending !== null) return;
            stringBuffer!.append(this.commonStrings!.EXCEPTION_LABEL); if (JThrowable.pending !== null) return;
            stringBuffer!.append(jnp(StringUtil.getInstance()).toString1(ev!.getMotionGesture())); if (JThrowable.pending !== null) return;
            this.logUtil!.put(JObject.jtoString(stringBuffer), this, "onMotionGestureEvent", e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

