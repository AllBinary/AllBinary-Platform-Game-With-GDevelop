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
package org.allbinary.game.layer.form;

import org.allbinary.game.input.KeyInterface;
import org.allbinary.game.input.event.DownGameKeyEventListenerInterface;
import org.allbinary.game.input.event.DownKeyEventListenerInterface;
import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.game.input.event.GameKeyEventListenerInterface;
import org.allbinary.game.input.event.RawKeyEventListener;
import org.allbinary.game.input.event.UpGameKeyEventListenerInterface;
import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.util.event.AllBinaryEventObject;

class GDFormInput implements KeyInterface implements DownGameKeyEventListenerInterface implements BaseMotionGestureEventListener implements RawKeyEventListener implements DownKeyEventListenerInterface {
    public function onEventRaw(keyCode : Int, deviceId : Int, repeated : Bool) : Void {
    }

    public function onEvent(eventObject : AllBinaryEventObject) : Void {
    }

    public function onPressGameKeyEvent(gameKeyEvent : GameKeyEvent) : Void {
    }

    public function onDownGameKeyEvent(gameKeyEvent : GameKeyEvent) : Void {
    }

    // throws Exception
    public function onDownKeyEvent(keyInteger : GameKeyEvent) : Void {
    }

    // throws Exception
    public function onDownKey(keyInteger : Null<Int>) : Void {
    }

    public function onUpGameKeyEvent(gameKeyEvent : GameKeyEvent) : Void {
    }

    public function onMotionGestureEvent(motionGestureEvent : MotionGestureEvent) : Void {
    }

    public function onScrolledMotionGestureEvent(motionGestureEvent : MotionGestureEvent) : Void {
    }

    public function keyPressed(keyCode : Int) : Void {
    }

    public function keyReleased(keyCode : Int) : Void {
    }

    public function keyPressedByDevice(keyCode : Int, deviceId : Int) : Void {
    }

    public function keyReleasedByDevice(keyCode : Int, deviceId : Int) : Void {
    }

    public function reset() : Void {
    }

    public function new() {
    }
}

