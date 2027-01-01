/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList
import { Font } from '../../../../javax/microedition/lcdui/Font.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
//import { Line } from './Line.js';
//sameFolderImports - not GWT import - same folder const Line
import { GDSettingsDialog } from './GDSettingsDialog.js';
//sameFolderImports - not GWT import - same folder const GDSettingsDialog
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
const jr$imul = globalThis.Math.imul;
function jr$int(a) { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.intValue(); }
function jr$long(a) { const b = globalThis.BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lsub(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a - b;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) - jr$big(b)); }
function jr$null() { throw new TypeError('null'); }
function jr$rem(a, b) { if (b === 0)
    jr$zero(); return a % b | 0; }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$zero() { var _a, _b; const type = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.ArithmeticException; if (type)
    throw new type("/ by zero"); const e = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Local queued dialogue and choices. The event sheet owns the results of each choice. 
export class GDDialogueBox extends Object {
    constructor(speed, openOnAdd, anywhere, pause, escape, portrait, closeAtEnd, controls, widthMode, spacing, style) {
        super();
        this.lines = new ArrayList();
        this.ids = new ArrayList();
        this.labels = new ArrayList();
        this.starts = new ArrayList();
        this.ends = new ArrayList();
        this.bounds = [];
        this.current = 0;
        this.focused = 0;
        this.speed = 0.0;
        this.revealed = 0.0;
        this.priorScale = 1;
        this.open_ = false;
        this.pause = false;
        this.portrait_ = false;
        this.pendingClose = false;
        this.layoutDirty = false;
        this.picked_ = "";
        this.inputFrame = -1;
        this.openedFrame = -1;
        this.pickedFrame = -1;
        this.advancedFrame = -1;
        this.typedFrame = -1;
        this.finishedFrame = -1;
        this.initialSpeed = speed;
        this.openOnAdd = openOnAdd;
        this.anywhere = anywhere;
        this.initialPause = pause;
        this.escape = escape;
        this.initialPortrait = portrait;
        this.closeAtEnd = closeAtEnd;
        this.controls = controls;
        this.widthMode = widthMode;
        this.spacing = spacing;
        this.style = style;
        this.reset();
    }
    reset() {
        this.clear();
        this.open_ = false;
        this.pause = this.initialPause;
        this.portrait_ = this.initialPortrait;
        this.speed = this.initialSpeed;
        this.inputFrame = -1;
        this.openedFrame = -1;
        this.pickedFrame = -1;
        this.finishedFrame = -1;
        this.advancedFrame = -1;
        this.typedFrame = -1;
        this.picked_ = "";
    }
    clear() {
        this.lines.clear();
        this.ids.clear();
        this.labels.clear();
        this.current = 0;
        this.focused = 0;
        this.revealed = 0;
        this.layoutDirty = true;
        this.bounds = [];
    }
    setPause(state, pause) {
        if (this.open_ && this.pause != pause) {
            if (pause) {
                this.priorScale = state.timeScale;
                state.timeScale = 0;
            }
            else {
                state.timeScale = this.priorScale;
            }
        }
        this.pause = pause;
    }
    setPortrait(portrait) {
        this.portrait_ = portrait;
        this.layoutDirty = true;
    }
    setSpeed(speed) {
        this.speed = speed;
        if (speed <= 0) {
            this.skip();
        }
    }
    open(state) {
        if (!this.open_ && this.pause) {
            this.priorScale = state.timeScale;
            state.timeScale = 0;
        }
        this.open_ = true;
        this.openedFrame = state.frameIndex();
        this.inputFrame = this.openedFrame;
        this.pendingClose = false;
        this.current = 0;
        this.loadLine();
    }
    close(state) {
        if (this.open_ && this.pause) {
            state.timeScale = this.priorScale;
        }
        this.open_ = false;
        this.pendingClose = false;
    }
    addLine(state, speaker, body, portrait, replace) {
        if (replace) {
            this.clear();
        }
        this.lines.add(new GDDialogueBox.Line(speaker, body, portrait));
        this.pendingClose = false;
        if (!this.open_ && (this.openOnAdd || replace)) {
            this.open(state);
        }
        else if (this.lines.length == 1) {
            this.loadLine();
        }
    }
    addChoice(id, label) {
        this.ids.add(id);
        this.labels.add(label);
        this.layoutDirty = true;
    }
    loadLine() {
        this.focused = 0;
        this.revealed = 0;
        this.layoutDirty = true;
        if (this.speed <= 0) {
            this.skip();
        }
    }
    skip() {
        if (this.current < this.lines.length) {
            this.revealed = this.lines.get(this.current).body.length;
        }
    }
    typing() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.open_ && this.current < this.lines.length && this.revealed < this.lines.get(this.current).body.length;
    }
    waiting() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.open_ && !this.typing() && (this.current + 1 | 0) == this.lines.length && !this.ids.isEmpty();
    }
    isOpen() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.open_;
    }
    finished(frame) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.finishedFrame == frame;
    }
    advanced(frame) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.advancedFrame == frame;
    }
    typed(frame) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.typedFrame == frame;
    }
    chose(frame) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pickedFrame == frame;
    }
    picked(frame) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (this.chose(frame) ? this.picked_ : "");
    }
    focusedChoice() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (this.waiting() ? this.ids.get(this.focused) : "");
    }
    speaker() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (this.lines.isEmpty() ? "" : this.lines.get(this.current).speaker);
    }
    portrait() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (this.lines.isEmpty() ? "" : this.lines.get(this.current).portrait);
    }
    lineIndex() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.current;
    }
    lineCount() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.lines.length;
        ;
    }
    advance(state) {
        if (!this.open_ || this.lines.isEmpty()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.typing()) {
            this.skip();
        }
        else if (this.waiting()) {
            this.picked_ = this.ids.get(this.focused);
            this.pickedFrame = state.frameIndex();
            this.clear();
            this.pendingClose = this.closeAtEnd;
        }
        else if ((this.current + 1 | 0) < this.lines.length) {
            this.current = this.current + 1 | 0;
            this.advancedFrame = state.frameIndex();
            this.loadLine();
        }
        else {
            this.finishedFrame = state.frameIndex();
            this.clear();
            if (this.closeAtEnd) {
                this.close(state);
            }
        }
    }
    input(state, layer) {
        let frame = state.frameIndex();
        ;
        if (!this.open_ || this.inputFrame == frame) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        this.inputFrame = frame;
        if (this.pendingClose) {
            this.close(state);
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.typing()) {
            let before = jr$d2i(this.revealed);
            ;
            this.revealed = Math.min(this.lines.get(this.current).body.length, this.revealed + this.speed * state.dialogueDelta);
            if (jr$d2i(this.revealed) > before) {
                this.typedFrame = frame;
            }
        }
        if (!this.controls || !layer.isVisible() || !state.layerVisible(layer.gdObject.gdLayerName) || jr$lsub(frame, this.openedFrame) < 2) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.escape && state.justPressed("Escape")) {
            this.close(state);
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.waiting()) {
            if (this.bounds.length != (2 + 4 * this.ids.length | 0)) {
                this.choiceBounds(layer.getYP(), []);
            }
            let hit = state.titleHit(layer, this.bounds);
            ;
            if (hit >= 0) {
                this.focused = hit;
                this.advance(state);
                //if statement needs to be on the same line and ternary does not work the same way.
                return;
            }
            if (state.justPressed("Up") || state.justPressed("w")) {
                this.focused = jr$rem((this.focused + this.ids.length - 1) | 0, this.ids.length);
            }
            else if (state.justPressed("Down") || state.justPressed("s")) {
                this.focused = jr$rem((this.focused + 1) | 0, this.ids.length);
            }
        }
        else if ((this.anywhere ? state.hasDialogueClick() : state.clicked(layer))) {
            this.advance(state);
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (state.justPressed("Space") || state.justPressed("Return")) {
            this.advance(state);
        }
    }
    choiceBounds(originY, measured) {
        let width = this.style[GDDialogueBox.WIDTH];
        ;
        let height = this.style[GDDialogueBox.HEIGHT];
        ;
        let margin = this.style[GDDialogueBox.SIDE_MARGIN];
        ;
        let h = this.style[GDDialogueBox.BUTTON_HEIGHT];
        ;
        let stack = jr$imul(this.ids.length, (h + this.spacing)) - this.spacing | 0;
        ;
        let gap = this.style[GDDialogueBox.GAP];
        ;
        let top = (originY >= (stack + gap + 8 | 0) ? (-stack - gap | 0) : (height + gap | 0));
        ;
        let shape = new Array((2 + 4 * this.ids.length | 0)).fill(0);
        ;
        shape[0] = width;
        shape[1] = height;
        let widest = 0;
        ;
        for (const label of measured) {
            widest = Math.max(widest, label);
        }
        for (let i = 0; i < this.ids.length; i++) {
            let w = this.style[GDDialogueBox.BUTTON_WIDTH];
            ;
            if (i < measured.length && this.widthMode.startsWith("Fit to")) {
                let text = ((this.widthMode === "Fit to each label") ? measured[i] : widest);
                ;
                w = Math.min((width - 2 * margin | 0), Math.max(this.style[GDDialogueBox.MINIMUM_WIDTH], (text + h | 0)));
            }
            let start = 2 + i * 4 | 0;
            ;
            shape[start] = width - margin - w | 0;
            shape[start + 1] = top + jr$imul(i, (h + this.spacing)) | 0;
            shape[start + 2] = w;
            shape[start + 3] = h;
        }
        this.bounds = shape;
    }
    layoutBodyText(text, font, width) {
        this.starts.clear();
        this.ends.clear();
        let first = 0;
        ;
        while (first < text.length) {
            let end = first;
            ;
            let space = -1;
            ;
            while (end < text.length && text[end] != '\n') {
                if (end > first && font.stringWidth(text.substring(first, (end + 1 | 0))) > width) {
                    break;
                }
                if (text[end] == ' ') {
                    space = end;
                }
                end = end + 1 | 0;
            }
            if (end < text.length && text[end] != '\n' && space > first) {
                end = space;
            }
            this.starts.add(first);
            this.ends.add(end);
            first = end;
            while (first < text.length && text[first] == ' ') {
                first = first + 1 | 0;
            }
            if (first < text.length && text[first] == '\n') {
                first = first + 1 | 0;
            }
        }
    }
    paint(graphics, x, y, width, height) {
        if (!this.open_ || this.lines.isEmpty() || width <= 0 || height <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let line = this.lines.get(this.current);
        ;
        let previous = graphics.getFont();
        ;
        let color = graphics.getColor();
        ;
        let sx = width / this.style[GDDialogueBox.WIDTH];
        ;
        let sy = height / this.style[GDDialogueBox.HEIGHT];
        ;
        let hasPortrait = this.portrait_ && !(line.portrait.length === 0) && this.style[GDDialogueBox.FULL_LEFT] < this.style[GDDialogueBox.BODY_LEFT];
        ;
        let left = (hasPortrait ? this.style[GDDialogueBox.BODY_LEFT] : this.style[GDDialogueBox.FULL_LEFT]);
        ;
        let textWidth = Math.max(1, jr$d2i((this.style[GDDialogueBox.BODY_WIDTH] + this.style[GDDialogueBox.BODY_LEFT] - left | 0) * sx));
        ;
        let top = y + jr$d2i(this.style[GDDialogueBox.BODY_TOP] * sy) | 0;
        ;
        let accent = (this.style[GDDialogueBox.WIDTH] > 800 ? 0x296451 : 0x246181);
        ;
        try {
            let normal = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.max(10, (height / 11 | 0)));
            ;
            let bold = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(10, (height / 11 | 0)));
            ;
            if (this.layoutDirty) {
                this.layoutBodyText(line.body, normal, textWidth);
                let widths = new Array(this.labels.length).fill(0);
                ;
                for (let i = 0; i < widths.length; i++) {
                    widths[i] = jr$d2i(Math.ceil(bold.stringWidth(this.labels.get(i)) / sx));
                }
                this.choiceBounds(jr$d2i(y / sy), widths);
                this.layoutDirty = false;
            }
            GDSettingsDialog.box(graphics, x, (y + (height / 8 | 0) | 0), width, ((height * 7 | 0) / 8 | 0), accent);
            GDSettingsDialog.box(graphics, (x + 4 | 0), (y + (height / 8 | 0) + 4 | 0), (width - 8 | 0), ((height * 7 | 0) / 8 | 0) - 8, 0x162338);
            graphics.setFont(bold);
            if (!(line.speaker.length === 0)) {
                let plate = Math.min(((width * 4 | 0) / 5 | 0), Math.max((width / 4 | 0), (bold.stringWidth(line.speaker) + 40 | 0)));
                ;
                GDSettingsDialog.box(graphics, (x + (width / 16 | 0) | 0), y, plate, (height / 4 | 0), accent);
                GDSettingsDialog.center(graphics, line.speaker, (x + (width / 16 | 0) + (plate / 2 | 0) | 0), (y + (height / 8 | 0) | 0));
            }
            if (hasPortrait) {
                let inset = x + jr$d2i(this.style[GDDialogueBox.FULL_LEFT] * sx) | 0;
                ;
                let size = jr$d2i((left - this.style[GDDialogueBox.FULL_LEFT] | 0) * sx) - 14 | 0;
                ;
                GDSettingsDialog.box(graphics, inset, top, size, size, accent);
                GDSettingsDialog.center(graphics, line.portrait, (inset + (size / 2 | 0) | 0), (top + (size / 2 | 0) | 0));
            }
            graphics.setFont(normal);
            for (let i = 0; i < this.starts.length; i++) {
                let start = jr$int(this.starts.get(i));
                ;
                let end = Math.min(jr$int(this.ends.get(i)), jr$d2i(this.revealed));
                ;
                if (end <= start) {
                    continue;
                }
                GDSettingsDialog.text(graphics, line.body.substring(start, end), (x + jr$d2i(left * sx) | 0), (top + jr$imul(i, normal.getHeight()) + (normal.getHeight() / 2 | 0) | 0), 0xffffff);
            }
            if (this.waiting()) {
                graphics.setFont(bold);
                for (let i = 0; i < this.ids.length; i++) {
                    let start = 2 + 4 * i | 0;
                    ;
                    let bx = x + jr$d2i(this.bounds[start] * sx) | 0;
                    ;
                    let by = y + jr$d2i(this.bounds[start + 1] * sy) | 0;
                    ;
                    let w = jr$d2i(this.bounds[start + 2] * sx);
                    ;
                    let h = jr$d2i(this.bounds[start + 3] * sy);
                    ;
                    GDSettingsDialog.box(graphics, bx, by, w, h, (i == this.focused ? 0x8c5b26 : accent));
                    GDSettingsDialog.center(graphics, this.labels.get(i), (bx + (w / 2 | 0) | 0), (by + (h / 2 | 0) | 0));
                }
            }
            else if (!this.typing()) {
                GDSettingsDialog.text(graphics, ">", (x + width - 46 | 0), (y + height - 34 | 0), 0xffdc84);
            }
        }
        finally {
            graphics.setFont(previous);
            graphics.setColor(color);
        }
    }
}
//inner= member=true isStatic=static
GDDialogueBox.Line = class Line extends Object {
    constructor(speaker, body, portrait) {
        super();
        this.speaker = speaker;
        this.body = body;
        this.portrait = portrait;
    }
};
GDDialogueBox.EMPTY = new GDDialogueBox(0, false, false, false, false, false, false, false, "", 0, []);
GDDialogueBox.WIDTH = 0;
GDDialogueBox.HEIGHT = 1;
GDDialogueBox.BODY_LEFT = 2;
GDDialogueBox.BODY_TOP = 3;
GDDialogueBox.BODY_WIDTH = 4;
GDDialogueBox.FULL_LEFT = 5;
GDDialogueBox.BUTTON_WIDTH = 6;
GDDialogueBox.BUTTON_HEIGHT = 7;
GDDialogueBox.SIDE_MARGIN = 8;
GDDialogueBox.MINIMUM_WIDTH = 9;
GDDialogueBox.GAP = 10;
