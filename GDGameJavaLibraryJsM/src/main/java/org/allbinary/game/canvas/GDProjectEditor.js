/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
//not GWT import const Graphics
//Current folder imports from return types, extended types, and scope (deduplicated)
// Host capability to edit the JSON of GDevelop projects. A host without it does nothing. 
export class GDProjectEditor extends Object {
    static install(service) {
        GDProjectEditor.service = service;
    }
    static getInstance() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDProjectEditor.service;
    }
    run(command, argument) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return "";
    }
    text(part, row, key) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return "";
    }
    number(part, row, key) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return 0;
    }
    mayClose() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return true;
    }
    paintPart(graphics, part, x, y, width, height) {
    }
}
GDProjectEditor.service = new GDProjectEditor();
