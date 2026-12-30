// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import java.util.IdentityHashMap
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.util.BasicArrayList

// LinkTools searches expand from the targets through the caller's eligible objects. 
@global export class GDLinkedGrid extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDLinkedGrid";
    }
    @lazy static readonly DISTANCE: string | null = "__linkTools.weightSum";
    

    jinit_GDLinkedGrid_0(): GDLinkedGrid {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        return this;
    }
    

    static enqueue(open: JArrayList | null, node: Node | null): void {
        if (JThrowable.pending !== null) return;
        let left: i32 = 0;
        let right: i32 = open!.size(); if (JThrowable.pending !== null) return;
        while (left < right) {
            let middle: i32 = (left + right) / 2; if (JThrowable.pending !== null) return;
            let current: Node | null = changetype<Node | null>(open!.get(middle)); if (JThrowable.pending !== null) return;
            if (current!.cost < node!.cost || (current!.cost == node!.cost && current!.depth < node!.depth)) {
                right = middle;
            } else {
                left = middle + 1;
            }
        } if (JThrowable.pending !== null) return;
        open!.add2(left, node); if (JThrowable.pending !== null) return;
    }
    

    static pathAction(data: GDInstruction | null, operation: string | null): bool {
        if (JThrowable.pending !== null) return false;
        data!.collect(data!.p(0), data!.selection); if (JThrowable.pending !== null) return false;
        let terrain: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
        let destinations: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
        if (JString.equals1(operation, "MoveTo")) { if (JThrowable.pending !== null) return false;
            data!.collect(data!.p(2), terrain); if (JThrowable.pending !== null) return false;
            data!.collect(data!.p(3), destinations); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        let result: bool = false;
        for (data!.selected = 0; (data!.selected < data!.selection!.size()) && JThrowable.pending === null; data!.selected++) {
            let actor: GDGameLayer | null = data!.selection!.get(data!.selected); if (JThrowable.pending !== null) return false;
            if (actor!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            if (JString.equals1(operation, "MoveTo")) { if (JThrowable.pending !== null) return false;
                let motion: Motion | null = new Motion().jinit_Motion_0(); if (JThrowable.pending !== null) return false;
                if (motion!.route(data, actor, terrain, destinations, data!.text(data!.p(4)))) { if (JThrowable.pending !== null) return false;
                    data!.state!.linkMotion!.put(actor, motion); if (JThrowable.pending !== null) return false;
                    result = true;
                } else { if (JThrowable.pending !== null) return false;
                    data!.state!.linkMotion!.remove1(actor); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            let motion: Motion | null = data!.state!.linkMotion!.get(actor); if (JThrowable.pending !== null) return false;
            if (motion == null) {
                continue;
            }
            if (JString.equals1(operation, "ForgetPath")) { if (JThrowable.pending !== null) return false;
                data!.state!.linkMotion!.remove1(actor); if (JThrowable.pending !== null) return false;
                result = true;
            } else { if (JThrowable.pending !== null) return false; if (JString.equals1(operation, "HasReachedNode") && motion!.atNode || JString.equals1(operation, "HasReachedDestination") && motion!.arrived() || JString.equals1(operation, "IsMoving") && motion!.moving()) { if (JThrowable.pending !== null) return false;
                result = true;
            } } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return result;
    }
    

    static reach(data: GDInstruction | null, node: i32, weighted: bool): bool {
        if (JThrowable.pending !== null) return false;
        let matches: GDInstanceSelection | null = data!.state!.picks(node); if (JThrowable.pending !== null) return false;
        matches!.reset(); if (JThrowable.pending !== null) return false;
        let candidates: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
        data!.collectScene(data!.p(1), candidates); if (JThrowable.pending !== null) return false;
        const jiterable_3 = candidates;
        const jiterator_3 = jiterable_3!.iterator()!;
        while (jiterator_3.hasNext()) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_3.next());
            matches!.consider(layer); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        data!.collect(data!.p(1), candidates); if (JThrowable.pending !== null) return false;
        let available: IdentityHashMap | null = new IdentityHashMap().jinit_IdentityHashMap_0(); if (JThrowable.pending !== null) return false;
        const jiterable_4 = candidates;
        const jiterator_4 = jiterable_4!.iterator()!;
        while (jiterator_4.hasNext()) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_4.next());
            if (!layer!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                available!.put(layer, true); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        let targets: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
        data!.collect(data!.p(2), targets); if (JThrowable.pending !== null) return false;
        if (targets!.isEmpty() || available!.isEmpty()) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        let initial: string | null = (weighted ? data!.text(data!.p(3)) : ""); if (JThrowable.pending !== null) return false;
        let limit: f64 = data!.n((weighted ? 4 : 3)); if (JThrowable.pending !== null) return false;
        let costClass: string | null = data!.text(data!.p((weighted ? 5 : 4))); if (JThrowable.pending !== null) return false;
        let maxDepth: f64 = (weighted ? data!.n(6) : JInteger.MAX_VALUE); if (JThrowable.pending !== null) return false;
        let skipFirst: bool = weighted && (JString.equalsIgnoreCase1("yes", data!.p(7)) || JString.equalsIgnoreCase1("true", data!.p(7))); if (JThrowable.pending !== null) return false;
        let path: string | null = jstr("linktools_Cost.") + jstr(costClass);
        let open: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
        const jiterable_5 = targets;
        const jiterator_5 = jiterable_5!.iterator()!;
        while (jiterator_5.hasNext()) {
            let target: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_5.next());
            if (target!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            let start: f64 = (JString.isEmpty0(initial) ? 0 : data!.numericVariable(target!.gdObject, initial)); if (JThrowable.pending !== null) return false;
            data!.variables!.set(target!.gdObject, GDLinkedGrid.DISTANCE, jbox(start)); if (JThrowable.pending !== null) return false;
            GDLinkedGrid.enqueue(open, new Node().jinit_Node_3(target, start, 0)); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        let found: bool = false;
        while ((!open!.isEmpty()) && JThrowable.pending === null) {
            let current: Node | null = changetype<Node | null>(open!.remove1(open!.size() - 1)); if (JThrowable.pending !== null) return false;
            if ((<f64>(current!.depth)) >= maxDepth) {
                continue;
            }
            let links: BasicArrayList | null = current!.layer!.linkedGDGameLayerList;
            for (let i: i32 = 0; (i < links!.size()) && JThrowable.pending === null; i++) {
                let next: GDGameLayer | null = changetype<GDGameLayer | null>(links!.get(i)); if (JThrowable.pending !== null) return false;
                if (!available!.containsKey(next)) { if (JThrowable.pending !== null) return false;
                    continue;
                } if (JThrowable.pending !== null) return false;
                if (!JString.isEmpty0(costClass) && !data!.variables!.has(next!.gdObject, path)) { if (JThrowable.pending !== null) return false;
                    continue;
                } if (JThrowable.pending !== null) return false;
                let terrain: f64 = (JString.isEmpty0(costClass) ? 1 : data!.numericVariable(next!.gdObject, path)); if (JThrowable.pending !== null) return false;
                let cost: f64 = (terrain == 0.0 || weighted ? terrain : 1);
                if (current!.cost + cost > limit) {
                    continue;
                }
                let sum: f64 = (skipFirst && current!.depth == 0 ? current!.cost : current!.cost + cost);
                available!.remove(next); if (JThrowable.pending !== null) return false;
                matches!.include(next); if (JThrowable.pending !== null) return false;
                found = true;
                data!.variables!.set(next!.gdObject, GDLinkedGrid.DISTANCE, jbox(sum)); if (JThrowable.pending !== null) return false;
                GDLinkedGrid.enqueue(open, new Node().jinit_Node_3(next, sum, current!.depth + 1)); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return found;
    }
    

    static snap(data: GDInstruction | null): bool {
        if (JThrowable.pending !== null) return false;
        let width: f64 = data!.n(2); if (JThrowable.pending !== null) return false;
        let height: f64 = data!.n(3); if (JThrowable.pending !== null) return false;
        if (!(width > 0.0 && height > 0.0)) {
            return false;
        }
        let offsetX: f64 = data!.n(4); if (JThrowable.pending !== null) return false;
        let offsetY: f64 = data!.n(5); if (JThrowable.pending !== null) return false;
        data!.collect(data!.p(1), data!.selection); if (JThrowable.pending !== null) return false;
        const jiterable_6 = data!.selection;
        const jiterator_6 = jiterable_6!.iterator()!;
        while (jiterator_6.hasNext()) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_6.next());
            if (layer!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            let x: f64 = ((<f64>((<f64>(layer!.gdObject!.X())))) - offsetX) / width; if (JThrowable.pending !== null) return false;
            let y: f64 = ((<f64>((<f64>(layer!.gdObject!.Y())))) - offsetY) / height; if (JThrowable.pending !== null) return false;
            let col: i64 = JMath.round(2.0 * x); if (JThrowable.pending !== null) return false;
            let row: i64 = JMath.round(2.0 * y); if (JThrowable.pending !== null) return false;
            if ((col + row) % (<i64>2) != (<i64>0)) { if (JThrowable.pending !== null) return false;
                let dx: f64 = x - (<f64>(col)) * 0.5;
                let dy: f64 = y - (<f64>(row)) * 0.5;
                if (JMath.abs(dx) > JMath.abs(dy)) { if (JThrowable.pending !== null) return false;
                    col += (<i64>((dx > 0.0 ? 1 : -1)));
                } else { if (JThrowable.pending !== null) return false;
                    row += (<i64>((dy > 0.0 ? 1 : -1)));
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            layer!.setPosition((<i32>(JMath.round(offsetX + (<f64>(col)) * 0.5 * width))), (<i32>(JMath.round(offsetY + (<f64>(row)) * 0.5 * height))), layer!.getZP()); if (JThrowable.pending !== null) return false;
            layer!.updateGDObject(0); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    static linkIsometric(data: GDInstruction | null): bool {
        if (JThrowable.pending !== null) return false;
        let width: f64 = data!.n(3); if (JThrowable.pending !== null) return false;
        let height: f64 = data!.n(4); if (JThrowable.pending !== null) return false;
        if (!(width > 0.0 && height > 0.0)) {
            return false;
        }
        let diagonal: bool = JString.equalsIgnoreCase1("yes", data!.p(5)) || JString.equalsIgnoreCase1("true", data!.p(5)); if (JThrowable.pending !== null) return false;
        let neighbors: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
        data!.collect(data!.p(1), data!.selection); if (JThrowable.pending !== null) return false;
        data!.collect(data!.p(2), neighbors); if (JThrowable.pending !== null) return false;
        const jiterable_7 = data!.selection;
        const jiterator_7 = jiterable_7!.iterator()!;
        while (jiterator_7.hasNext()) {
            let source: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_7.next());
            if (source!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            const jiterable_8 = neighbors;
            const jiterator_8 = jiterable_8!.iterator()!;
            while (jiterator_8.hasNext()) {
                let neighbor: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_8.next());
                if (source == neighbor || neighbor!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                    continue;
                } if (JThrowable.pending !== null) return false;
                let x: f64 = JMath.abs(source!.gdObject!.X() - neighbor!.gdObject!.X()); if (JThrowable.pending !== null) return false;
                let y: f64 = JMath.abs(source!.gdObject!.Y() - neighbor!.gdObject!.Y()); if (JThrowable.pending !== null) return false;
                if (GDLinkedGrid.inCell(x - width * 0.5, y - height * 0.5, width, height) || (diagonal && (GDLinkedGrid.inCell(x - width, y, width, height) || GDLinkedGrid.inCell(x, y - height, width, height)))) { if (JThrowable.pending !== null) return false;
                    GDInstruction.link(source, neighbor); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    static inCell(x: f64, y: f64, width: f64, height: f64): bool {
        if (JThrowable.pending !== null) return false;
        return JMath.abs(x) / width + JMath.abs(y) / height < 0.5;
    }
}

@global export class Node extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Node";
    }
    layer: GDGameLayer | null = null;
    cost: f64 = 0.0;
    depth: i32 = 0;

    jfields_Node(): void {
        
        
        
    }
        

        jinit_Node_3(layer: GDGameLayer | null, cost: f64, depth: i32): Node {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Node();
            this.layer = layer;
            this.cost = cost;
            this.depth = depth;
            return this;
        }
}

@global export class Motion extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Motion";
    }
    path: JArrayList | null = null;
    next: i32 = 0;
    x: f64 = 0.0;
    y: f64 = 0.0;
    speed: f64 = 0.0;
    atNode: bool = false;

    jfields_Motion(): void {
        this.path = new JArrayList().jinit_JArrayList_0();
        this.next = 0;
        this.x = 0.0;
        this.y = 0.0;
        this.speed = 0.0;
        this.atNode = false;
    }

    jinit_Motion_0(): Motion {
        super.jinit_JObject_0();
        this.jfields_Motion();
        return this;
    }
        

        moving(): bool {
            if (JThrowable.pending !== null) return false;
            return this.next < this.path!.size();
        }
        

        arrived(): bool {
            if (JThrowable.pending !== null) return false;
            return this.atNode && !this.moving();
        }
        

        route(data: GDInstruction | null, actor: GDGameLayer | null, terrain: JArrayList | null, destinations: JArrayList | null, costClass: string | null): bool {
            if (JThrowable.pending !== null) return false;
            this.path!.clear(); if (JThrowable.pending !== null) return false;
            this.next = 0;
            this.atNode = false;
            this.speed = 0.0;
            { const jt = (<f64>(actor!.gdObject!.X())); if (JThrowable.pending !== null) return false; this.x = jt; }; if (JThrowable.pending !== null) return false;
            { const jt = (<f64>(actor!.gdObject!.Y())); if (JThrowable.pending !== null) return false; this.y = jt; }; if (JThrowable.pending !== null) return false;
            let toward: IdentityHashMap | null = new IdentityHashMap().jinit_IdentityHashMap_0(); if (JThrowable.pending !== null) return false;
            let available: IdentityHashMap | null = new IdentityHashMap().jinit_IdentityHashMap_0(); if (JThrowable.pending !== null) return false;
            const jiterable_1 = terrain;
            const jiterator_1 = jiterable_1!.iterator()!;
            while (jiterator_1.hasNext()) {
                let cell: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_1.next());
                if (!cell!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                    available!.put(cell, true); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            let open: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
            const jiterable_2 = destinations;
            const jiterator_2 = jiterable_2!.iterator()!;
            while (jiterator_2.hasNext()) {
                let destination: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_2.next());
                if (!destination!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                    open!.add1(new Node().jinit_Node_3(destination, 0, 0)); if (JThrowable.pending !== null) return false;
                    available!.remove(destination); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            let field: string | null = jstr("linktools_Cost.") + jstr(costClass);
            while ((!open!.isEmpty() && !toward!.containsKey(actor)) && JThrowable.pending === null) {
                let current: Node | null = changetype<Node | null>(open!.remove1(open!.size() - 1)); if (JThrowable.pending !== null) return false;
                let linked: BasicArrayList | null = current!.layer!.linkedGDGameLayerList;
                for (let i: i32 = 0; (i < linked!.size()) && JThrowable.pending === null; i++) {
                    let adjacent: GDGameLayer | null = changetype<GDGameLayer | null>(linked!.get(i)); if (JThrowable.pending !== null) return false;
                    if (adjacent == actor) {
                        toward!.put(actor, current!.layer); if (JThrowable.pending !== null) return false;
                        break;
                    } if (JThrowable.pending !== null) return false;
                    if (available!.remove(adjacent) == null) { if (JThrowable.pending !== null) return false;
                        continue;
                    } if (JThrowable.pending !== null) return false;
                    if (!JString.isEmpty0(costClass) && !data!.variables!.has(adjacent!.gdObject, field)) { if (JThrowable.pending !== null) return false;
                        continue;
                    } if (JThrowable.pending !== null) return false;
                    let weight: f64 = (JString.isEmpty0(costClass) ? 1 : data!.numericVariable(adjacent!.gdObject, field)); if (JThrowable.pending !== null) return false;
                    toward!.put(adjacent, current!.layer); if (JThrowable.pending !== null) return false;
                    GDLinkedGrid.enqueue(open, new Node().jinit_Node_3(adjacent, current!.cost + weight, current!.depth + 1)); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            let step: GDGameLayer | null = actor;
            while ((toward!.containsKey(step)) && JThrowable.pending === null) {
                let destination: GDGameLayer | null = changetype<GDGameLayer | null>(toward!.get(step)); if (JThrowable.pending !== null) return false;
                if (destination!.gdObject!.X() != step!.gdObject!.X() || destination!.gdObject!.Y() != step!.gdObject!.Y()) { if (JThrowable.pending !== null) return false;
                    this.path!.add1(StaticArray.fromArray<i32>([destination!.gdObject!.X(), destination!.gdObject!.Y()])); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                step = destination;
            } if (JThrowable.pending !== null) return false;
            return this.moving();
        }
        

        step(actor: GDGameLayer | null, millis: i64, acceleration: f64, maximum: f64, rotate: bool, rotationSpeed: f64, offset: f64): void {
            if (JThrowable.pending !== null) return;
            if (!this.moving()) { if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            let dt: f64 = (<f64>(millis)) / 1000.0; if (JThrowable.pending !== null) return;
            { const jt = JMath.min(maximum, this.speed + acceleration * dt); if (JThrowable.pending !== null) return; this.speed = jt; }; if (JThrowable.pending !== null) return;
            let target: StaticArray<i32> | null = this.path!.get(this.next); if (JThrowable.pending !== null) return;
            let dx: f64 = (<f64>(JArrays.get(target, 0))) - this.x; if (JThrowable.pending !== null) return;
            let dy: f64 = (<f64>(JArrays.get(target, 1))) - this.y; if (JThrowable.pending !== null) return;
            let remaining: f64 = JMath.hypot(dx, dy); if (JThrowable.pending !== null) return;
            let travel: f64 = this.speed * dt;
            this.atNode = remaining <= travel;
            if (this.atNode) {
                { const jt = (<f64>(JArrays.get(target, 0))); if (JThrowable.pending !== null) return; this.x = jt; }; if (JThrowable.pending !== null) return;
                { const jt = (<f64>(JArrays.get(target, 1))); if (JThrowable.pending !== null) return; this.y = jt; }; if (JThrowable.pending !== null) return;
                this.next++;
                if (!this.moving()) { if (JThrowable.pending !== null) return;
                    this.speed = 0.0;
                } if (JThrowable.pending !== null) return;
            } else {
                { const jl = this.x; const jt = dx * travel / remaining; if (JThrowable.pending !== null) return; this.x = jl + jt; }; if (JThrowable.pending !== null) return;
                { const jl = this.y; const jt = dy * travel / remaining; if (JThrowable.pending !== null) return; this.y = jl + jt; }; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (rotate) {
                let heading: f64 = JMath.toDegrees(JMath.atan2(dy, dx)) + offset; if (JThrowable.pending !== null) return;
                let angle: f64 = (<f64>(actor!.gdObject!.Angle_0())); if (JThrowable.pending !== null) return;
                let turn: f64 = JMath.IEEEremainder(heading - angle, 360); if (JThrowable.pending !== null) return;
                let maxTurn: f64 = rotationSpeed * dt;
                actor!.gdObject!.setAngle_2((<i16>(JMath.round(angle + JMath.max(-maxTurn, JMath.min(maxTurn, turn))))), actor); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            actor!.setPosition((<i32>(JMath.round(this.x))), (<i32>(JMath.round(this.y))), actor!.getZP()); if (JThrowable.pending !== null) return;
            actor!.updateGDObject(0); if (JThrowable.pending !== null) return;
        }
}

