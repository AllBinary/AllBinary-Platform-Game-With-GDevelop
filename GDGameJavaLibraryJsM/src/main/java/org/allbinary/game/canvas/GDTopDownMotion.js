/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList
import { HashMap } from '../../../../java/util/HashMap.js';
//not GWT import const HashMap
import { WeakHashMap } from '../../../../java/util/WeakHashMap.js';
//not GWT import const WeakHashMap
import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
const jr$imul = globalThis.Math.imul;
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$lmax(a, b) { return a >= b ? a : b; }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$seqi(a, b) { return b != null && a.length === b.length && (a === b || a.toUpperCase().toLowerCase() === b.toUpperCase().toLowerCase()); }
// Top-down controls integrated in seconds, retaining subpixel motion between frames. 
export class GDTopDownMotion extends Object {
    constructor() {
        super(...arguments);
        this.motions = new WeakHashMap();
        this.bounds = new HashMap();
    }
    static stoppingCell(position, speed, deceleration, cellSize, offset) {
        let distance = (deceleration > 0 ? speed * Math.abs(speed) / (2 * deceleration) : 0);
        ;
        let index = ((position - offset | 0) + distance) / cellSize;
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return offset + jr$imul(cellSize, jr$d2i((speed < 0 ? Math.floor(index) : Math.ceil(index)))) | 0;
    }
    static arrivalVelocity(distance, limit, deceleration, dt) {
        if (dt <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return 0;
        }
        let speed = (deceleration > 0 ? Math.min(limit, Math.sqrt(2 * deceleration * (Math.abs(distance) | 0))) : limit);
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.copySign(Math.min(speed, (Math.abs(distance) | 0) / dt), distance);
        ;
    }
    reset() {
        this.motions.clear();
        this.bounds.clear();
    }
    grid(layer, cellSize, offsetX, offsetY) {
        let motion = this.motion(layer);
        ;
        motion.cellSize = cellSize;
        motion.offsetX = offsetX;
        motion.offsetY = offsetY;
    }
    usesGrid(layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.motions.containsKey(layer) && this.motions.get(layer).cellSize > 0;
    }
    velocity(layer, horizontal) {
        let motion = this.motion(layer);
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return (horizontal ? motion.vx : motion.vy);
    }
    angle(layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.motion(layer).movementAngle;
    }
    //@Throws(Exception.constructor)
    animateDirection(layer, prefix, directions, offset) {
        let body = this.motion(layer);
        ;
        if (directions < 1 || !this.moving(layer)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let degrees = Math.toDegrees(Math.atan2(body.vy, body.vx)) - offset;
        ;
        let heading = Math.floorMod(jr$l2i(jr$d2l(Math.round(degrees * directions / 360.0))), directions);
        ;
        let animation = layer.gdObject.getAnimation(prefix + heading);
        ;
        if (layer.gdObject.setAnimation(animation)) {
            layer.resetAnimation();
        }
    }
    active(layer, state, behavior) {
        if (state.enabled(layer, behavior)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return true;
        }
        let body = this.motion(layer);
        ;
        body.controls = 0;
        body.vx = 0;
        body.vy = 0;
        body.remainderX = 0;
        body.remainderY = 0;
        body.brakingX = false;
        body.brakingY = false;
        body.barriers.clear();
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
    usePixelIsometry(layer) {
        this.motion(layer).pixelIsometric = true;
    }
    needsBounds() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.bounds.isEmpty();
        ;
    }
    registerBounds(name, animation, originX, originY, polygons) {
        let rectangles = new ArrayList();
        ;
        for (const points of polygons) {
            if (points.length < 6) {
                continue;
            }
            let left = points[0];
            ;
            let right = left;
            ;
            let top = points[1];
            ;
            let bottom = top;
            ;
            for (let i = 2; i < points.length; i = i + 2 | 0) {
                left = Math.min(left, points[i]);
                right = Math.max(right, points[i]);
                top = Math.min(top, points[i + 1]);
                bottom = Math.max(bottom, points[i + 1]);
            }
            if (right > left && bottom > top) {
                rectangles.add([jr$d2i(Math.floor(left - originX)), jr$d2i(Math.floor(top - originY)), jr$d2i(Math.ceil(right - originX)), jr$d2i(Math.ceil(bottom - originY))]);
            }
        }
        this.bounds.put(name + "/" + animation, rectangles.toArray(new Array(0).fill(null)));
    }
    motion(layer) {
        if (!this.motions.containsKey(layer)) {
            this.motions.put(layer, new GDTopDownMotion.Motion());
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.motions.get(layer);
        ;
    }
    movingAround(layer, center, tolerance) {
        if (!this.moving(layer)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        let body = this.motion(layer);
        ;
        let delta = Math.toDegrees(Math.atan2(body.vy, body.vx)) - center;
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.abs(Math.IEEEremainder(delta, 360.0)) <= tolerance;
    }
    moving(layer) {
        let body = this.motions.get(layer);
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return body !=
            null
            && (body.vx != 0 || body.vy != 0);
    }
    remappedControls(layer, state, behavior, up, left, down, right) {
        if (!state.enabled(layer, behavior)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (!(up.length === 0) && state.held(up)) {
            this.control(layer, "Up");
        }
        if (!(left.length === 0) && state.held(left)) {
            this.control(layer, "Left");
        }
        if (!(down.length === 0) && state.held(down)) {
            this.control(layer, "Down");
        }
        if (!(right.length === 0) && state.held(right)) {
            this.control(layer, "Right");
        }
    }
    control(layer, name) {
        let body = this.motion(layer);
        ;
        if (jr$seqi("Left", name)) {
            body.controls = body.controls | 1;
        }
        if (jr$seqi("Right", name)) {
            body.controls = body.controls | 2;
        }
        if (jr$seqi("Up", name)) {
            body.controls = body.controls | 4;
        }
        if (jr$seqi("Down", name)) {
            body.controls = body.controls | 8;
        }
    }
    useNavigationCollision(layer) {
        this.motion(layer).navigationCollision = true;
    }
    separate(layer, obstacle) {
        let body = this.motion(layer);
        ;
        if (!body.barriers.contains(obstacle)) {
            body.barriers.add(obstacle);
        }
        this.pushOut(layer, obstacle, body);
    }
    pushOut(layer, obstacle, body) {
        let surfaces = obstacle.tileSurfaces;
        ;
        if (surfaces != GDGameLayer.NO_TILE_SURFACES) {
            for (let i = 0; i < surfaces.length; i = i + 4 | 0) {
                this.separateRectangle(layer, body, (obstacle.getXP() + surfaces[i] | 0), (obstacle.getYP() + surfaces[i + 1] | 0), (obstacle.getXP() + surfaces[i + 2] | 0), (obstacle.getYP() + surfaces[i + 3] | 0));
            }
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let key = obstacle.gdObject.name + "/" + obstacle.gdObject.animation;
        ;
        if (this.bounds.containsKey(key)) {
            for (const rectangle of this.bounds.get(key)) {
                this.separateRectangle(layer, body, (obstacle.getXP() + rectangle[0] | 0), (obstacle.getYP() + rectangle[1] | 0), (obstacle.getXP() + rectangle[2] | 0), (obstacle.getYP() + rectangle[3] | 0));
            }
        }
        else {
            this.separateRectangle(layer, body, obstacle.getXP(), obstacle.getYP(), (obstacle.getXP() + obstacle.gdObject.width | 0), (obstacle.getYP() + obstacle.gdObject.height | 0));
        }
    }
    separateRectangle(layer, body, minX, minY, maxX, maxY) {
        let x = layer.getXP();
        ;
        let y = layer.getYP();
        ;
        let key = layer.gdObject.name + "/" + layer.gdObject.animation;
        ;
        let shapes = this.bounds.get(key);
        ;
        if (shapes !=
            null) {
            for (const shape of shapes) {
                this.resolveOverlap(layer, body, (layer.getXP() + shape[2] - minX | 0), (maxX - layer.getXP() - shape[0] | 0), (layer.getYP() + shape[3] - minY | 0), (maxY - layer.getYP() - shape[1] | 0));
            }
        }
        else {
            this.resolveOverlap(layer, body, (x + layer.gdObject.width - minX | 0), (maxX - x | 0), (y + layer.gdObject.height - minY | 0), (maxY - y | 0));
        }
    }
    resolveOverlap(layer, body, left, right, top, bottom) {
        let x = layer.getXP();
        ;
        let y = layer.getYP();
        ;
        if (left <= 0 || right <= 0 || top <= 0 || bottom <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (Math.min(left, right) < Math.min(top, bottom)) {
            layer.setPosition((x + ((left < right ? (-left | 0) : right)) | 0), y, layer.getZP());
            body.vx = 0;
            body.remainderX = 0;
        }
        else {
            layer.setPosition(x, (y + ((top < bottom ? (-top | 0) : bottom)) | 0), layer.getZP());
            body.vy = 0;
            body.remainderY = 0;
        }
        layer.updateGDObject(0);
    }
    ignoreDefaultControls(layer, ignore) {
        this.motion(layer).defaultControls = (ignore ? 0 : 1);
    }
    setting(layer, speed, initial) {
        let motion = this.motion(layer);
        ;
        let setting = (speed ? motion.speedSetting : motion.decelerationSetting);
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return (setting < 0 ? initial : setting);
    }
    configure(layer, speed, value) {
        if (speed) {
            this.motion(layer).speedSetting = Math.max(0, value);
        }
        else {
            this.motion(layer).decelerationSetting = Math.max(0, value);
        }
    }
    //@Throws(Exception.constructor)
    step(layer, state, elapsed, initialControls, diagonals, defaultSpeed, acceleration, defaultDeceleration, rotate, turnRate, offset, movementOffset) {
        let body = this.motion(layer);
        ;
        let speed = (body.speedSetting < 0 ? defaultSpeed : body.speedSetting);
        ;
        let defaults = (body.defaultControls < 0 ? initialControls : body.defaultControls == 1);
        ;
        let deceleration = (body.decelerationSetting < 0 ? defaultDeceleration : body.decelerationSetting);
        ;
        let dt = Number(jr$lmax(0, elapsed)) * 0.001;
        ;
        let keys = body.controls;
        ;
        body.controls = 0;
        let x = (((keys & 2) != 0 || defaults && state.held("Right") ? 1 : 0)) - (((keys & 1) != 0 || defaults && state.held("Left") ? 1 : 0)) | 0;
        ;
        let y = (!diagonals && x != 0 ? 0 : ((((keys & 8) != 0 || defaults && state.held("Down") ? 1 : 0)) - (((keys & 4) != 0 || defaults && state.held("Up") ? 1 : 0)) | 0));
        ;
        let grid = body.cellSize > 0 && movementOffset == 0;
        ;
        let brakeX = grid && x == 0 && Math.abs(body.vx) > 0.00001;
        ;
        let brakeY = grid && y == 0 && Math.abs(body.vy) > 0.00001;
        ;
        if (brakeX && !body.brakingX) {
            body.targetX = GDTopDownMotion.stoppingCell(layer.getXP(), body.vx, deceleration, body.cellSize, body.offsetX);
        }
        if (brakeY && !body.brakingY) {
            body.targetY = GDTopDownMotion.stoppingCell(layer.getYP(), body.vy, deceleration, body.cellSize, body.offsetY);
        }
        body.brakingX = brakeX;
        body.brakingY = brakeY;
        let active = x != 0 || y != 0;
        ;
        let heading = Math.atan2(y, x) + Math.toRadians(movementOffset);
        ;
        let goalX = (active ? speed * Math.cos(heading) : 0);
        ;
        let goalY = (active ? speed * Math.sin(heading) : 0);
        ;
        let difference = Math.hypot(goalX - body.vx, goalY - body.vy);
        ;
        let limit = dt * ((active ? acceleration : deceleration));
        ;
        if (difference <= limit) {
            body.vx = goalX;
            body.vy = goalY;
        }
        else {
            body.vx += (goalX - body.vx) * limit / difference;
            body.vy += (goalY - body.vy) * limit / difference;
        }
        if (brakeX) {
            body.vx = GDTopDownMotion.arrivalVelocity((body.targetX - layer.getXP() | 0), speed, deceleration, dt);
            if (!diagonals) {
                body.vy = 0;
            }
        }
        if (brakeY) {
            body.vy = GDTopDownMotion.arrivalVelocity((body.targetY - layer.getYP() | 0), speed, deceleration, dt);
            if (!diagonals) {
                body.vx = 0;
            }
        }
        if (!this.moving(layer)) {
            body.barriers.clear();
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        body.movementAngle = Math.toDegrees(Math.atan2(body.vy, body.vx));
        if (body.pixelIsometric) {
            let projected = Math.sqrt(0.5) * dt;
            ;
            body.remainderX += (body.vx - body.vy) * projected;
            body.remainderY += (body.vx + body.vy) * projected * 0.5;
        }
        else {
            body.remainderX += body.vx * dt;
            body.remainderY += body.vy * dt;
        }
        let dx = jr$d2i(body.remainderX);
        ;
        let dy = jr$d2i(body.remainderY);
        ;
        body.remainderX -= dx;
        body.remainderY -= dy;
        if (rotate) {
            let diff = Math.IEEEremainder(Math.toDegrees(Math.atan2(body.vy, body.vx)) + offset - layer.gdObject.Angle$overload2(), 360);
            ;
            body.remainderAngle += Math.max(-turnRate * dt, Math.min(diff, turnRate * dt));
            let change = jr$d2i(body.remainderAngle);
            ;
            body.remainderAngle -= change;
            if (change != 0) {
                layer.gdObject.setAngle$overload2(((layer.gdObject.Angle$overload2() + change) << 16 >> 16), layer);
            }
        }
        if (brakeX && (layer.getXP() + dx | 0) == body.targetX) {
            body.vx = 0;
            body.remainderX = 0;
        }
        if (brakeY && (layer.getYP() + dy | 0) == body.targetY) {
            body.vy = 0;
            body.remainderY = 0;
        }
        let nextX = layer.getXP() + dx | 0;
        ;
        let nextY = layer.getYP() + dy | 0;
        ;
        if (body.navigationCollision && !state.navigation.traversable(nextX, nextY)) {
            if (state.navigation.traversable(nextX, layer.getYP())) {
                nextY = layer.getYP();
            }
            else if (state.navigation.traversable(layer.getXP(), nextY)) {
                nextX = layer.getXP();
            }
            else {
                nextX = layer.getXP();
                nextY = layer.getYP();
            }
        }
        body.navigationCollision = false;
        layer.setPosition(nextX, nextY, layer.getZP());
        layer.updateGDObject(elapsed);
        for (const barrier of body.barriers) {
            if (!barrier.isDestroyed()) {
                this.pushOut(layer, barrier, body);
            }
        }
        body.barriers.clear();
    }
}
//inner= member=true isStatic=static
GDTopDownMotion.Motion = class Motion extends Object {
    constructor() {
        /*Static stuff is not allowed for TypeScript inner classes*/ /**/
        super(...arguments);
        this.vx = 0.0;
        this.vy = 0.0;
        this.remainderX = 0.0;
        this.remainderY = 0.0;
        this.remainderAngle = 0.0;
        this.movementAngle = 0.0;
        this.speedSetting = -1;
        this.decelerationSetting = -1;
        this.defaultControls = -1;
        this.controls = 0;
        this.cellSize = 0;
        this.offsetX = 0;
        this.offsetY = 0;
        this.brakingX = false;
        this.brakingY = false;
        this.pixelIsometric = false;
        this.navigationCollision = false;
        this.targetX = 0;
        this.targetY = 0;
        this.barriers = new ArrayList();
    }
};
