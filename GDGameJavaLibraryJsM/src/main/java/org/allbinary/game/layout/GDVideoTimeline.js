/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
import { Math } from '../../../../java/lang/Math.js';
//Current folder imports from return types, extended types, and scope (deduplicated)
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$div(a, b) { if (b === 0)
    jr$zero(); return a / b | 0; }
function jr$rem(a, b) { if (b === 0)
    jr$zero(); return a % b | 0; }
function jr$zero() { var _a, _b; const type = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.ArithmeticException; if (type)
    throw new type("/ by zero"); const e = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Playback clock for an imported silent clip with equally sized strips of video frames. 
export class GDVideoTimeline extends Object {
    constructor(frames, stripSize, rate, loop, volume) {
        super();
        this.time_ = 0.0;
        this.playing_ = false;
        this.loop_ = false;
        this.muted_ = false;
        this.toggleHeld = false;
        this.playingAtToggle = false;
        this.volume_ = 0.0;
        if (frames < 0 || stripSize < 1 || !(rate > 0)) {
            throw new IllegalArgumentException("Invalid video dimensions");
        }
        this.frames = frames;
        this.stripSize = stripSize;
        this.rate = rate;
        this.loop_ = loop;
        this.volume_ = Math.max(0, Math.min(100, volume));
    }
    toggleRequested(down) {
        let edge = down && !this.toggleHeld && this.frames > 0;
        ;
        if (edge) {
            this.playingAtToggle = this.playing_;
        }
        this.toggleHeld = down && this.frames > 0;
        //if statement needs to be on the same line and ternary does not work the same way.
        return edge;
    }
    play() {
        if (this.frames == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.time_ >= this.duration()) {
            this.time_ = 0;
        }
        this.playing_ = true;
    }
    pause() {
        this.playing_ = false;
    }
    playing() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.playing_;
    }
    wasPlaying() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.playingAtToggle;
    }
    looping() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.loop_;
    }
    muted() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.muted_;
    }
    loop(enabled) {
        if (this.frames > 0) {
            this.loop_ = enabled;
        }
    }
    mute(enabled) {
        if (this.frames > 0) {
            this.muted_ = enabled;
        }
    }
    volume(...args) {
        if (args.length === 1 && typeof args[0] === 'number')
            return this.volume$overload1(args[0]);
        if (args.length === 0)
            return this.volume$overload2();
        throw new TypeError('No matching overload: volume');
    }
    volume$overload1(value) {
        if (this.frames > 0) {
            this.volume_ = Math.max(0, Math.min(100, value));
        }
    }
    volume$overload2() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.volume_;
    }
    duration() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.frames / this.rate;
    }
    time() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.time_;
    }
    seek(seconds) {
        if (this.frames > 0 && !Number.isNaN(seconds)) {
            this.time_ = Math.max(0, Math.min(this.duration(), seconds));
        }
    }
    advance(milliseconds) {
        if (!this.playing_ || milliseconds <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        this.time_ += Number(milliseconds) * 0.001;
        if (this.time_ >= this.duration()) {
            if (this.loop_) {
                this.time_ %= this.duration();
            }
            else {
                this.time_ = this.duration();
                this.playing_ = false;
            }
        }
    }
    frame() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.max(0, Math.min((this.frames - 1 | 0), jr$d2i(this.time_ * this.rate)));
        ;
    }
    strip() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$div(this.frame(), this.stripSize);
    }
    offset() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$rem(this.frame(), this.stripSize);
    }
}
GDVideoTimeline.EMPTY = new GDVideoTimeline(0, 1, 1, false, 0);
