/*
        *
        *  AllBinary Open License Version 1
        *  Copyright (c) 2022 AllBinary
        *
        *  By agreeing to this license you and any business entity you represent are
        *  legally bound to the AllBinary Open License Version 1 legal agreement.
        *
        *  You may obtain the AllBinary Open License Version 1 legal agreement from
        *  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
        *
        *  Created By: Travis Berthelot
*/
import { Math } from '../../../../java/lang/Math.js';
//not GWT import const IndexedAnimation
import { IndexedAnimationBehavior } from '../../../../org/allbinary/animation/IndexedAnimationBehavior.js';
//not GWT import const GDObject
//not plain js import { CommonStrings } 
const CommonStrings = globalThis.org.allbinary.string.CommonStrings;
//Current folder imports from return types, extended types, and scope (deduplicated)
import { GDAnimationBehaviorBase } from './GDAnimationBehaviorBase.js';
//sameFolderImports - not GWT import - same folder const GDAnimationBehaviorBase
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$ladd(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a + b;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) + jr$big(b)); }
function jr$ldiv(a, b) { if (b == 0)
    jr$zero(); return typeof a === 'number' && typeof b === 'number' ? globalThis.Math.trunc(a / b) + 0 : jr$long(jr$big(a) / jr$big(b)); }
function jr$lit(a) { return globalThis.BigInt(a); }
function jr$lmin(a, b) { return a <= b ? a : b; }
function jr$long(a) { const b = globalThis.BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lrem(a, b) { if (b == 0)
    jr$zero(); return typeof a === 'number' && typeof b === 'number' ? a % b + 0 : jr$long(jr$big(a) % jr$big(b)); }
function jr$lsub(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a - b;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) - jr$big(b)); }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$zero() { var _a, _b; const type = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.ArithmeticException; if (type)
    throw new type("/ by zero"); const e = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
export class GDIndividualAnimationBehavior extends GDAnimationBehaviorBase {
    static getInstance() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDIndividualAnimationBehavior.instance;
    }
    static hasAnimationEnded(current) {
        if (!current.isLastFrame() || !(current.getAnimationBehavior() instanceof IndexedAnimationBehavior)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        let behavior = current.getAnimationBehavior();
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return behavior.loopTotal >= 0 && behavior.elapsedTime >= behavior.frameDelayTime;
    }
    animate(gdObject, initIndexedAnimationInterfaceArray, timeDelta) {
        try {
            if (timeDelta <= 0 || gdObject.timeScale == 0) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return;
            }
            let indexedAnimation = initIndexedAnimationInterfaceArray[gdObject.animation];
            ;
            let expected = gdObject.animationFrameCount();
            ;
            if (expected > 0 && expected != indexedAnimation.getSize()) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return;
            }
            let timing = indexedAnimation.getAnimationBehavior();
            ;
            let forward = gdObject.timeScale > 0;
            ;
            let looping = timing.loopTotal < 0;
            ;
            let delay = timing.frameDelayTime;
            ;
            let scaledDelta = jr$d2l(Math.round(Number(timeDelta) * Math.abs(gdObject.timeScale)));
            ;
            let elapsed = jr$ladd(jr$lmin(timing.elapsedTime, jr$lsub(jr$lit('9223372036854775807'), scaledDelta)), scaledDelta);
            ;
            let steps = (delay > 0 ? jr$ldiv(elapsed, delay) : 1);
            ;
            timing.elapsedTime = (delay > 0 ? jr$lrem(elapsed, delay) : 0);
            let size = indexedAnimation.getSize();
            ;
            if (looping && size > 0) {
                steps = jr$lrem(steps, size);
            }
            else {
                steps = jr$lmin(steps, Math.max(1, size));
            }
            while (steps > 0) {
                if (!looping && forward && indexedAnimation.isLastFrame()) {
                    timing.elapsedTime = delay;
                    break;
                }
                if (forward) {
                    indexedAnimation.nextFrame();
                }
                else {
                    indexedAnimation.previousFrame();
                }
                steps = jr$lsub(steps, 1);
            }
        }
        catch (caught) {
            {
                const e = caught;
                let commonStrings = CommonStrings.getInstance();
                ;
                this.logUtil.put(commonStrings.EXCEPTION, this, "animate", e);
            }
        }
    }
}
GDIndividualAnimationBehavior.instance = new GDIndividualAnimationBehavior();
