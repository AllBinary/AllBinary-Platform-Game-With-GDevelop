/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
//not GWT import const GDGameLayer
//Current folder imports from return types, extended types, and scope (deduplicated)
// Host capability to choose the text input that gets the keys. A host without it only marks the input as focused. 
export class GDTextInputFocus extends Object {
    static install(service) {
        GDTextInputFocus.service = service;
    }
    static getInstance() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDTextInputFocus.service;
    }
    focus(layer) {
        layer.getDimensionalBehavior().getAnimationBehavior().setFocus(true);
    }
    click(layer, inside) {
        layer.getDimensionalBehavior().getAnimationBehavior().setFocus(inside);
    }
    submissions(layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return 0;
    }
    press(layer, x) {
    }
    key(key, character, isShift, isControl) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
    copy(isCut) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return "";
    }
    paste(text) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
}
GDTextInputFocus.KEY_NONE = 0;
GDTextInputFocus.KEY_BACKSPACE = 1;
GDTextInputFocus.KEY_DELETE = 2;
GDTextInputFocus.KEY_LEFT = 3;
GDTextInputFocus.KEY_RIGHT = 4;
GDTextInputFocus.KEY_HOME = 5;
GDTextInputFocus.KEY_END = 6;
GDTextInputFocus.KEY_ENTER = 7;
GDTextInputFocus.KEY_ESCAPE = 8;
GDTextInputFocus.service = new GDTextInputFocus();
