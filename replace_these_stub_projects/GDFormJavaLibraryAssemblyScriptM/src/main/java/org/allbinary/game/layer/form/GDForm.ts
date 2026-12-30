// Generated Code Do Not Modify
// package org.allbinary.game.layer.form
// import org.allbinary.game.input.event.DownKeyEventListenerInterface
// import org.allbinary.game.input.event.GameKeyEvent
// import org.allbinary.game.input.event.RawKeyEventListener
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.logic.util.event.AllBinaryEventObject

@global export class GDForm extends JObject implements RawKeyEventListener, DownKeyEventListenerInterface {

    jclassName(): string {
        return "org.allbinary.game.layer.form.GDForm";
    }
    

    jinit_GDForm_0(): GDForm {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        return this;
    }
    

    onEventRaw(keyCode: i32, deviceId: i32, repeated: bool): void {
    }
    

    submit(): void {
    }
    

    open(): void {
    }
    

    close(): void {
    }
    

    onMotionGestureEvent(motionGestureEvent: MotionGestureEvent | null): void {
    }
    

    onPressGameKeyEvent(gameKeyEvent: GameKeyEvent | null): void {
    }
    

    onDownGameKeyEvent(gameKeyEvent: GameKeyEvent | null): void {
    }
    

    onDownKeyEvent(keyInteger: GameKeyEvent | null): void {
    }
    

    onDownKey(keyInteger: JInteger | null): void {
    }
    

    onUpGameKeyEvent(gameKeyEvent: GameKeyEvent | null): void {
    }
    

    onEvent(eventObject: AllBinaryEventObject | null): void {
    }
    

    append(gameLayerAsItem: GDGameLayer | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return -1;
    }
    

    delete_(itemNum: i32): void {
    }
    

    deleteAll(): void {
    }
    

    get(itemNum: i32): GDGameLayer | null {
        if (JThrowable.pending !== null) return null;
        { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return null; }
        return null;
    }
    

    getHeight(): i32 {
        if (JThrowable.pending !== null) return 0;
        return -1;
    }
    

    getWidth(): i32 {
        if (JThrowable.pending !== null) return 0;
        return -1;
    }
    

    insert(itemNum: i32, gameLayerAsItem: GDGameLayer | null): void {
    }
    

    set(itemNum: i32, gameLayerAsItem: GDGameLayer | null): void {
    }
    

    setItemStateListener(iListener: GDGameLayerItemStateListener | null): void {
    }
    

    size(): i32 {
        return 0;
    }
    

    fireItemStateListener_1(gameLayerAsItem: GDGameLayer | null): void {
    }
    

    fireItemStateListener_0(): void {
    }
    

    hideNotify(): void {
    }
    

    keyPressed(keyCode: i32): void {
    }
    

    keyReleased(keyCode: i32): void {
    }
    

    keyRepeated(keyCode: i32): void {
    }
    

    keyPressedByDevice(keyCode: i32, deviceId: i32): void {
    }
    

    keyReleasedByDevice(keyCode: i32, deviceId: i32): void {
    }
    

    showNotify(): void {
    }
    

    traverse(keyCode: i32, top: i32, bottom: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return -1;
    }
    

    getTopVisibleIndex(top: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return -1;
    }
    

    getBottomVisibleIndex(bottom: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return -1;
    }
    

    getHeightToItem(itemIndex: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return -1;
    }
    

    reset(): void {
    }
}

