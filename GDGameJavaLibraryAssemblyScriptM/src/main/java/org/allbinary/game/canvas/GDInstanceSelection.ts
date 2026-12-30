// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import java.util.IdentityHashMap
// import java.util.Random
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDObject

// Picks are scoped by the generated condition/action IDs, including parent event picks. 
@global export class GDInstanceSelection extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDInstanceSelection";
    }
    members: IdentityHashMap | null = null;

    jfields_GDInstanceSelection(): void {
    this.members = new IdentityHashMap().jinit_IdentityHashMap_0();
    }

    jinit_GDInstanceSelection_0(): GDInstanceSelection {
        super.jinit_JObject_0();
        this.jfields_GDInstanceSelection();
        return this;
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        this.members!.clear(); if (JThrowable.pending !== null) return;
    }
    

    include(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        this.members!.put(layer, true); if (JThrowable.pending !== null) return;
    }
    

    includes(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return JObject.jequals(true, this.members!.get(layer));
    }
    

    consider(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        if (!this.members!.containsKey(layer)) { if (JThrowable.pending !== null) return;
            this.members!.put(layer, false); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    restrict(layers: JArrayList | null): void {
        if (JThrowable.pending !== null) return;
        for (let i: i32 = layers!.size() - 1; (i >= 0) && JThrowable.pending === null; i--) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(layers!.get(i)); if (JThrowable.pending !== null) return;
            if (JObject.jequals(false, this.members!.get(layer))) { if (JThrowable.pending !== null) return;
                layers!.remove1(i); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    choose(layers: JArrayList | null, random: JRandom | null): bool {
        if (JThrowable.pending !== null) return false;
        let live: i32 = 0;
        const jiterable_1 = layers;
        const jiterator_1 = jiterable_1!.iterator()!;
        while (jiterator_1.hasNext()) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_1.next());
            this.consider(layer); if (JThrowable.pending !== null) return false;
            if (!layer!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                live++;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        if (live == 0) {
            return false;
        }
        let index: i32 = random!.nextInt1(live); if (JThrowable.pending !== null) return false;
        const jiterable_2 = layers;
        const jiterator_2 = jiterable_2!.iterator()!;
        while (jiterator_2.hasNext()) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_2.next());
            if (!layer!.isDestroyed() && index-- == 0) { if (JThrowable.pending !== null) return false;
                this.include(layer); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    facing(subjects: JArrayList | null, targets: JArrayList | null, tolerance: f64, inverted: bool): bool {
        if (JThrowable.pending !== null) return false;
        let matched: bool = false;
        if (!inverted) {
            const jiterable_3 = targets;
            const jiterator_3 = jiterable_3!.iterator()!;
            while (jiterator_3.hasNext()) {
                let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_3.next());
                this.consider(layer); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        const jiterable_4 = subjects;
        const jiterator_4 = jiterable_4!.iterator()!;
        while (jiterator_4.hasNext()) {
            let first: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_4.next());
            this.consider(first); if (JThrowable.pending !== null) return false;
            if (first!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            let subject: GDObject | null = first!.gdObject;
            let x: f64 = (<f64>((<f64>(subject!.X())))) + (<f64>(subject!.width)) * 0.5; if (JThrowable.pending !== null) return false;
            let y: f64 = (<f64>((<f64>(subject!.Y())))) + (<f64>(subject!.height)) * 0.5; if (JThrowable.pending !== null) return false;
            let any: bool = false;
            const jiterable_5 = targets;
            const jiterator_5 = jiterable_5!.iterator()!;
            while (jiterator_5.hasNext()) {
                let second: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_5.next());
                if (first == second || second!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                    continue;
                } if (JThrowable.pending !== null) return false;
                let target: GDObject | null = second!.gdObject;
                let dx: f64 = (<f64>((<f64>(target!.X())))) + (<f64>(target!.width)) * 0.5 - x; if (JThrowable.pending !== null) return false;
                let dy: f64 = (<f64>((<f64>(target!.Y())))) + (<f64>(target!.height)) * 0.5 - y; if (JThrowable.pending !== null) return false;
                let angle: f64 = JMath.toDegrees(JMath.atan2(dy, dx)); if (JThrowable.pending !== null) return false;
                let delta: f64 = JMath.IEEEremainder((<f64>((<f64>(subject!.Angle_0())))) - angle, 360.0); if (JThrowable.pending !== null) return false;
                if (JMath.abs(delta) <= tolerance * 0.5) { if (JThrowable.pending !== null) return false;
                    any = true;
                    if (!inverted) {
                        this.include(second); if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            if (any != inverted) {
                this.include(first); if (JThrowable.pending !== null) return false;
                matched = true;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return matched;
    }
}

