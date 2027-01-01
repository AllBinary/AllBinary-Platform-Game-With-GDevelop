/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList
import { HashSet } from '../../../../java/util/HashSet.js';
//not GWT import const HashSet
import { WeakHashMap } from '../../../../java/util/WeakHashMap.js';
//sameFolderImports - not GWT import - same folder const GDInstructionVariables
//import { SceneTransition } from './SceneTransition.js';
//sameFolderImports - not GWT import - same folder const SceneTransition
//import { Transition } from './Transition.js';
//sameFolderImports - not GWT import - same folder const Transition
//import { VariableTransition } from './VariableTransition.js';
//sameFolderImports - not GWT import - same folder const VariableTransition
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
const jr$fround = globalThis.Math.fround;
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$ladd(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a + b;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) + jr$big(b)); }
function jr$long(a) { const b = globalThis.BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lsub(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a - b;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) - jr$big(b)); }
function jr$null() { throw new TypeError('null'); }
function jr$num(a) { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.doubleValue ? a.doubleValue() : a.longValue ? a.longValue() : a.valueOf(); }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
// Updates position relative to the layer's current position, including camera scrolling. 
export class GDPositionTweens extends Object {
    constructor() {
        super(...arguments);
        this.lockObject = {};
        this.active = new ArrayList();
        this.sceneTransitions = new ArrayList();
        this.cameraTransitions = new ArrayList();
        this.completed = new WeakHashMap();
    }
    static eased(t, easing) {
        let progress = 0.0;
        ;
        if (("swingFrom" === easing) || ("easeInBack" === easing)) {
            progress = t * t * (2.70158 * t - 1.70158);
        }
        else if (("swingTo" === easing) || ("easeOutBack" === easing)) {
            let u = t - 1;
            ;
            progress = u * u * (2.70158 * u + 1.70158) + 1;
        }
        else if (("bouncePast" === easing)) {
            let center = (t < 1 / 2.75 ? 0 : (t < 2 / 2.75 ? 1.5 : (t < 2.5 / 2.75 ? 2.25 : 2.625)));
            ;
            let distance = 2.75 * t - center;
            ;
            progress = (center == 0 ? distance * distance : ((center == 1.5 ? 1.25 : (center == 2.25 ? 1.0625 : 1.015625))) - distance * distance);
        }
        else if (("easeOutQuad" === easing)) {
            progress = t * (2 - t);
        }
        else if (("easeInOutQuad" === easing)) {
            progress = (t < 0.5 ? 2 * t * t : 1 - 2 * (1 - t) * (1 - t));
        }
        else if (("easeInOutCubic" === easing)) {
            progress = (t < 0.5 ? 4 * t * t * t : 1 - 4 * (1 - t) * (1 - t) * (1 - t));
        }
        else if (("easeInOutSine" === easing)) {
            progress = (1 - Math.cos(t * Math.PI)) / 2;
        }
        else if (("easeOutSine" === easing)) {
            progress = Math.sin(t * Math.PI / 2);
        }
        else if (("easeOutExpo" === easing)) {
            progress = (t >= 1 ? 1 : 1 - Math.pow(2, -10 * t));
        }
        else if (("easeOutCubic" === easing)) {
            let inverse = 1 - t;
            ;
            progress = 1 - inverse * inverse * inverse;
        }
        else if (("easeInCirc" === easing)) {
            progress = 1 - Math.sqrt(Math.max(0, 1 - t * t));
        }
        else if (("easeInCubic" === easing)) {
            progress = t * t * t;
        }
        else {
            progress = t;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return progress;
    }
    startCamera(state, name, layer, x, y, easing, duration) {
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 
        //mutex.withLock
        for (let i = this.cameraTransitions.length - 1 | 0; i >= 0; i--) {
            let prior = this.cameraTransitions.get(i);
            ;
            if ((prior.name === name) || (prior.layer === layer)) {
                this.cameraTransitions.removeByIndex(i);
            }
        }
        let camera = new GDPositionTweens.CameraTransition(state, name, layer, x, y, easing, duration);
        ;
        if (!camera.update(camera.start)) {
            this.cameraTransitions.add(camera);
        }
    }
    //@Throws(Exception.constructor)
    startSceneVariable(scene, variables, name, path, target, easing, start, duration) {
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 
        //mutex.withLock
        for (let index = this.sceneTransitions.length - 1 | 0; index >= 0; index--) {
            if ((this.sceneTransitions.get(index).name === name)) {
                this.sceneTransitions.removeByIndex(index);
            }
        }
        let transition = new GDPositionTweens.SceneTransition(scene, variables, name, path, target, easing, start, duration);
        ;
        if (!transition.update(start)) {
            this.sceneTransitions.add(transition);
        }
    }
    //@Throws(Exception.constructor)
    startVariable(layer, name, path, variables, target, easing, start, duration, destroy) {
        this.schedule(new GDPositionTweens.VariableTransition(layer, name, path, variables, target, easing, start, duration, destroy));
    }
    //@Throws(Exception.constructor)
    stop(layer, name, finish) {
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 
        //mutex.withLock
        for (let index = this.active.length - 1 | 0; index >= 0; index--) {
            let item = this.active.get(index);
            ;
            if (item.layer == layer && (item.name === name)) {
                this.active.removeByIndex(index);
                if (finish && item.update(jr$ladd(item.start, item.duration))) {
                    this.complete(item);
                }
            }
        }
    }
    clear() {
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 
        //mutex.withLock
        this.active.clear();
        this.sceneTransitions.clear();
        this.cameraTransitions.clear();
        this.completed.clear();
    }
    finished(layer, name) {
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 
        //mutex.withLock
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.completed.containsKey(layer.gdObject) && this.completed.get(layer.gdObject).contains(name);
    }
    //@Throws(Exception.constructor)
    complete(transition) {
        if (transition.layer.gdObject != transition.owner || transition.layer.isDestroyed()) {
            this.completed.remove(transition.owner);
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (!this.completed.containsKey(transition.layer.gdObject)) {
            this.completed.put(transition.layer.gdObject, new HashSet());
        }
        this.completed.get(transition.layer.gdObject).add(transition.name);
    }
    progress(layer, name, now) {
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 
        //mutex.withLock
        for (const item of this.active) {
            if (item.layer == layer && item.owner == layer.gdObject && (item.name === name)) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return item.progress(now);
                ;
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return (this.finished(layer, name) ? 1.0 : 0.0);
    }
    playing(layer, name) {
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 
        //mutex.withLock
        for (const item of this.active) {
            if (item.layer == layer && item.owner == layer.gdObject && (item.name === name)) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return true;
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
    //@Throws(Exception.constructor)
    start(layer, name, horizontal, target, easing, now, duration, destroy) {
        this.schedule(new GDPositionTweens.Transition(layer, name, horizontal, target, easing, now, duration, destroy));
    }
    //@Throws(Exception.constructor)
    startSize(layer, name, width, target, easing, now, duration, destroy) {
        let item = new GDPositionTweens.Transition(layer, name, width, target, easing, now, duration, destroy);
        ;
        item.resizing = true;
        item.initialSize = (width ? layer.gdObject.width : layer.gdObject.height);
        item.distance = target - item.initialSize;
        this.schedule(item);
    }
    //@Throws(Exception.constructor)
    startOpacity(layer, name, target, easing, now, duration, destroy) {
        let transition = new GDPositionTweens.Transition(layer, name, true, layer.getXP(), easing, now, duration, destroy);
        ;
        transition.alpha = true;
        transition.initialOpacity = layer.gdObject.opacity;
        transition.distance = Math.max(0, Math.min(255, target)) - transition.initialOpacity;
        this.schedule(transition);
    }
    //@Throws(Exception.constructor)
    startScale(layer, name, x, y, easing, now, duration, destroy) {
        let transition = new GDPositionTweens.Transition(layer, name, true, layer.getXP(), easing, now, duration, destroy);
        ;
        transition.scaling = true;
        transition.initialScaleX = layer.gdObject.scaleX;
        transition.initialScaleY = layer.gdObject.scaleY;
        transition.distance = x - transition.initialScaleX;
        transition.otherDistance = y - transition.initialScaleY;
        layer.setScalable();
        this.schedule(transition);
    }
    //@Throws(Exception.constructor)
    startAngle(layer, name, target, easing, now, duration, destroy) {
        let transition = new GDPositionTweens.Transition(layer, name, true, layer.getXP(), easing, now, duration, destroy);
        ;
        transition.angular = true;
        transition.initialAngle = layer.gdObject.Angle$overload2();
        transition.distance = target - transition.initialAngle;
        this.schedule(transition);
    }
    //@Throws(Exception.constructor)
    startPosition(layer, name, x, y, easing, now, duration, destroy) {
        let transition = new GDPositionTweens.Transition(layer, name, true, x, easing, now, duration, destroy);
        ;
        transition.otherDistance = y - layer.getYP();
        this.schedule(transition);
    }
    //@Throws(Exception.constructor)
    schedule(next) {
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 
        //mutex.withLock
        for (let index = this.active.length - 1 | 0; index >= 0; index--) {
            let item = this.active.get(index);
            ;
            if (item.layer == next.layer && (item.name === next.name)) {
                this.active.removeByIndex(index);
            }
        }
        if (this.completed.containsKey(next.layer.gdObject)) {
            this.completed.get(next.layer.gdObject).remove(next.name);
        }
        if (next.update(next.start)) {
            this.complete(next);
        }
        else {
            this.active.add(next);
        }
    }
    //@Throws(Exception.constructor)
    update(now) {
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 
        //mutex.withLock
        for (let index = this.cameraTransitions.length - 1 | 0; index >= 0; index--) {
            if (this.cameraTransitions.get(index).update(now)) {
                this.cameraTransitions.removeByIndex(index);
            }
        }
        for (let index = this.sceneTransitions.length - 1 | 0; index >= 0; index--) {
            if (this.sceneTransitions.get(index).update(now)) {
                this.sceneTransitions.removeByIndex(index);
            }
        }
        for (let index = this.active.length - 1 | 0; index >= 0; index--) {
            let transition = this.active.get(index);
            ;
            if (transition.update(now)) {
                this.active.removeByIndex(index);
                this.complete(transition);
            }
        }
    }
}
//inner= member=true isStatic=static
GDPositionTweens.CameraTransition = class CameraTransition extends Object {
    constructor(state, name, layer, x, y, easing, duration) {
        super();
        this.state = state;
        this.name = name;
        this.layer = layer;
        this.easing = easing;
        this.fromX = state.cameraLeft(layer);
        this.fromY = state.cameraTop(layer);
        this.toX = x;
        this.toY = y;
        this.start = state.sceneTime();
        this.duration = duration;
    }
    update(now) {
        let t = (this.duration <= 0 ? 1 : Math.max(0, Math.min(1, Number(jr$lsub(now, this.start)) / Number(this.duration))));
        ;
        let progress = (t >= 1 ? 1 : GDPositionTweens.eased(t, this.easing));
        ;
        this.state.centerWorldView(this.layer, jr$l2i(jr$d2l(Math.round(this.fromX + (this.toX - this.fromX) * progress))), jr$l2i(jr$d2l(Math.round(this.fromY + (this.toY - this.fromY) * progress))));
        //if statement needs to be on the same line and ternary does not work the same way.
        return t >= 1;
    }
};
//inner= member=true isStatic=static
GDPositionTweens.SceneTransition = class SceneTransition extends Object {
    constructor(scene, variables, name, path, target, easing, start, duration) {
        super();
        this.scene = scene;
        this.variables = variables;
        this.name = name;
        this.path = path;
        this.target = target;
        this.easing = easing;
        this.start = start;
        this.duration = duration;
        let value = variables.get(scene, path);
        ;
        this.initial = (((value) => typeof value === 'number' || typeof value === 'bigint' || value instanceof globalThis.Object && typeof value.doubleValue === 'function')(value) ? jr$num(value) : 0);
    }
    //@Throws(Exception.constructor)
    update(now) {
        let t = (this.duration <= 0 ? 1 : Math.min(1, Math.max(0, Number(jr$lsub(now, this.start)) / Number(this.duration))));
        ;
        let value = (t >= 1 ? this.target : this.initial + (this.target - this.initial) * GDPositionTweens.eased(t, this.easing));
        ;
        this.variables.set(this.scene, this.path, value);
        //if statement needs to be on the same line and ternary does not work the same way.
        return t >= 1;
    }
};
//inner= member=true isStatic=static
GDPositionTweens.Transition = class Transition extends Object {
    constructor(layer, name, horizontal, target, easing, start, duration, destroy) {
        super();
        this.distance = 0.0;
        this.angular = false;
        this.resizing = false;
        this.scaling = false;
        this.initialScaleX = 0.0;
        this.initialScaleY = 0.0;
        this.initialSize = 0;
        this.alpha = false;
        this.initialOpacity = 0.0;
        this.initialAngle = 0;
        this.advanced = 0;
        this.otherDistance = 0.0;
        this.otherAdvanced = 0;
        this.layer = layer;
        this.owner = layer.gdObject;
        this.name = name;
        this.horizontal = horizontal;
        this.distance = target - ((horizontal ? layer.getXP() : layer.getYP()));
        this.easing = easing;
        this.start = start;
        this.duration = duration;
        this.destroy = destroy;
    }
    progress(now) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (this.duration <= 0 ? 1.0 : Math.max(0, Math.min(1, Number(jr$lsub(now, this.start)) / Number(this.duration))));
    }
    //@Throws(Exception.constructor)
    update(now) {
        if (this.layer.gdObject != this.owner || this.layer.isDestroyed()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return true;
        }
        let t = this.progress(now);
        ;
        this.apply(GDPositionTweens.eased(t, this.easing));
        if (t >= 1 && this.destroy) {
            this.layer.setDestroyed(true);
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return t >= 1;
    }
    //@Throws(Exception.constructor)
    apply(progress) {
        let amount = jr$l2i(jr$d2l(Math.round(this.distance * progress)));
        ;
        let delta = amount - this.advanced | 0;
        ;
        this.advanced = amount;
        let otherAmount = jr$l2i(jr$d2l(Math.round(this.otherDistance * progress)));
        ;
        let otherDelta = otherAmount - this.otherAdvanced | 0;
        ;
        this.otherAdvanced = otherAmount;
        if (this.scaling) {
            this.owner.scaleX = jr$fround(this.initialScaleX + this.distance * progress);
            this.owner.scaleY = jr$fround(this.initialScaleY + this.otherDistance * progress);
            this.layer.updateGDObject(0);
        }
        else if (this.resizing) {
            let dimension = Math.max(0, (this.initialSize + amount | 0));
            ;
            this.layer.gdObject.updateSize((this.horizontal ? dimension : this.layer.gdObject.width), (this.horizontal ? this.layer.gdObject.height : dimension));
            this.layer.updateSize();
        }
        else if (this.alpha) {
            this.layer.gdObject.opacity = jr$fround(this.initialOpacity + this.distance * progress);
            this.layer.updateGDObject(0);
        }
        else if (this.angular) {
            if (delta != 0) {
                this.layer.gdObject.setAngle$overload2(((this.initialAngle + amount) << 16 >> 16), this.layer);
            }
        }
        else if (delta != 0 || otherDelta != 0) {
            this.layer.setPosition((this.layer.getXP() + ((this.horizontal ? delta : otherDelta)) | 0), (this.layer.getYP() + ((this.horizontal ? otherDelta : delta)) | 0), this.layer.getZP());
            this.layer.updateGDObject(0);
        }
    }
};
//inner= member=true isStatic=static
GDPositionTweens.VariableTransition = class VariableTransition extends GDPositionTweens.Transition {
    constructor(layer, name, path, variables, target, easing, start, duration, destroy) {
        super(layer, name, true, layer.getXP(), easing, start, duration, destroy);
        //For kotlin this is before the body of the constructor.
        this.variables = variables;
        this.path = path;
        this.target = target;
        let value = variables.get(this.owner, path);
        ;
        this.initial = (((value) => typeof value === 'number' || typeof value === 'bigint' || value instanceof globalThis.Object && typeof value.doubleValue === 'function')(value) ? jr$num(value) : 0.0);
    }
    //@Throws(Exception.constructor)
    apply(progress) {
        this.variables.set(this.owner, this.path, (progress == 1.0 ? this.target : this.initial + (this.target - this.initial) * progress));
    }
};
