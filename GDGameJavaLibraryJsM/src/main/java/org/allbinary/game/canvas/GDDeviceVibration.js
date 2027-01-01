/* Generated Code Do Not Modify */
var _a, _b;
var _c;
import { Object } from '../../../../java/lang/Object.js';
//import { NumberFormatException } from '../../../../java/lang/NumberFormatException.js';
const NumberFormatException = ((_c = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.NumberFormatException) !== null && _c !== void 0 ? _c : class {
});
import { Math } from '../../../../java/lang/Math.js';
import { Integer } from '../../../../java/lang/Integer.js';
//Current folder imports from return types, extended types, and scope (deduplicated)
//import { Output } from './Output.js';
//sameFolderImports - not GWT import - same folder const Output
function jr$big(a) { return globalThis.BigInt(a); }
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$lmax(a, b) { return a >= b ? a : b; }
function jr$long(a) { const b = globalThis.BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lsub(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a - b;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) - jr$big(b)); }
function jr$regex(a, flags, isWhole) { const m = /^\(\?([ims]+)\)/.exec(a); const b = m ? a.substring(m[0].length) : a; return new RegExp(isWhole ? '^(?:' + b + ')$' : b, flags + (m ? m[1] : '')); }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$split(a, b, limit = 0) { const c = jr$regex(b, 'g'); const d = []; let start = 0; let m; while ((limit <= 0 || d.length < limit - 1) && (m = c.exec(a)) !== null) {
    if (m[0].length === 0) {
        c.lastIndex++;
        if (m.index === 0 || m.index >= a.length)
            continue;
    }
    d.push(a.substring(start, m.index));
    start = m.index + m[0].length;
} if (d.length === 0)
    return [a]; d.push(a.substring(start)); if (limit === 0)
    while (d.length > 0 && d[d.length - 1] === '')
        d.pop(); return d; }
// A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 
export class GDDeviceVibration extends Object {
    constructor() {
        super(...arguments);
        this.pattern = GDDeviceVibration.EMPTY;
        this.index = 0;
        this.remaining = 0;
        this.pulseCount_ = 0;
        this.lastPulse_ = 0;
    }
    static installPlatform(output) {
        GDDeviceVibration.output = output;
        GDDeviceVibration.platformInstalled = true;
    }
    static installDisplay(output) {
        if (!GDDeviceVibration.platformInstalled) {
            GDDeviceVibration.output = output;
        }
    }
    pulseCount() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pulseCount_;
    }
    lastPulse() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.lastPulse_;
    }
    active() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.index < this.pattern.length;
    }
    stop() {
        if (this.active()) {
            GDDeviceVibration.output.vibrate(0);
        }
        this.pattern = GDDeviceVibration.EMPTY;
        this.index = 0;
        this.remaining = 0;
    }
    start(duration) {
        this.stop();
        if (duration > 0) {
            this.play([duration]);
        }
    }
    startPattern(text) {
        let parts = jr$split(text, ",", -1);
        ;
        let values = new Array(parts.length).fill(0);
        ;
        for (let i = 0; i < parts.length; i++) {
            try {
                values[i] = Math.max(0, Integer.parseInt(parts[i].trim()));
            }
            catch (caught) {
                if (caught instanceof NumberFormatException || (caught === null || caught === void 0 ? void 0 : caught.name) === 'java.lang.NumberFormatException') {
                    const invalid = caught;
                    //if statement needs to be on the same line and ternary does not work the same way.
                    return;
                }
                else {
                    throw caught;
                }
            }
        }
        this.stop();
        this.play(values);
    }
    play(values) {
        this.pattern = values;
        this.remaining = values[0];
        this.advance$overload2(0, true);
    }
    advance(...args) {
        if (args.length === 2 && typeof args[0] === 'number' && typeof args[1] === 'boolean')
            return this.advance$overload2(args[0], args[1]);
        if (args.length === 1 && typeof args[0] === 'number')
            return this.advance$overload1(args[0]);
        throw new TypeError('No matching overload: advance');
    }
    advance$overload1(elapsed) {
        if (elapsed > 0) {
            this.advance$overload2(elapsed, false);
        }
    }
    advance$overload2(elapsed, starting) {
        if (!this.active()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let previous = this.index;
        ;
        let delta = jr$lmax(0, elapsed);
        ;
        while (this.active() && delta >= this.remaining) {
            delta = jr$lsub(delta, this.remaining);
            this.index = this.index + 1 | 0;
            if (this.active()) {
                this.remaining = this.pattern[this.index];
            }
        }
        if (!this.active()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        this.remaining = this.remaining - jr$l2i(delta) | 0;
        if ((this.index & 1) == 0 && (previous != this.index || starting)) {
            this.pulseCount_ = this.pulseCount_ + 1 | 0;
            this.lastPulse_ = this.pattern[this.index];
            GDDeviceVibration.output.vibrate(this.remaining);
        }
    }
}
//inner= member=true isStatic=static
GDDeviceVibration.Output = class Output extends Object {
    /*Static stuff is not allowed for TypeScript inner classes*/ /**/
    vibrate(milliseconds) {
    }
};
GDDeviceVibration.output = new GDDeviceVibration.Output();
GDDeviceVibration.platformInstalled = false;
GDDeviceVibration.EMPTY = [];
