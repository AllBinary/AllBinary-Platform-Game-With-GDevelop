/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { ArrayList } from '../../../../java/util/ArrayList.js';
//sameFolderImports - not GWT import - same folder const GDExtensionObjectList
function jr$big(a) { return globalThis.BigInt(a); }
function jr$long(a) { const b = globalThis.BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lsub(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a - b;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) - jr$big(b)); }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
// Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 
export class GDObjectSpawner extends Object {
    constructor() {
        super(...arguments);
        this.children = new ArrayList();
        this.maximum = 0;
        this.offsetX = 0;
        this.offsetY = 0;
        this.last = 0;
        this.full = false;
        this.unlimited = false;
        this.capacity_ = 0;
        this.period_ = 0.0;
        this.spawned = false;
    }
    configure(period, capacity, maximum, offsetX, offsetY, unlimited) {
        this.period_ = period;
        this.capacity_ = capacity;
        this.maximum = maximum;
        this.offsetX = offsetX;
        this.offsetY = offsetY;
        this.unlimited = unlimited;
    }
    capacity() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.capacity_;
    }
    period() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.period_;
    }
    active() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.children.length;
        ;
    }
    //@Throws(Exception.constructor)
    spawn(state, owner, target) {
        this.spawned = false;
        let now = state.sceneTime();
        ;
        for (let i = this.children.length - 1 | 0; i >= 0; i--) {
            let child = this.children.get(i);
            ;
            if (child.isDestroyed() || !target.instances.contains(child)) {
                this.children.removeByIndex(i);
            }
        }
        if (this.maximum > 0 && this.children.length >= this.maximum) {
            this.full = true;
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.full || now < this.last) {
            this.last = now;
            this.full = false;
        }
        if ((!this.unlimited && this.capacity_ <= 0) || jr$lsub(now, this.last) <= 1000 * this.period_) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let child = target.create(state, (owner.gdObject.BoundingBoxCenterX() + this.offsetX | 0), (owner.gdObject.BoundingBoxCenterY() + this.offsetY | 0), owner.gdObject.gdLayerName);
        ;
        child.linkedGDGameLayerList.add(owner);
        owner.linkedGDGameLayerList.add(child);
        this.children.add(child);
        if (!this.unlimited) {
            this.capacity_ = this.capacity_ - 1 | 0;
        }
        this.last = now;
        this.spawned = true;
    }
}
