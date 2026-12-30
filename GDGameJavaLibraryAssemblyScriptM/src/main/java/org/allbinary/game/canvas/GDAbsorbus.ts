// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDObject

// Native implementation of the supplied Absorbus event functions. 
@global export class GDAbsorbus extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDAbsorbus";
    }
    static readonly REFERENCE_DIAMETER: f32 = (<f32>124.0);
    

    jinit_GDAbsorbus_0(): GDAbsorbus {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        return this;
    }
    

    static selected(candidates: JArrayList | null, picked: StaticArray<GDGameLayer | null> | null, slot: i32, newest: bool): GDGameLayer | null {
        if (JThrowable.pending !== null) return null;
        if (slot >= 0 && slot < picked!.length && candidates!.contains(JArrays.get(picked, slot))) { if (JThrowable.pending !== null) return null;
            return JArrays.get(picked, slot);
        } if (JThrowable.pending !== null) return null;
        const jiterable_1 = picked;
        for (let jindex_1: i32 = 0; jindex_1 < jiterable_1!.length; jindex_1++) {
            let candidate: GDGameLayer | null = jiterable_1![jindex_1];
            if (candidate != null && candidates!.contains(candidate)) { if (JThrowable.pending !== null) return null;
                return candidate;
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return candidates!.get((newest ? candidates!.size() - 1 : 0));
    }
    

    static execute(data: GDInstruction | null, action: string | null, picked: StaticArray<GDGameLayer | null> | null, sourceSlot: i32, targetSlot: i32): bool {
        if (JThrowable.pending !== null) return false;
        let place: bool = JString.equals1(action, "Absorbus::PlaceImage"); if (JThrowable.pending !== null) return false;
        let remove: bool = JString.equals1(action, "Absorbus::RemoveWithImage"); if (JThrowable.pending !== null) return false;
        let sources: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
        let targets: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
        data!.collect(data!.p(1), sources); if (JThrowable.pending !== null) return false;
        data!.collect(data!.p((place || remove ? 2 : 3)), targets); if (JThrowable.pending !== null) return false;
        if (sources!.isEmpty() || targets!.isEmpty()) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        let first: GDGameLayer | null = GDAbsorbus.selected(sources, picked, sourceSlot, place); if (JThrowable.pending !== null) return false;
        if (first!.isDestroyed()) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        if (remove) {
            let attached: bool = false;
            const jiterable_2 = targets;
            const jiterator_2 = jiterable_2!.iterator()!;
            while (jiterator_2.hasNext()) {
                let image: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_2.next());
                if (!image!.isDestroyed() && data!.state!.attached(image, first)) { if (JThrowable.pending !== null) return false;
                    image!.setDestroyed(true); if (JThrowable.pending !== null) return false;
                    attached = true;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            if (attached) {
                first!.setDestroyed(true); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return attached;
        } if (JThrowable.pending !== null) return false;
        let second: GDGameLayer | null = GDAbsorbus.selected(targets, picked, targetSlot, place); if (JThrowable.pending !== null) return false;
        if (second == first || second!.isDestroyed()) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        if (place) {
            let scale: f32 = (<f32>(first!.gdObject!.width)) / GDAbsorbus.REFERENCE_DIAMETER; if (JThrowable.pending !== null) return false;
            second!.gdObject!.scaleX = scale;
            second!.gdObject!.scaleY = scale;
            second!.setScalable(); if (JThrowable.pending !== null) return false;
            GDAbsorbus.center(second, first!.gdObject!.CenterX(), first!.gdObject!.CenterY()); if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        let physics: GDPhysicsWorld | null = data!.state!.physics(); if (JThrowable.pending !== null) return false;
        if (!physics!.ready()) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        let dx: f64 = (<f64>(second!.gdObject!.CenterX() - first!.gdObject!.CenterX())); if (JThrowable.pending !== null) return false;
        let dy: f64 = (<f64>(second!.gdObject!.CenterY() - first!.gdObject!.CenterY())); if (JThrowable.pending !== null) return false;
        let vx: f64 = physics!.velocity_2(first, true); if (JThrowable.pending !== null) return false;
        let vy: f64 = physics!.velocity_2(first, false); if (JThrowable.pending !== null) return false;
        let otherX: f64 = physics!.velocity_2(second, true); if (JThrowable.pending !== null) return false;
        let otherY: f64 = physics!.velocity_2(second, false); if (JThrowable.pending !== null) return false;
        if (JString.equals1(action, "Absorbus::AreGoingNearer")) { if (JThrowable.pending !== null) return false;
            return dx * (vx - otherX) + dy * (vy - otherY) > 0.0;
        } if (JThrowable.pending !== null) return false;
        let diameter: f64 = first!.gdObject!.width;
        let other: f64 = second!.gdObject!.width;
        let reduced: f64 = JMath.max(0, 2.0 * JMath.hypot(dx, dy) - diameter); if (JThrowable.pending !== null) return false;
        if (reduced >= other || diameter <= 0.0) {
            return false;
        }
        let original: f64 = diameter * diameter;
        let transferred: f64 = other * other - reduced * reduced;
        let total: f64 = original + transferred;
        GDAbsorbus.resize(physics, first, (<i32>(JMath.round(JMath.sqrt(total))))); if (JThrowable.pending !== null) return false;
        GDAbsorbus.resize(physics, second, (<i32>(JMath.round(reduced)))); if (JThrowable.pending !== null) return false;
        physics!.velocity_3(first, (vx * original + otherX * transferred) / total, (vy * original + otherY * transferred) / total); if (JThrowable.pending !== null) return false;
        return true;
    }
    

    static center(layer: GDGameLayer | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        layer!.setPosition(layer!.getXP() + x - layer!.gdObject!.CenterX(), layer!.getYP() + y - layer!.gdObject!.CenterY(), layer!.getZP()); if (JThrowable.pending !== null) return;
        layer!.updateGDObject(0); if (JThrowable.pending !== null) return;
    }
    

    static resize(physics: GDPhysicsWorld | null, layer: GDGameLayer | null, size: i32): void {
        if (JThrowable.pending !== null) return;
        let anyType: GDObject | null = layer!.gdObject;
        let x: i32 = anyType!.CenterX(); if (JThrowable.pending !== null) return;
        let y: i32 = anyType!.CenterY(); if (JThrowable.pending !== null) return;
        { const jo = anyType; const jl = jo!.scaleX; const jt = (<f32>(size)) / JMath.max(1, anyType!.width); if (JThrowable.pending !== null) return; jo!.scaleX = jl * jt; }; if (JThrowable.pending !== null) return;
        { const jo = anyType; const jl = jo!.scaleY; const jt = (<f32>(size)) / JMath.max(1, anyType!.height); if (JThrowable.pending !== null) return; jo!.scaleY = jl * jt; }; if (JThrowable.pending !== null) return;
        anyType!.updateSize(size, size); if (JThrowable.pending !== null) return;
        layer!.updateSize(); if (JThrowable.pending !== null) return;
        layer!.setScalable(); if (JThrowable.pending !== null) return;
        GDAbsorbus.center(layer, x, y); if (JThrowable.pending !== null) return;
        physics!.resizeCircle(layer, size); if (JThrowable.pending !== null) return;
    }
}

