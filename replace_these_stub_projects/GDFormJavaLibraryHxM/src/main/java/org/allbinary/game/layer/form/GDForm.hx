// Generated Code Do Not Modify
package org.allbinary.game.layer.form;

import org.allbinary.game.input.event.DownKeyEventListenerInterface;
import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.game.input.event.RawKeyEventListener;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.util.event.AllBinaryEventObject;

class GDForm implements RawKeyEventListener implements DownKeyEventListenerInterface {
    public function new() {
    }

    public function onEventRaw(keyCode : Int, deviceId : Int, repeated : Bool) : Void {
    }

    public function submit() : Void {
    }

    public function open() : Void {
    }

    // throws Exception
    public function close() : Void {
    }

    public function onMotionGestureEvent(motionGestureEvent : MotionGestureEvent) : Void {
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

    public function onEvent(eventObject : AllBinaryEventObject) : Void {
    }

    public function append(gameLayerAsItem : GDGameLayer) : Int {
        return -1;
    }

    public function delete(itemNum : Int) : Void {
    }

    public function deleteAll() : Void {
    }

    public function get(itemNum : Int) : GDGameLayer {
        throw new jre.lang.JavaException();
    }

    public function getHeight() : Int {
        return -1;
    }

    public function getWidth() : Int {
        return -1;
    }

    public function insert(itemNum : Int, gameLayerAsItem : GDGameLayer) : Void {
    }

    public function set(itemNum : Int, gameLayerAsItem : GDGameLayer) : Void {
    }

    public function setItemStateListener(iListener : GDGameLayerItemStateListener) : Void {
    }

    public function size() : Int {
        return 0;
    }

    public function fireItemStateListener(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            this.fireItemStateListener_GDGameLayer(args[0]);
            return null;
        }
        if (args.length == 0) {
            this.fireItemStateListener_();
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: fireItemStateListener");
    }

    public function fireItemStateListener_GDGameLayer(gameLayerAsItem : GDGameLayer) : Void {
    }

    public function fireItemStateListener_() : Void {
    }

    public function hideNotify() : Void {
    }

    public function keyPressed(keyCode : Int) : Void {
    }

    public function keyReleased(keyCode : Int) : Void {
    }

    public function keyRepeated(keyCode : Int) : Void {
    }

    public function keyPressedByDevice(keyCode : Int, deviceId : Int) : Void {
    }

    public function keyReleasedByDevice(keyCode : Int, deviceId : Int) : Void {
    }

    public function showNotify() : Void {
    }

    public function traverse(keyCode : Int, top : Int, bottom : Int) : Int {
        return -1;
    }

    private function getTopVisibleIndex(top : Int) : Int {
        return -1;
    }

    private function getBottomVisibleIndex(bottom : Int) : Int {
        return -1;
    }

    private function getHeightToItem(itemIndex : Int) : Int {
        return -1;
    }

    public function reset() : Void {
    }

}

