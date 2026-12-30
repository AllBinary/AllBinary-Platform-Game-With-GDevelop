// Generated Code Do Not Modify
package org.allbinary.game.layer;

import jre.util.ArrayList;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;

@:allow(org.allbinary.game.layer) class GDAbilityBar_Slot {
    public var id : String = "";
    public var name : String = "";
    public var key : String = "";
    public var icon : Int = 0;
    public var interval : haxe.Int64 = haxe.Int64.ofInt(0);
    public var deadline : haxe.Int64 = haxe.Int64.ofInt(0);
    public var maximum : Int = 0;
    public var charges : Int = 0;
    public var locked : Bool = false;
    public var highlighted : Bool = false;
    public var triggered : Bool = false;
    public var held : Bool = false;
    public function reset() : Void {
        this.deadline = 0;
        this.charges = this.maximum;
    }

    public function advance(now : haxe.Int64) : Void {
        this.triggered = false;
        if (this.deadline == 0 || this.deadline > now) {
            return;
        }
        if (this.maximum > 0 && this.charges < this.maximum) {
            this.charges++;
        }
        this.deadline = (this.charges < this.maximum ? now + this.interval : 0);
    }

    public function trigger(now : haxe.Int64) : Void {
        if (this.locked || this.triggered || ((this.maximum == 0 ? this.deadline > now : this.charges == 0))) {
            return;
        }
        if (this.maximum > 0) {
            this.charges--;
        }
        if (this.interval > 0 && this.deadline == 0) {
            this.deadline = now + this.interval;
        }
        this.triggered = true;
    }

    public function new() {
    }
}

