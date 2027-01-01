/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList
import { IdentityHashMap } from '../../../../java/util/IdentityHashMap.js';
//not GWT import const GDGameLayer
//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
//Current folder imports from return types, extended types, and scope (deduplicated)
//import { Node } from './Node.js';
//sameFolderImports - not GWT import - same folder const Node
import { GDInstruction } from './GDInstruction.js';
//sameFolderImports - not GWT import - same folder const GDInstanceSelection
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$ladd(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a + b;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) + jr$big(b)); }
function jr$long(a) { const b = globalThis.BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lrem(a, b) { if (b == 0)
    jr$zero(); return typeof a === 'number' && typeof b === 'number' ? a % b + 0 : jr$long(jr$big(a) % jr$big(b)); }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$seqi(a, b) { return b != null && a.length === b.length && (a === b || a.toUpperCase().toLowerCase() === b.toUpperCase().toLowerCase()); }
function jr$zero() { var _a, _b; const type = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.ArithmeticException; if (type)
    throw new type("/ by zero"); const e = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// LinkTools searches expand from the targets through the caller's eligible objects. 
export class GDLinkedGrid extends Object {
    static enqueue(open, node) {
        let left = 0;
        ;
        let right = open.length;
        ;
        while (left < right) {
            let middle = ((left + right | 0) / 2 | 0);
            ;
            let current = open.get(middle);
            ;
            if (current.cost < node.cost || (current.cost == node.cost && current.depth < node.depth)) {
                right = middle;
            }
            else {
                left = middle + 1 | 0;
            }
        }
        open.add(left, node);
    }
    //@Throws(Exception.constructor)
    static pathAction(data, operation) {
        data.collect(data.p(0), data.selection);
        let terrain = new ArrayList();
        ;
        let destinations = new ArrayList();
        ;
        if ((operation === "MoveTo")) {
            data.collect(data.p(2), terrain);
            data.collect(data.p(3), destinations);
        }
        let result = false;
        ;
        for (data.selected = 0; data.selected < data.selection.size(); data.selected = data.selected + 1 | 0) {
            let actor = data.selection.get(data.selected);
            ;
            if (actor.isDestroyed()) {
                continue;
            }
            if ((operation === "MoveTo")) {
                let motion = new GDLinkedGrid.Motion();
                ;
                if (motion.route(data, actor, terrain, destinations, data.text(data.p(4)))) {
                    data.state.linkMotion.put(actor, motion);
                    result = true;
                }
                else {
                    data.state.linkMotion.remove(actor);
                }
                continue;
            }
            let motion = data.state.linkMotion.get(actor);
            ;
            if (motion ==
                null) {
                continue;
            }
            if ((operation === "ForgetPath")) {
                data.state.linkMotion.remove(actor);
                result = true;
            }
            else if ((operation === "HasReachedNode") && motion.atNode || (operation === "HasReachedDestination") && motion.arrived() || (operation === "IsMoving") && motion.moving()) {
                result = true;
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return result;
    }
    //@Throws(Exception.constructor)
    static reach(data, node, weighted) {
        let matches = data.state.picks(node);
        ;
        matches.reset();
        let candidates = new ArrayList();
        ;
        data.collectScene(data.p(1), candidates);
        for (const layer of candidates) {
            matches.consider(layer);
        }
        data.collect(data.p(1), candidates);
        let available = new IdentityHashMap();
        ;
        for (const layer of candidates) {
            if (!layer.isDestroyed()) {
                available.put(layer, true);
            }
        }
        let targets = new ArrayList();
        ;
        data.collect(data.p(2), targets);
        if (targets.isEmpty() || available.isEmpty()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        let initial = (weighted ? data.text(data.p(3)) : "");
        ;
        let limit = data.n((weighted ? 4 : 3));
        ;
        let costClass = data.text(data.p((weighted ? 5 : 4)));
        ;
        let maxDepth = (weighted ? data.n(6) : 2.147483647E9);
        ;
        let skipFirst = weighted && (jr$seqi("yes", data.p(7)) || jr$seqi("true", data.p(7)));
        ;
        let path = "linktools_Cost." + costClass;
        ;
        let open = new ArrayList();
        ;
        for (const target of targets) {
            if (target.isDestroyed()) {
                continue;
            }
            let start = ((initial.length === 0) ? 0 : data.numericVariable(target.gdObject, initial));
            ;
            data.variables.set(target.gdObject, GDLinkedGrid.DISTANCE, start);
            GDLinkedGrid.enqueue(open, new GDLinkedGrid.Node(target, start, 0));
        }
        let found = false;
        ;
        while (!open.isEmpty()) {
            let current = open.removeByIndex((open.length - 1 | 0));
            ;
            if (current.depth >= maxDepth) {
                continue;
            }
            let links = current.layer.linkedGDGameLayerList;
            ;
            for (let i = 0; i < links.size(); i++) {
                let next = links.get(i);
                ;
                if (!available.containsKey(next)) {
                    continue;
                }
                if (!(costClass.length === 0) && !data.variables.has(next.gdObject, path)) {
                    continue;
                }
                let terrain = ((costClass.length === 0) ? 1 : data.numericVariable(next.gdObject, path));
                ;
                let cost = (terrain == 0 || weighted ? terrain : 1);
                ;
                if (current.cost + cost > limit) {
                    continue;
                }
                let sum = (skipFirst && current.depth == 0 ? current.cost : current.cost + cost);
                ;
                available.remove(next);
                matches.include(next);
                found = true;
                data.variables.set(next.gdObject, GDLinkedGrid.DISTANCE, sum);
                GDLinkedGrid.enqueue(open, new GDLinkedGrid.Node(next, sum, (current.depth + 1 | 0)));
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return found;
    }
    //@Throws(Exception.constructor)
    static snap(data) {
        let width = data.n(2);
        ;
        let height = data.n(3);
        ;
        if (!(width > 0 && height > 0)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        let offsetX = data.n(4);
        ;
        let offsetY = data.n(5);
        ;
        data.collect(data.p(1), data.selection);
        for (const layer of data.selection) {
            if (layer.isDestroyed()) {
                continue;
            }
            let x = (layer.gdObject.X() - offsetX) / width;
            ;
            let y = (layer.gdObject.Y() - offsetY) / height;
            ;
            let col = jr$d2l(Math.round(2 * x));
            ;
            let row = jr$d2l(Math.round(2 * y));
            ;
            if (jr$lrem((jr$ladd(col, row)), 2) != 0) {
                let dx = x - Number(col) * 0.5;
                ;
                let dy = y - Number(row) * 0.5;
                ;
                if (Math.abs(dx) > Math.abs(dy)) {
                    col = jr$ladd(col, ((dx > 0 ? 1 : -1)));
                }
                else {
                    row = jr$ladd(row, ((dy > 0 ? 1 : -1)));
                }
            }
            layer.setPosition(jr$l2i(jr$d2l(Math.round(offsetX + Number(col) * 0.5 * width))), jr$l2i(jr$d2l(Math.round(offsetY + Number(row) * 0.5 * height))), layer.getZP());
            layer.updateGDObject(0);
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return true;
    }
    //@Throws(Exception.constructor)
    static linkIsometric(data) {
        let width = data.n(3);
        ;
        let height = data.n(4);
        ;
        if (!(width > 0 && height > 0)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        let diagonal = jr$seqi("yes", data.p(5)) || jr$seqi("true", data.p(5));
        ;
        let neighbors = new ArrayList();
        ;
        data.collect(data.p(1), data.selection);
        data.collect(data.p(2), neighbors);
        for (const source of data.selection) {
            if (source.isDestroyed()) {
                continue;
            }
            for (const neighbor of neighbors) {
                if (source == neighbor || neighbor.isDestroyed()) {
                    continue;
                }
                let x = Math.abs((source.gdObject.X() - neighbor.gdObject.X() | 0)) | 0;
                ;
                let y = Math.abs((source.gdObject.Y() - neighbor.gdObject.Y() | 0)) | 0;
                ;
                if (GDLinkedGrid.inCell(x - width * 0.5, y - height * 0.5, width, height) || (diagonal && (GDLinkedGrid.inCell(x - width, y, width, height) || GDLinkedGrid.inCell(x, y - height, width, height)))) {
                    GDInstruction.link(source, neighbor);
                }
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return true;
    }
    static inCell(x, y, width, height) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.abs(x) / width + Math.abs(y) / height < 0.5;
    }
    constructor() {
        super();
    }
}
//inner= member=true isStatic=static
GDLinkedGrid.Node = class Node extends Object {
    constructor(layer, cost, depth) {
        super();
        this.layer = layer;
        this.cost = cost;
        this.depth = depth;
    }
};
//inner= member=true isStatic=static
GDLinkedGrid.Motion = class Motion extends Object {
    constructor() {
        /*Static stuff is not allowed for TypeScript inner classes*/ /**/
        super(...arguments);
        this.path = new ArrayList();
        this.next = 0;
        this.x = 0.0;
        this.y = 0.0;
        this.speed = 0.0;
        this.atNode = false;
    }
    moving() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.next < this.path.length;
    }
    arrived() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.atNode && !this.moving();
    }
    //@Throws(Exception.constructor)
    route(data, actor, terrain, destinations, costClass) {
        this.path.clear();
        this.next = 0;
        this.atNode = false;
        this.speed = 0;
        this.x = actor.gdObject.X();
        this.y = actor.gdObject.Y();
        let toward = new IdentityHashMap();
        ;
        let available = new IdentityHashMap();
        ;
        for (const cell of terrain) {
            if (!cell.isDestroyed()) {
                available.put(cell, true);
            }
        }
        let open = new ArrayList();
        ;
        for (const destination of destinations) {
            if (!destination.isDestroyed()) {
                open.add(new GDLinkedGrid.Node(destination, 0, 0));
                available.remove(destination);
            }
        }
        let field = "linktools_Cost." + costClass;
        ;
        while (!open.isEmpty() && !toward.containsKey(actor)) {
            let current = open.removeByIndex((open.length - 1 | 0));
            ;
            let linked = current.layer.linkedGDGameLayerList;
            ;
            for (let i = 0; i < linked.size(); i++) {
                let adjacent = linked.get(i);
                ;
                if (adjacent == actor) {
                    toward.put(actor, current.layer);
                    break;
                }
                if (available.remove(adjacent) ==
                    null) {
                    continue;
                }
                if (!(costClass.length === 0) && !data.variables.has(adjacent.gdObject, field)) {
                    continue;
                }
                let weight = ((costClass.length === 0) ? 1 : data.numericVariable(adjacent.gdObject, field));
                ;
                toward.put(adjacent, current.layer);
                GDLinkedGrid.enqueue(open, new GDLinkedGrid.Node(adjacent, current.cost + weight, (current.depth + 1 | 0)));
            }
        }
        let step = actor;
        ;
        while (toward.containsKey(step)) {
            let destination = toward.get(step);
            ;
            if (destination.gdObject.X() != step.gdObject.X() || destination.gdObject.Y() != step.gdObject.Y()) {
                this.path.add([destination.gdObject.X(), destination.gdObject.Y()]);
            }
            step = destination;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.moving();
        ;
    }
    //@Throws(Exception.constructor)
    step(actor, millis, acceleration, maximum, rotate, rotationSpeed, offset) {
        if (!this.moving()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let dt = Number(millis) / 1000.0;
        ;
        this.speed = Math.min(maximum, this.speed + acceleration * dt);
        let target = this.path.get(this.next);
        ;
        let dx = target[0] - this.x;
        ;
        let dy = target[1] - this.y;
        ;
        let remaining = Math.hypot(dx, dy);
        ;
        let travel = this.speed * dt;
        ;
        this.atNode = remaining <= travel;
        if (this.atNode) {
            this.x = target[0];
            this.y = target[1];
            this.next = this.next + 1 | 0;
            if (!this.moving()) {
                this.speed = 0;
            }
        }
        else {
            this.x += dx * travel / remaining;
            this.y += dy * travel / remaining;
        }
        if (rotate) {
            let heading = Math.toDegrees(Math.atan2(dy, dx)) + offset;
            ;
            let angle = actor.gdObject.Angle$overload2();
            ;
            let turn = Math.IEEEremainder(heading - angle, 360);
            ;
            let maxTurn = rotationSpeed * dt;
            ;
            actor.gdObject.setAngle$overload2((jr$l2i(jr$d2l(Math.round(angle + Math.max(-maxTurn, Math.min(maxTurn, turn))))) << 16 >> 16), actor);
        }
        actor.setPosition(jr$l2i(jr$d2l(Math.round(this.x))), jr$l2i(jr$d2l(Math.round(this.y))), actor.getZP());
        actor.updateGDObject(0);
    }
};
GDLinkedGrid.DISTANCE = "__linkTools.weightSum";
