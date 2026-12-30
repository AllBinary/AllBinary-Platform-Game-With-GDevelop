// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import org.allbinary.game.layer.GDGameLayer;
using StringTools;
using jre.lang.JavaStringMethods;

// Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 
class GDObjectSpawner {
    private final children : ArrayList<GDGameLayer> = new ArrayList();
    private var maximum : Int = 0;
    private var offsetX : Int = 0;
    private var offsetY : Int = 0;
    private var last : haxe.Int64 = haxe.Int64.ofInt(0);
    private var full : Bool = false;
    private var unlimited : Bool = false;
    public var capacityField : Int = 0;
    public var periodField : Float = 0.0;
    public var spawned : Bool = false;
    public function configure(period : Float, capacity : Int, maximum : Int, offsetX : Int, offsetY : Int, unlimited : Bool) : Void {
        this.periodField = period;
        this.capacityField = capacity;
        this.maximum = maximum;
        this.offsetX = offsetX;
        this.offsetY = offsetY;
        this.unlimited = unlimited;
    }

    public function capacity() : Int {
        return this.capacityField;
    }

    public function period() : Float {
        return this.periodField;
    }

    public function active() : Int {
        return this.children.size();
    }

    // throws Exception
    public function spawn(state : GDInstructionState, owner : GDGameLayer, target : GDExtensionObjectList) : Void {
        this.spawned = false;
        final now : haxe.Int64 = state.sceneTime();
        {
            var i : Int = this.children.size() - 1;
            while (i >= 0) {
            final child : GDGameLayer = this.children.get(i);
            if (child.isDestroyed() || !target.instances.contains(child)) {
                this.children.remove(i);
            }
                i--;
            }
        }
        if (this.maximum > 0 && this.children.size() >= this.maximum) {
            this.full = true;
            return;
        }
        if (this.full || now < this.last) {
            this.last = now;
            this.full = false;
        }
        if ((!this.unlimited && this.capacityField <= 0) || jre.lang.JavaNumber.toFloat(now - this.last) <= 1000.0 * this.periodField) {
            return;
        }
        final child : GDGameLayer = target.create(state, owner.gdObject.BoundingBoxCenterX() + this.offsetX, owner.gdObject.BoundingBoxCenterY() + this.offsetY, owner.gdObject.gdLayerName);
        child.linkedGDGameLayerList.add(owner);
        owner.linkedGDGameLayerList.add(child);
        this.children.add(child);
        if (!this.unlimited) {
            this.capacityField--;
        }
        this.last = now;
        this.spawned = true;
    }

    public function new() {
    }
}

