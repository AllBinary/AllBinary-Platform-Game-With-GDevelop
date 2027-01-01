
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // Host capability to choose the text input that gets the keys. A host without it only marks the input as focused. 
export class GDTextInputFocus
            extends Object
         {
        

    public static readonly KEY_NONE: number = 0;

    public static readonly KEY_BACKSPACE: number = 1;

    public static readonly KEY_DELETE: number = 2;

    public static readonly KEY_LEFT: number = 3;

    public static readonly KEY_RIGHT: number = 4;

    public static readonly KEY_HOME: number = 5;

    public static readonly KEY_END: number = 6;

    public static readonly KEY_ENTER: number = 7;

    public static readonly KEY_ESCAPE: number = 8;

    private static service: GDTextInputFocus = new GDTextInputFocus();

    public static install(service: GDTextInputFocus){
GDTextInputFocus.service= service;
    
}


    public static getInstance(): GDTextInputFocus{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDTextInputFocus.service;
    
}


    public focus(layer: GDGameLayer){
layer.getDimensionalBehavior()!.getAnimationBehavior()!.setFocus(true);
    
}


    public click(layer: GDGameLayer, inside: boolean){
layer.getDimensionalBehavior()!.getAnimationBehavior()!.setFocus(inside);
    
}


    public submissions(layer: GDGameLayer): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    
}


    public press(layer: GDGameLayer, x: number){
}


    public key(key: number, character: string, isShift: boolean, isControl: boolean): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}


    public copy(isCut: boolean): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return "";
    
}


    public paste(text: string): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}


}

