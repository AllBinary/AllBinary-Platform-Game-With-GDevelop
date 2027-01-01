/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
//not GWT import const ArrayList
import { IdentityHashMap } from '../../../../java/util/IdentityHashMap.js';
//not GWT import const GDObject
//Current folder imports from return types, extended types, and scope (deduplicated)
function jr$eq(a, b) { if (a === null || a === undefined)
    jr$null(); if (typeof a === 'object')
    return typeof a.equals === 'function' ? a.equals(b) : a === b; return a === b || typeof a === 'number' && b !== null && typeof b === 'object' && typeof b.intValue === 'function' && b.intValue() === a; }
function jr$null() { throw new TypeError('null'); }
// Picks are scoped by the generated condition/action IDs, including parent event picks. 
export class GDInstanceSelection extends Object {
    constructor() {
        super(...arguments);
        this.members = new IdentityHashMap();
    }
    reset() {
        this.members.clear();
    }
    include(layer) {
        this.members.put(layer, true);
    }
    includes(layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$eq(true, this.members.get(layer));
    }
    consider(layer) {
        if (!this.members.containsKey(layer)) {
            this.members.put(layer, false);
        }
    }
    restrict(layers) {
        for (let i = layers.length - 1 | 0; i >= 0; i--) {
            let layer = layers.get(i);
            ;
            if (jr$eq(false, this.members.get(layer))) {
                layers.removeByIndex(i);
            }
        }
    }
    //@Throws(Exception.constructor)
    choose(layers, random) {
        let live = 0;
        ;
        for (const layer of layers) {
            this.consider(layer);
            if (!layer.isDestroyed()) {
                live = live + 1 | 0;
            }
        }
        if (live == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        let index = random.nextInt(live);
        ;
        for (const layer of layers) {
            if (!layer.isDestroyed() && ((index = index - 1 | 0) + 1 | 0) == 0) {
                this.include(layer);
                //if statement needs to be on the same line and ternary does not work the same way.
                return true;
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
    //@Throws(Exception.constructor)
    facing(subjects, targets, tolerance, inverted) {
        let matched = false;
        ;
        if (!inverted) {
            for (const layer of targets) {
                this.consider(layer);
            }
        }
        for (const first of subjects) {
            this.consider(first);
            if (first.isDestroyed()) {
                continue;
            }
            let subject = first.gdObject;
            ;
            let x = subject.X() + subject.width * 0.5;
            ;
            let y = subject.Y() + subject.height * 0.5;
            ;
            let any = false;
            ;
            for (const second of targets) {
                if (first == second || second.isDestroyed()) {
                    continue;
                }
                let target = second.gdObject;
                ;
                let dx = target.X() + target.width * 0.5 - x;
                ;
                let dy = target.Y() + target.height * 0.5 - y;
                ;
                let angle = Math.toDegrees(Math.atan2(dy, dx));
                ;
                let delta = Math.IEEEremainder(subject.Angle$overload2() - angle, 360.0);
                ;
                if (Math.abs(delta) <= tolerance * 0.5) {
                    any = true;
                    if (!inverted) {
                        this.include(second);
                    }
                }
            }
            if (any != inverted) {
                this.include(first);
                matched = true;
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return matched;
    }
}
