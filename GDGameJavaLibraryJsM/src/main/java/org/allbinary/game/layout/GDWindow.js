/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
//Current folder imports from return types, extended types, and scope (deduplicated)
// Host capability to ask before the window of the program closes. A host without it closes at once. 
export class GDWindow extends Object {
    static getInstance() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDWindow.instance;
    }
    static install(window) {
        GDWindow.instance = window;
    }
    watchClose() {
    }
    close() {
    }
}
GDWindow.instance = new GDWindow();
