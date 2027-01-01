
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // Host capability to edit the JSON of GDevelop projects. A host without it does nothing. 
export class GDProjectEditor
            extends Object
         {
        

    private static service: GDProjectEditor = new GDProjectEditor();

    public static install(service: GDProjectEditor){
GDProjectEditor.service= service;
    
}


    public static getInstance(): GDProjectEditor{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDProjectEditor.service;
    
}


    public run(command: string, argument: string): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return "";
    
}


    public text(part: string, row: number, key: string): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return "";
    
}


    public number(part: string, row: number, key: string): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    
}


    public mayClose(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


    public paintPart(graphics: Graphics, part: string, x: number, y: number, width: number, height: number){
}


}

