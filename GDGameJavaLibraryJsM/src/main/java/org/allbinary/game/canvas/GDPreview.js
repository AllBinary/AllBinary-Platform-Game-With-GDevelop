/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
//Current folder imports from return types, extended types, and scope (deduplicated)
// Host capability to preview the game of a GDevelop JSON file. A host without it does nothing. 
export class GDPreview extends Object {
    static install(service) {
        GDPreview.service = service;
    }
    static getInstance() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDPreview.service;
    }
    load(path) {
    }
    show(...args) {
        if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'string')
            return this.show$overload2(args[0], args[1]);
        if (args.length === 0)
            return this.show$overload1();
        throw new TypeError('No matching overload: show');
    }
    show$overload1() {
    }
    show$overload2(path, text) {
    }
}
GDPreview.service = new GDPreview();
