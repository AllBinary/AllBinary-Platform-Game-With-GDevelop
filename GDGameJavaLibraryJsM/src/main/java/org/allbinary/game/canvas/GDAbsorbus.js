/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
import { ArrayList } from '../../../../java/util/ArrayList.js';
//sameFolderImports - not GWT import - same folder const GDInstruction
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
const jr$fround = globalThis.Math.fround;
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
// Native implementation of the supplied Absorbus event functions. 
export class GDAbsorbus extends Object {
    static selected(candidates, picked, slot, newest) {
        if (slot >= 0 && slot < picked.length && candidates.contains(picked[slot])) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return picked[slot];
        }
        for (const candidate of picked) {
            if (candidate !=
                null
                && candidates.contains(candidate)) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return candidate;
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return candidates.get((newest ? (candidates.length - 1 | 0) : 0));
        ;
    }
    //@Throws(Exception.constructor)
    static execute(data, action, picked, sourceSlot, targetSlot) {
        let place = (action === "Absorbus::PlaceImage");
        ;
        let remove = (action === "Absorbus::RemoveWithImage");
        ;
        let sources = new ArrayList();
        ;
        let targets = new ArrayList();
        ;
        data.collect(data.p(1), sources);
        data.collect(data.p((place || remove ? 2 : 3)), targets);
        if (sources.isEmpty() || targets.isEmpty()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        let first = GDAbsorbus.selected(sources, picked, sourceSlot, place);
        ;
        if (first.isDestroyed()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        if (remove) {
            let attached = false;
            ;
            for (const image of targets) {
                if (!image.isDestroyed() && data.state.attached(image, first)) {
                    image.setDestroyed(true);
                    attached = true;
                }
            }
            if (attached) {
                first.setDestroyed(true);
            }
            //if statement needs to be on the same line and ternary does not work the same way.
            return attached;
        }
        let second = GDAbsorbus.selected(targets, picked, targetSlot, place);
        ;
        if (second == first || second.isDestroyed()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        if (place) {
            let scale = jr$fround(jr$fround(first.gdObject.width) / GDAbsorbus.REFERENCE_DIAMETER);
            ;
            second.gdObject.scaleX = scale;
            second.gdObject.scaleY = scale;
            second.setScalable();
            GDAbsorbus.center(second, first.gdObject.CenterX(), first.gdObject.CenterY());
            //if statement needs to be on the same line and ternary does not work the same way.
            return true;
        }
        let physics = data.state.physics();
        ;
        if (!physics.ready()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        let dx = second.gdObject.CenterX() - first.gdObject.CenterX() | 0;
        ;
        let dy = second.gdObject.CenterY() - first.gdObject.CenterY() | 0;
        ;
        let vx = physics.velocity$overload1(first, true);
        ;
        let vy = physics.velocity$overload1(first, false);
        ;
        let otherX = physics.velocity$overload1(second, true);
        ;
        let otherY = physics.velocity$overload1(second, false);
        ;
        if ((action === "Absorbus::AreGoingNearer")) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return dx * (vx - otherX) + dy * (vy - otherY) > 0;
        }
        let diameter = first.gdObject.width;
        ;
        let other = second.gdObject.width;
        ;
        let reduced = Math.max(0, 2 * Math.hypot(dx, dy) - diameter);
        ;
        if (reduced >= other || diameter <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        let original = diameter * diameter;
        ;
        let transferred = other * other - reduced * reduced;
        ;
        let total = original + transferred;
        ;
        GDAbsorbus.resize(physics, first, jr$l2i(jr$d2l(Math.round(Math.sqrt(total)))));
        GDAbsorbus.resize(physics, second, jr$l2i(jr$d2l(Math.round(reduced))));
        physics.velocity$overload2(first, (vx * original + otherX * transferred) / total, (vy * original + otherY * transferred) / total);
        //if statement needs to be on the same line and ternary does not work the same way.
        return true;
    }
    //@Throws(Exception.constructor)
    static center(layer, x, y) {
        layer.setPosition((layer.getXP() + x - layer.gdObject.CenterX() | 0), (layer.getYP() + y - layer.gdObject.CenterY() | 0), layer.getZP());
        layer.updateGDObject(0);
    }
    //@Throws(Exception.constructor)
    static resize(physics, layer, size) {
        let anyType = layer.gdObject;
        ;
        let x = anyType.CenterX();
        ;
        let y = anyType.CenterY();
        ;
        anyType.scaleX = jr$fround(anyType.scaleX * jr$fround(jr$fround(size) / jr$fround(Math.max(1, anyType.width))));
        anyType.scaleY = jr$fround(anyType.scaleY * jr$fround(jr$fround(size) / jr$fround(Math.max(1, anyType.height))));
        anyType.updateSize(size, size);
        layer.updateSize();
        layer.setScalable();
        GDAbsorbus.center(layer, x, y);
        physics.resizeCircle(layer, size);
    }
    constructor() {
        super();
    }
}
GDAbsorbus.REFERENCE_DIAMETER = 124;
