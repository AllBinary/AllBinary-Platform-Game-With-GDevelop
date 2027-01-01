/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
import { Arrays } from '../../../../java/util/Arrays.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$lmax(a, b) { return a >= b ? a : b; }
function jr$long(a) { const b = globalThis.BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lsub(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a - b;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) - jr$big(b)); }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
// The FlashTransitionPainter object paints in camera space even if its origin is off screen. 
export class GDFlashTransition extends Object {
    constructor(clock, color, seconds, type, direction, opacity) {
        super();
        this.row = [];
        this.clock = clock;
        this.start = clock.sceneTime();
        this.duration = jr$lmax(0, jr$d2l(Math.round(seconds * 1000)));
        this.color = color & 0xffffff;
        this.opacity = (opacity <= 0 ? 255 : Math.min(255, opacity));
        this.type = ((type.length === 0) ? "Flash" : type);
        this.direction = direction;
    }
    ended() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$lsub(this.clock.sceneTime(), this.start) >= this.duration;
    }
    progress() {
        let elapsed = jr$lmax(0, jr$lsub(this.clock.sceneTime(), this.start));
        ;
        let t = (this.duration == 0 ? 1 : Math.min(1.0, Number(elapsed) / Number(this.duration)));
        ;
        if ((this.direction === "Backward")) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return 1 - t;
        }
        if ((this.direction === "Both")) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return Math.min(2 * t, 2 * (1 - t));
            ;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return t;
    }
    paint(graphics) {
        let progress = this.progress();
        ;
        if (progress <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let left = graphics.getClipX();
        ;
        let top = graphics.getClipY();
        ;
        let width = graphics.getClipWidth();
        ;
        let height = graphics.getClipHeight();
        ;
        if (width <= 0 || height <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let alpha = ((this.type === "Flash") ? jr$l2i(jr$d2l(Math.round(progress * this.opacity))) : this.opacity);
        ;
        if (alpha == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let w = ((this.type === "Horizontal") ? jr$l2i(jr$d2l(Math.round(progress * width))) : width);
        ;
        let h = ((this.type === "Vertical") ? jr$l2i(jr$d2l(Math.round(progress * height))) : height);
        ;
        if (w == 0 || h == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let circle = (this.type === "Circular") && progress < 1;
        ;
        let radius = jr$d2i(Math.ceil((Math.hypot(width, height) * 0.5 + 1) * progress));
        ;
        if (alpha == 255) {
            let original = graphics.getColor();
            ;
            try {
                graphics.setColor(-16777216 | this.color);
                if (circle) {
                    graphics.fillArc((left + (width / 2 | 0) - radius | 0), (top + (height / 2 | 0) - radius | 0), (radius * 2 | 0), (radius * 2 | 0), 0, 360);
                }
                else {
                    graphics.fillRect(left, top, w, h);
                }
            }
            finally {
                graphics.setColor(original);
            }
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.row.length < w) {
            this.row = new Array(w).fill(0);
        }
        Arrays.fill(this.row, (alpha << 24) | this.color);
        for (let y = 0; y < h; y++) {
            let inset = 0;
            ;
            if (circle) {
                let dy = y - (height / 2 | 0) | 0;
                ;
                if ((Math.abs(dy) | 0) >= radius) {
                    continue;
                }
                let half = jr$d2i(Math.sqrt(radius * radius - dy * dy));
                ;
                inset = Math.max(0, ((width / 2 | 0) - half | 0));
            }
            graphics.drawRGB(this.row, 0, w, (left + inset | 0), (top + y | 0), (w - 2 * inset | 0), 1, true);
        }
    }
}
GDFlashTransition.NONE = [];
