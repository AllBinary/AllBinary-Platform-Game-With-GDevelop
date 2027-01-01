/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
import { Math } from '../../../../java/lang/Math.js';
import { Integer } from '../../../../java/lang/Integer.js';
//sameFolderImports - not GWT import - same folder const GDGameLayer
//import { Renderer } from './Renderer.js';
//sameFolderImports - not GWT import - same folder const Renderer
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
// Text properties used by BBText and label-effect events. 
export class GDRichText extends Object {
    constructor() {
        super(...arguments);
        this.markup = false;
        this.family = "Arial";
        this.align = "left";
        this.size = 24;
        this.fontScale = 1;
        this.fontPixels = 24;
        this.naturalWrap = 0.0;
        this.wrap = 0;
        this.color = 0xffffff;
        this.outline = 0;
        this.outlineWidth = 0;
        this.shadow = false;
        this.shadowColor = 0;
        this.distance = 0;
        this.direction = 0.0;
        this.drawnLines = 0;
        this.drawnStyles = 0;
    }
    static install(renderer) {
        GDRichText.renderer = renderer;
    }
    static rgb(value) {
        if (value.startsWith("#")) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return Integer.parseInt(value.substring(1), 16);
            ;
        }
        let first = value.indexOf(';');
        ;
        let last = value.lastIndexOf(';');
        ;
        if (first <= 0 || first == last) {
            throw new IllegalArgumentException(value);
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return (Integer.parseInt(value.substring(0, first)) << 16) | (Integer.parseInt(value.substring((first + 1 | 0), last)) << 8) | Integer.parseInt(value.substring((last + 1 | 0)));
    }
    refreshDimensions() {
        this.size = Math.max(1, jr$l2i(jr$d2l(Math.round(this.fontPixels * this.fontScale))));
        this.wrap = Math.max(0, jr$l2i(jr$d2l(Math.round(this.naturalWrap * this.fontScale))));
    }
    configure(font, alignment, fontSize, color, width) {
        this.markup = true;
        this.family = font;
        this.align = alignment;
        this.size = fontSize;
        this.fontPixels = fontSize;
        this.naturalWrap = width;
        this.color = color;
        this.wrap = width;
    }
    configureOutlined(alignment, fontSize, color, width, strokeColor, strokeWidth) {
        this.configure(this.family, alignment, fontSize, color, width);
        this.markup = false;
        this.outline = GDRichText.rgb(strokeColor);
        this.outlineWidth = strokeWidth;
    }
    paint(graphics, layer, x, y) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDRichText.renderer.paint(this, graphics, layer, x, y);
        ;
    }
}
//inner= member=true isStatic=static
GDRichText.Renderer = class Renderer extends Object {
    /*Static stuff is not allowed for TypeScript inner classes*/ /**/
    paint(style, graphics, layer, x, y) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
};
GDRichText.NONE = new GDRichText();
GDRichText.renderer = new GDRichText.Renderer();
