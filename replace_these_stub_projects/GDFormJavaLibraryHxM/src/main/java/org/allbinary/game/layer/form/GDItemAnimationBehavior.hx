// Generated Code Do Not Modify
package org.allbinary.game.layer.form;

import org.allbinary.game.input.GameKey;
import org.allbinary.game.input.GameKeyFactory;
import org.allbinary.game.layer.GDAnimationBehaviorBase;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;

class GDItemAnimationBehavior extends GDAnimationBehaviorBase {
    public final gameKeyFactory : GameKeyFactory;
    public var hasFocusField : Bool = false;
    public function select(gameKey : GameKey, keyCode : Int) : Int {
        return 0;
    }

    public function onMotionGestureEvent(motionGestureEvent : MotionGestureEvent) : Void {
    }

    public function keyPressed(keyCode : Int) : Void {
    }

    public function isFocusable() : Bool {
        return true;
    }

    public override function setFocus(hasFocus : Bool) : Void {
        this.hasFocusField = hasFocus;
    }

    public override function hasFocus() : Bool {
        return this.hasFocusField;
    }

    public function traverse(gameKeyCode : Int, top : Int, bottom : Int, action : Bool) : Int {
        return 0;
    }

    public function new() {
        super();
        this.gameKeyFactory = GameKeyFactory.getInstance();
    }
}

