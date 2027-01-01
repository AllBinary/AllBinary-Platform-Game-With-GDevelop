/* Generated Code Do Not Modify */
var _a, _b;
var _c;
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
import { Integer } from '../../../../java/lang/Integer.js';
//import { Double } from '../../../../java/lang/Double.js';
const Double = ((_c = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.Double) !== null && _c !== void 0 ? _c : class {
});
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList
import { IdentityHashMap } from '../../../../java/util/IdentityHashMap.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
//import { Profile } from './Profile.js';
//sameFolderImports - not GWT import - same folder const Profile
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$lmin(a, b) { return a <= b ? a : b; }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
// Fixed-step ground and air motion on a Tiled polygon profile. 
export class GDHedgehogMotion extends Object {
    constructor() {
        super(...arguments);
        this.bodies = new IdentityHashMap();
    }
    static approach(value, target, change) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (value < target ? Math.min(target, value + change) : Math.max(target, value - change));
    }
    body(layer) {
        if (!this.bodies.containsKey(layer)) {
            this.bodies.put(layer, new GDHedgehogMotion.Body(layer));
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.bodies.get(layer);
        ;
    }
    reset() {
        this.bodies.clear();
    }
    control(layer, control) {
        let body = this.body(layer);
        ;
        if (("Left" === control)) {
            body.left = true;
        }
        else if (("Right" === control)) {
            body.right = true;
        }
        else if (("Jump" === control)) {
            body.jump = true;
        }
    }
    //@Throws(Exception.constructor)
    step(layer, state, profile, milliseconds, name, controls, gravity, jump, maxSpeed, fallLimit, acceleration, airAcceleration, friction, braking, jumpReducer, originToFoot, sensor) {
        let body = this.body(layer);
        ;
        let anyType = layer.gdObject;
        ;
        let foot = anyType.height;
        ;
        if (controls) {
            body.left = !!(body.left | state.held("Left"));
            body.right = !!(body.right | state.held("Right"));
            body.jump = !!(body.jump | state.held("Space"));
        }
        if (jr$d2l(Math.round(body.x)) != layer.getXP() || jr$d2l(Math.round(body.y)) != layer.getYP()) {
            body.x = layer.getXP();
            body.y = layer.getYP();
            body.grounded = false;
        }
        if (!body.placed) {
            body.y -= foot - originToFoot;
            body.placed = true;
        }
        let direction = ((body.right ? 1 : 0)) - ((body.left ? 1 : 0)) | 0;
        ;
        if (!body.jump && body.previousJump && body.vy < -jump * jumpReducer) {
            body.vy = -jump * jumpReducer;
        }
        let steps = Math.max(1, jr$d2i(Math.ceil(Number(jr$lmin(100, milliseconds)) / 8.0)));
        ;
        let dt = Number(jr$lmin(100, milliseconds)) * 0.001 / steps;
        ;
        for (let i = 0; i < steps; i++) {
            let bottom = body.y + foot;
            ;
            let rate = (body.grounded ? ((direction == 0 ? friction : ((body.vx * direction < 0 ? braking : acceleration)))) : airAcceleration);
            ;
            if (direction != 0 || body.grounded) {
                body.vx = GDHedgehogMotion.approach(body.vx, direction * maxSpeed, rate * dt);
            }
            if (body.grounded && body.jump && !body.previousJump) {
                body.vy = -jump;
                body.grounded = false;
            }
            let dx = body.vx * dt;
            ;
            body.x += dx;
            body.vy = Math.min(fallLimit, body.vy + gravity * dt);
            let dy = body.vy * dt;
            ;
            let snap = (body.grounded ? Math.max(3, Math.abs(dx) + 1) : 1);
            ;
            let surface = profile.support(body.x + sensor, bottom, snap, Math.max(snap, dy));
            ;
            if (body.vy >= 0 && Double.isFinite(surface)) {
                body.y = surface - foot;
                body.vy = 0;
                body.grounded = true;
            }
            else {
                body.grounded = false;
                body.y += dy;
            }
        }
        anyType.setX$overload2(jr$l2i(jr$d2l(Math.round(body.x))));
        anyType.setY$overload2(jr$l2i(jr$d2l(Math.round(body.y))));
        layer.updatePosition();
        let prefix = "__behavior." + name + ".";
        ;
        state.variables.set(anyType, prefix + "GroundSpeed", body.vx);
        state.variables.set(anyType, prefix + "SpeedX", body.vx);
        state.variables.set(anyType, prefix + "SpeedY", body.vy);
        state.variables.set(anyType, prefix + "IsOnFloor", body.grounded);
        state.variables.set(anyType, prefix + "IsJumping", !body.grounded && body.vy < 0);
        state.variables.set(anyType, prefix + "IsLeftKeyPressed", body.left);
        state.variables.set(anyType, prefix + "IsRightKeyPressed", body.right);
        body.previousJump = body.jump;
        body.left = false;
        body.right = false;
        body.jump = false;
    }
}
//inner= member=true isStatic=static
GDHedgehogMotion.Body = class Body extends Object {
    constructor(layer) {
        super();
        /*Static stuff is not allowed for TypeScript inner classes*/ /**/
        this.x = 0.0;
        this.y = 0.0;
        this.vx = 0.0;
        this.vy = 0.0;
        this.grounded = false;
        this.placed = false;
        this.left = false;
        this.right = false;
        this.jump = false;
        this.previousJump = false;
        this.x = layer.getXP();
        this.y = layer.getYP();
    }
};
//inner= member=true isStatic=static
GDHedgehogMotion.Profile = class Profile extends Object {
    constructor(encoded) {
        super();
        /*Static stuff is not allowed for TypeScript inner classes*/ /**/
        this.edges = new ArrayList();
        let index = 0;
        ;
        while (index < encoded.length) {
            let edge = new Array(4).fill(0);
            ;
            for (let i = 0; i < edge.length; i++) {
                let end = encoded.indexOf(',', index);
                ;
                edge[i] = Integer.parseInt(encoded.substring(index, end));
                index = end + 1 | 0;
            }
            this.edges.add(edge);
        }
    }
    support(x, bottom, above, below) {
        let nearest = Infinity;
        ;
        for (let i = 0; i < this.edges.length; i++) {
            let edge = this.edges.get(i);
            ;
            if (x < edge[0] || x >= edge[2]) {
                continue;
            }
            let y = edge[1] + (x - edge[0]) * (edge[3] - edge[1] | 0) / (edge[2] - edge[0] | 0);
            ;
            if (bottom - above <= y && y <= bottom + below) {
                nearest = Math.min(nearest, y);
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return nearest;
    }
};
