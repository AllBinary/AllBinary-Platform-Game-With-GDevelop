// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import org.allbinary.game.layer.GDGameLayer

// Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 
@global export class GDObjectSpawner extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDObjectSpawner";
    }
    children: JArrayList | null = null;
    maximum: i32 = 0;
    offsetX: i32 = 0;
    offsetY: i32 = 0;
    last: i64 = 0;
    full: bool = false;
    unlimited: bool = false;
    capacity_f: i32 = 0;
    period_f: f64 = 0.0;
    spawned: bool = false;

    jfields_GDObjectSpawner(): void {
    this.children = new JArrayList().jinit_JArrayList_0();
    this.maximum = 0;
    this.offsetX = 0;
    this.offsetY = 0;
    this.last = 0;
    this.full = false;
    this.unlimited = false;
    this.capacity_f = 0;
    this.period_f = 0.0;
    this.spawned = false;
    }

    jinit_GDObjectSpawner_0(): GDObjectSpawner {
        super.jinit_JObject_0();
        this.jfields_GDObjectSpawner();
        return this;
    }
    

    configure(period: f64, capacity: i32, maximum: i32, offsetX: i32, offsetY: i32, unlimited: bool): void {
        if (JThrowable.pending !== null) return;
        this.period_f = period;
        this.capacity_f = capacity;
        this.maximum = maximum;
        this.offsetX = offsetX;
        this.offsetY = offsetY;
        this.unlimited = unlimited;
    }
    

    capacity(): i32 {
        return this.capacity_f;
    }
    

    period(): f64 {
        return this.period_f;
    }
    

    active(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.children!.size();
    }
    

    spawn(state: GDInstructionState | null, owner: GDGameLayer | null, target: GDExtensionObjectList | null): void {
        if (JThrowable.pending !== null) return;
        this.spawned = false;
        let now: i64 = state!.sceneTime(); if (JThrowable.pending !== null) return;
        for (let i: i32 = this.children!.size() - 1; (i >= 0) && JThrowable.pending === null; i--) {
            let child: GDGameLayer | null = changetype<GDGameLayer | null>(this.children!.get(i)); if (JThrowable.pending !== null) return;
            if (child!.isDestroyed() || !target!.instances!.contains(child)) { if (JThrowable.pending !== null) return;
                this.children!.remove1(i); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.maximum > 0 && this.children!.size() >= this.maximum) { if (JThrowable.pending !== null) return;
            this.full = true;
            return;
        } if (JThrowable.pending !== null) return;
        if (this.full || now < this.last) {
            this.last = now;
            this.full = false;
        }
        if ((!this.unlimited && this.capacity_f <= 0) || (<f64>(now - this.last)) <= 1000.0 * this.period_f) {
            return;
        }
        let child: GDGameLayer | null = target!.create(state, owner!.gdObject!.BoundingBoxCenterX() + this.offsetX, owner!.gdObject!.BoundingBoxCenterY() + this.offsetY, owner!.gdObject!.gdLayerName); if (JThrowable.pending !== null) return;
        child!.linkedGDGameLayerList!.add(owner); if (JThrowable.pending !== null) return;
        owner!.linkedGDGameLayerList!.add(child); if (JThrowable.pending !== null) return;
        this.children!.add1(child); if (JThrowable.pending !== null) return;
        if (!this.unlimited) {
            this.capacity_f--;
        }
        this.last = now;
        this.spawned = true;
    }
}

