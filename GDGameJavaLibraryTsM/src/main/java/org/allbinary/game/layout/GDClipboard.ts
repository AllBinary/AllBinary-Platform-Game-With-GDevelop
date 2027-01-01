
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // Host capability to edit text inputs with all keys of the keyboard and the clipboard. A host without it does nothing. 
export class GDClipboard
            extends Object
         {
        

    private static instance: GDClipboard = new GDClipboard();

    public static getInstance(): GDClipboard{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDClipboard.instance;
    
}


    public static install(clipboard: GDClipboard){
GDClipboard.instance= clipboard;
    
}


    public watchPaste(){
}


}

