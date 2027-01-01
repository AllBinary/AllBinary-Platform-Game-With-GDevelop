/* Generated Code Do Not Modify */
var _a, _b;
var _c;
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
//import { Double } from '../../../../java/lang/Double.js';
const Double = ((_c = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.Double) !== null && _c !== void 0 ? _c : class {
});
import { WeakHashMap } from '../../../../java/util/WeakHashMap.js';
//not GWT import const GDGameLayer
//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
//sameFolderImports - not GWT import - same folder const GDInstructionState
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$null() { throw new TypeError('null'); }
function jr$num(a) { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.doubleValue ? a.doubleValue() : a.longValue ? a.longValue() : a.valueOf(); }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
// Translate panel slider limits and steps to the native 0..100 thumb position. 
export class GDPanelControls extends Object {
    constructor() {
        super(...arguments);
        this.values = new WeakHashMap();
        this.pending = new WeakHashMap();
    }
    update(state, sliders, min, max, step, initial) {
        for (let i = 0; i < sliders.size(); i++) {
            let slider = sliders.get(i);
            ;
            if (!this.values.containsKey(slider)) {
                let range = new GDPanelControls.Range(min, max, step);
                ;
                this.values.put(slider, range);
                range.assign(slider, (this.pending.containsKey(slider) ? jr$num(this.pending.remove(slider)) : initial));
            }
            let range = this.values.get(slider);
            ;
            if (!state.enabled(slider, "PanelSpriteSlider")) {
                if (slider.Value() != range.percent) {
                    slider.setValue(range.percent);
                }
                continue;
            }
            if (state.pressing(slider)) {
                let x = state.pressingX(slider);
                ;
                let width = Math.max(1, (slider.getX2() - slider.getXP() | 0));
                ;
                range.assign(slider, min + (max - min) * (x - slider.getXP() | 0) / width);
            }
            else if (slider.Value() != range.percent) {
                range.assign(slider, min + (max - min) * slider.Value() / 100.0);
            }
        }
    }
    set(layer, value) {
        if (this.values.containsKey(layer)) {
            this.values.get(layer).assign(layer, value);
        }
        else {
            this.pending.put(layer, value);
        }
    }
    get(layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (this.values.containsKey(layer) ? this.values.get(layer).value : layer.Value());
    }
    reset() {
        this.values.clear();
        this.pending.clear();
    }
}
//inner= member=true isStatic=static
GDPanelControls.Range = class Range extends Object {
    constructor(min, max, step) {
        super();
        this.value = 0.0;
        this.percent = 0;
        this.min = min;
        this.max = max;
        this.step = step;
    }
    assign(layer, input) {
        let normalized = (this.step > 0 ? this.min + Number(jr$d2l(Math.round((input - this.min) / this.step))) * this.step : input);
        ;
        this.value = Math.max(this.min, Math.min(this.max, normalized));
        this.percent = (this.max > this.min ? jr$l2i(jr$d2l(Math.round((this.value - this.min) * 100 / (this.max - this.min)))) : 0);
        layer.setValue(this.percent);
    }
};
