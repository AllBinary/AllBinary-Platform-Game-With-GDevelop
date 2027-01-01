
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
import { FileSystem } from '../../../../org/allbinary/logic/io/file/FileSystem.js';
//not GWT import const FileSystem

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // Host capability for the synchronous, single-directory GDevelop action. 
export class GDDirectories
            extends Object
         {
        

    public static readonly OK: string = "ok";

    public static readonly ERROR: string = "error";

    private static service: GDDirectories = new GDDirectories();

    public static install(service: GDDirectories){
GDDirectories.service= service;
    
}


    public static getInstance(): GDDirectories{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDDirectories.service;
    
}


    public desktopPath(): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return FileSystem.DesktopPath();;
    
}


    public documentsPath(): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return "";
    
}


    public makeDirectory(path: string): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}


}

