/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
import { Font } from '../../../../javax/microedition/lcdui/Font.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
import { GDSettingsDialog } from './GDSettingsDialog.js';
//sameFolderImports - not GWT import - same folder const GDSettingsDialog
function jr$div(a, b) { if (b === 0)
    jr$zero(); return a / b | 0; }
const jr$imul = globalThis.Math.imul;
function jr$zero() { var _a, _b; const type = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.ArithmeticException; if (type)
    throw new type("/ by zero"); const e = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Score and retry controls for the GameOverDialog extension. 
export class GDGameOverDialog extends Object {
    constructor(header, highScore, retry, maximum, bounds) {
        super();
        this.ready = false;
        this.scoreLabel = "";
        this.challenge = "";
        this.header = header;
        this.highScore = highScore;
        this.retry = retry;
        this.maximum = maximum;
        this.bounds = bounds;
    }
    reset() {
        this.ready = false;
    }
    setScore(score) {
        this.scoreLabel = "You got " + score + " points!";
        this.challenge = (score < this.maximum ? "Can you get " + this.maximum + " points?" : this.highScore);
        this.ready = true;
    }
    retryClicked(state, layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.ready && layer.isVisible() && state.titleHit(layer, this.bounds) == 0;
    }
    paint(graphics, x, y, width, height) {
        if (!this.ready || width <= 0 || height <= 0 || this.bounds[0] <= 0 || this.bounds[1] <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let font = graphics.getFont();
        ;
        let color = graphics.getColor();
        ;
        try {
            let center = x + (width / 2 | 0) | 0;
            ;
            GDSettingsDialog.box(graphics, x, y, width, height, 0x20213b);
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(12, (height / 11 | 0))));
            GDSettingsDialog.center(graphics, this.header, center, (y + (height / 4 | 0) | 0));
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.max(10, (height / 16 | 0))));
            GDSettingsDialog.center(graphics, this.scoreLabel, center, (y + ((height * 2 | 0) / 5 | 0) | 0));
            GDSettingsDialog.center(graphics, this.challenge, center, (y + ((height * 3 | 0) / 5 | 0) | 0));
            let left = x + jr$div(jr$imul(this.bounds[2], width), this.bounds[0]) | 0;
            ;
            let top = y + jr$div(jr$imul(this.bounds[3], height), this.bounds[1]) | 0;
            ;
            let w = jr$div(jr$imul(this.bounds[4], width), this.bounds[0]);
            ;
            let h = jr$div(jr$imul(this.bounds[5], height), this.bounds[1]);
            ;
            GDSettingsDialog.box(graphics, left, top, w, h, 0x783ac2);
            GDSettingsDialog.center(graphics, this.retry, (left + (w / 2 | 0) | 0), (top + (h / 2 | 0) | 0));
        }
        finally {
            graphics.setFont(font);
            graphics.setColor(color);
        }
    }
}
GDGameOverDialog.EMPTY = new GDGameOverDialog("", "", "", 0, []);
