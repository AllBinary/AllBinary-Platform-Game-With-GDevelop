/* Generated Code Do Not Modify */
var _a, _b;
var _c;
import { Object } from '../../../../java/lang/Object.js';
//not plain js import { UnsupportedOperationException }
const UnsupportedOperationException = ((_c = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.UnsupportedOperationException) !== null && _c !== void 0 ? _c : class extends Error {
    constructor() {
        super(...arguments);
        this.name = 'java.lang.UnsupportedOperationException';
    }
});
import { System } from '../../../../java/lang/System.js';
import { File } from '../../../../java/io/File.js';
//not GWT import const File
//Current folder imports from return types, extended types, and scope (deduplicated)
// Capture the game's published frame through the current rendering backend. 
export class GDScreenshot extends Object {
    static install(service) {
        GDScreenshot.backend = service;
    }
    static getInstance() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDScreenshot.backend;
    }
    desktopPath() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return new File(System.getProperty("user.home"), "Desktop").getPath();
        ;
    }
    //@Throws(Exception.constructor)
    save(filename) {
        throw new UnsupportedOperationException("No screenshot backend installed");
    }
}
GDScreenshot.backend = new GDScreenshot();
