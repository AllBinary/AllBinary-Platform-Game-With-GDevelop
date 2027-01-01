/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
import { Math } from '../../../../java/lang/Math.js';
import { ArrayList } from '../../../../java/util/ArrayList.js';
//sameFolderImports - not GWT import - same folder const GDExtensionObjectList
function jr$big(a) { return globalThis.BigInt(a); }
const jr$fround = globalThis.Math.fround;
const jr$imul = globalThis.Math.imul;
function jr$lmul(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a * b + 0;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) * jr$big(b)); }
function jr$long(a) { const b = globalThis.BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$rem(a, b) { if (b === 0)
    jr$zero(); return a % b | 0; }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$zero() { var _a, _b; const type = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.ArithmeticException; if (type)
    throw new type("/ by zero"); const e = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Per-emitter history in update frames, independent of render frequency. 
export class GDShadowClones extends Object {
    static scale(value, end, ratio, copyScale, copyFlip) {
        let magnitude = (end != 1 ? Math.abs(value) * (1 - ratio) + end * ratio : (copyScale ? Math.abs(value) : 1));
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$fround((copyFlip && value < 0 ? -magnitude : magnitude));
    }
    constructor(owner) {
        super();
        this.clones = new ArrayList();
        this.history = new ArrayList();
        this.head = 0;
        this.owner = owner;
    }
    //@Throws(Exception.constructor)
    trim(count) {
        while (this.clones.length > count) {
            let clone = this.clones.removeByIndex((this.clones.length - 1 | 0));
            ;
            this.owner.linkedGDGameLayerList.remove(clone);
            clone.linkedGDGameLayerList.remove(this.owner);
            if (!clone.isDestroyed()) {
                clone.setDestroyed(true);
            }
        }
    }
    //@Throws(Exception.constructor)
    expired() {
        if (!this.owner.isDestroyed()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        this.trim(0);
        //if statement needs to be on the same line and ternary does not work the same way.
        return true;
    }
    //@Throws(Exception.constructor)
    animate(state, factory, count, gap, start, end, targetScale, scaleX, scaleY, angle, animation, frame, horizontal, vertical) {
        if (count < 0 || gap < 0 || jr$lmul(count, Math.max(gap, 1)) >= 2.147483647E9) {
            throw new IllegalArgumentException("Invalid shadow history size");
        }
        let source = this.owner.gdObject;
        ;
        let size = jr$imul(count, gap) + 1 | 0;
        ;
        if (this.history.length != size) {
            this.history.clear();
            this.head = 0;
            for (let i = 0; i < size; i++) {
                let initial = new GDShadowClones.Pose();
                ;
                initial.read(this.owner);
                this.history.add(initial);
            }
        }
        this.history.get(this.head).read(this.owner);
        this.trim(count);
        let lastOpacity = Math.max(end, (start - end) / (count + 1 | 0));
        ;
        let lastScale = Math.max(targetScale, 1.0 / (count + 1 | 0));
        ;
        for (let i = 0; i < count; i++) {
            let pose = this.history.get(jr$rem((this.head + size - jr$imul((i + 1), gap)) | 0, size));
            ;
            if (this.clones.length == i || this.clones.get(i).isDestroyed()) {
                let next = factory.create(state, pose.x, pose.y, source.gdLayerName);
                ;
                if (this.clones.length == i) {
                    this.clones.add(next);
                }
                else {
                    this.owner.linkedGDGameLayerList.remove(this.clones.set(i, next));
                }
                this.owner.linkedGDGameLayerList.add(next);
                next.linkedGDGameLayerList.add(this.owner);
                next.gdObject.zOrder = source.zOrder - 1 | 0;
                next.moveDXYZ(0, 0, (next.gdObject.zOrder - next.getZP() | 0));
                state.updateDepth(next);
            }
            let clone = this.clones.get(i);
            ;
            let anyType = clone.gdObject;
            ;
            let ratio = (i + 1.0) / count;
            ;
            clone.setPosition(pose.x, pose.y, anyType.zOrder);
            anyType.opacity = jr$fround(source.opacity * (start * (1 - ratio) + lastOpacity * ratio));
            anyType.scaleX = GDShadowClones.scale(pose.scaleX, lastScale, ratio, scaleX, horizontal);
            anyType.scaleY = GDShadowClones.scale(pose.scaleY, lastScale, ratio, scaleY, vertical);
            if (angle) {
                anyType.setAngle$overload2(pose.angle, clone);
            }
            if (animation && anyType.setAnimationByIndex(pose.animation)) {
                clone.resetAnimation();
            }
            if (frame) {
                clone.pauseAnimation();
                clone.changeFrame(pose.frame);
            }
            clone.updateGDObject(0);
        }
        this.head = jr$rem((this.head + 1) | 0, size);
    }
}
//inner= member=true isStatic=static
GDShadowClones.Pose = class Pose extends Object {
    constructor() {
        /*Static stuff is not allowed for TypeScript inner classes*/ /**/
        super(...arguments);
        this.x = 0;
        this.y = 0;
        this.angle = 0;
        this.scaleX = 0.0;
        this.scaleY = 0.0;
        this.animation = 0;
        this.frame = 0;
    }
    read(owner) {
        let anyType = owner.gdObject;
        ;
        this.x = anyType.X();
        this.y = anyType.Y();
        this.angle = anyType.Angle$overload2();
        this.scaleX = anyType.scaleX;
        this.scaleY = anyType.scaleY;
        this.animation = anyType.animation;
        this.frame = owner.getIndexedAnimationInterface().getFrame();
    }
};
