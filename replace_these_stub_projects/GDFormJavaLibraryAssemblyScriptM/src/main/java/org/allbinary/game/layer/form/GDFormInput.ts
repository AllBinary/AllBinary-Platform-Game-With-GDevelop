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
// package org.allbinary.game.layer.form
// import org.allbinary.game.input.KeyInterface
// import org.allbinary.game.input.event.DownGameKeyEventListenerInterface
// import org.allbinary.game.input.event.DownKeyEventListenerInterface
// import org.allbinary.game.input.event.GameKeyEvent
// import org.allbinary.game.input.event.GameKeyEventListenerInterface
// import org.allbinary.game.input.event.RawKeyEventListener
// import org.allbinary.game.input.event.UpGameKeyEventListenerInterface
// import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.logic.util.event.AllBinaryEventObject

@global export class GDFormInput extends JObject implements KeyInterface, DownGameKeyEventListenerInterface, BaseMotionGestureEventListener, RawKeyEventListener, DownKeyEventListenerInterface {

    jclassName(): string {
        return "org.allbinary.game.layer.form.GDFormInput";
    }

    jinit_GDFormInput_0(): GDFormInput {
        super.jinit_JObject_0();
        return this;
    }
    

    onEventRaw(keyCode: i32, deviceId: i32, repeated: bool): void {
    }
    

    onEvent(eventObject: AllBinaryEventObject | null): void {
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
    

    onMotionGestureEvent(motionGestureEvent: MotionGestureEvent | null): void {
    }
    

    onScrolledMotionGestureEvent(motionGestureEvent: MotionGestureEvent | null): void {
    }
    

    keyPressed(keyCode: i32): void {
    }
    

    keyReleased(keyCode: i32): void {
    }
    

    keyPressedByDevice(keyCode: i32, deviceId: i32): void {
    }
    

    keyReleasedByDevice(keyCode: i32, deviceId: i32): void {
    }
    

    reset(): void {
    }
}

