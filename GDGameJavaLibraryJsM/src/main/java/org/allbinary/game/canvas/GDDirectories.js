/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { FileSystem } from '../../../../org/allbinary/logic/io/file/FileSystem.js';
//not GWT import const FileSystem
//Current folder imports from return types, extended types, and scope (deduplicated)
// Host capability for the synchronous, single-directory GDevelop action. 
export class GDDirectories extends Object {
    static install(service) {
        GDDirectories.service = service;
    }
    static getInstance() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDDirectories.service;
    }
    desktopPath() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return FileSystem.DesktopPath();
        ;
    }
    documentsPath() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return "";
    }
    makeDirectory(path) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
}
GDDirectories.OK = "ok";
GDDirectories.ERROR = "error";
GDDirectories.service = new GDDirectories();
