/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
import { WeakHashMap } from '../../../../java/util/WeakHashMap.js';
//not GWT import const GDObject
//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
//Current folder imports from return types, extended types, and scope (deduplicated)
//import { Motion } from './Motion.js';
//sameFolderImports - not GWT import - same folder const Motion
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
// Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. 
export class GDEventForces extends Object {
    constructor() {
        super(...arguments);
        this.motions = new WeakHashMap();
    }
    setVelocity(layer, x, y) {
        let motion = new GDEventForces.Motion();
        ;
        motion.vx = x;
        motion.vy = y;
        this.motions.put(layer.gdObject, motion);
    }
    add(layer, degrees, speed) {
        if (!this.motions.containsKey(layer.gdObject)) {
            this.motions.put(layer.gdObject, new GDEventForces.Motion());
        }
        let motion = this.motions.get(layer.gdObject);
        ;
        motion.vx += Math.cos(Math.toRadians(degrees)) * speed;
        motion.vy += Math.sin(Math.toRadians(degrees)) * speed;
    }
    speed(layer) {
        if (!this.motions.containsKey(layer.gdObject)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return 0;
        }
        let motion = this.motions.get(layer.gdObject);
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.hypot(motion.vx, motion.vy);
        ;
    }
    angle(layer) {
        if (!this.motions.containsKey(layer.gdObject)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return layer.gdObject.ForceAngle();
            ;
        }
        let motion = this.motions.get(layer.gdObject);
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return (360 + Math.toDegrees(Math.atan2(motion.vy, motion.vx))) % 360;
    }
    reflectNormal(layer, nx, ny) {
        if (!this.motions.containsKey(layer.gdObject)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let motion = this.motions.get(layer.gdObject);
        ;
        let dot = motion.vx * nx + motion.vy * ny;
        ;
        if (dot >= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        motion.vx -= 2 * dot * nx;
        motion.vy -= 2 * dot * ny;
        motion.xFraction = 0;
        motion.yFraction = 0;
    }
    reflect(layer, horizontal, sign) {
        if (!this.motions.containsKey(layer.gdObject)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let motion = this.motions.get(layer.gdObject);
        ;
        if (horizontal) {
            motion.vx = sign * Math.abs(motion.vx);
            motion.xFraction = 0;
        }
        else {
            motion.vy = sign * Math.abs(motion.vy);
            motion.yFraction = 0;
        }
    }
    stop(layer) {
        this.motions.remove(layer.gdObject);
        layer.StopForce();
    }
    //@Throws(Exception.constructor)
    impulse(layer, degrees, speed, elapsed) {
        if (elapsed <= 0 || layer.isDestroyed()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (!this.motions.containsKey(layer.gdObject)) {
            this.motions.put(layer.gdObject, new GDEventForces.Motion());
        }
        let motion = this.motions.get(layer.gdObject);
        ;
        let distance = speed * Number(elapsed) / 1000.0;
        ;
        this.advance(layer, motion, Math.cos(Math.toRadians(degrees)) * distance, Math.sin(Math.toRadians(degrees)) * distance, elapsed);
    }
    component(layer, horizontal, frame) {
        let motion = this.motions.get(layer.gdObject);
        ;
        if (motion ==
            null) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return 0;
        }
        let base = (horizontal ? motion.vx : motion.vy);
        ;
        if (motion.impulseFrame != frame) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return base;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return base + ((horizontal ? motion.frameX : motion.frameY));
    }
    impulseXY(...args) {
        if (args.length === 5 && typeof args[1] === 'number' && typeof args[2] === 'number' && typeof args[3] === 'number' && typeof args[4] === 'number')
            return this.impulseXY$overload2(args[0], args[1], args[2], args[3], args[4]);
        if (args.length === 4 && typeof args[1] === 'number' && typeof args[2] === 'number' && typeof args[3] === 'number')
            return this.impulseXY$overload1(args[0], args[1], args[2], args[3]);
        throw new TypeError('No matching overload: impulseXY');
    }
    impulseXY$overload1(layer, vx, vy, elapsed) {
        this.moveBy(layer, vx * Number(elapsed) / 1000.0, vy * Number(elapsed) / 1000.0, elapsed);
    }
    impulseXY$overload2(layer, vx, vy, elapsed, frame) {
        this.impulseXY$overload1(layer, vx, vy, elapsed);
        let motion = this.motions.get(layer.gdObject);
        ;
        if (motion.impulseFrame != frame) {
            motion.frameX = 0;
            motion.frameY = 0;
            motion.impulseFrame = frame;
        }
        motion.frameX += vx;
        motion.frameY += vy;
    }
    moveBy(layer, dx, dy, elapsed) {
        if (!this.motions.containsKey(layer.gdObject)) {
            this.motions.put(layer.gdObject, new GDEventForces.Motion());
        }
        this.advance(layer, this.motions.get(layer.gdObject), dx, dy, elapsed);
    }
    //@Throws(Exception.constructor)
    rotate(layer, degrees) {
        if (!this.motions.containsKey(layer.gdObject)) {
            this.motions.put(layer.gdObject, new GDEventForces.Motion());
        }
        let motion = this.motions.get(layer.gdObject);
        ;
        motion.angleFraction += degrees;
        let turn = jr$l2i(jr$d2l(Math.round(motion.angleFraction)));
        ;
        motion.angleFraction -= turn;
        if (turn != 0) {
            layer.gdObject.setAngle$overload2(((layer.gdObject.Angle$overload2() + turn) << 16 >> 16), layer);
        }
    }
    advance(layer, motion, x, y, elapsed) {
        motion.xFraction += x;
        motion.yFraction += y;
        let dx = jr$l2i(jr$d2l(Math.round(motion.xFraction)));
        ;
        let dy = jr$l2i(jr$d2l(Math.round(motion.yFraction)));
        ;
        motion.xFraction -= dx;
        motion.yFraction -= dy;
        layer.setPosition((layer.getXP() + dx | 0), (layer.getYP() + dy | 0), layer.getZP());
        layer.updateGDObject(elapsed);
    }
    //@Throws(Exception.constructor)
    step(layers, elapsed) {
        if (elapsed <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        for (let i = 0; i < layers.size(); i++) {
            let layer = layers.get(i);
            ;
            if (!this.motions.containsKey(layer.gdObject) || layer.isDestroyed()) {
                continue;
            }
            let motion = this.motions.get(layer.gdObject);
            ;
            this.advance(layer, motion, motion.vx * Number(elapsed) / 1000.0, motion.vy * Number(elapsed) / 1000.0, elapsed);
        }
    }
    reset() {
        this.motions.clear();
    }
}
//inner= member=true isStatic=static
GDEventForces.Motion = class Motion extends Object {
    constructor() {
        /*Static stuff is not allowed for TypeScript inner classes*/ /**/
        super(...arguments);
        this.vx = 0.0;
        this.vy = 0.0;
        this.xFraction = 0.0;
        this.yFraction = 0.0;
        this.angleFraction = 0.0;
        this.impulseFrame = -1;
        this.frameX = 0.0;
        this.frameY = 0.0;
    }
};
