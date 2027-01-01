/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
//Current folder imports from return types, extended types, and scope (deduplicated)
export class GDPointer extends Object {
    constructor() {
        super(...arguments);
        this.visible = true;
        this.latestButton_ = 1;
        this.rightPresses_ = 0;
    }
    static getInstance() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDPointer.instance;
    }
    static install(pointer) {
        GDPointer.instance = pointer;
    }
    watchButtons() {
    }
    recordButton(button) {
        if (button == 3) {
            this.rightPresses_ = this.rightPresses_ + 1 | 0;
        }
        this.latestButton_ = button;
    }
    rightPresses() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.rightPresses_;
    }
    latestButton() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.latestButton_;
    }
    setVisible(show) {
        if (this.visible != show) {
            this.visible = show;
            this.updateCursor(show);
        }
    }
    updateCursor(show) {
    }
}
GDPointer.instance = new GDPointer();
