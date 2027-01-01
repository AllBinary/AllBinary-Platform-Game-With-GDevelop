
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2022 AllBinary 
                *   
                *  By agreeing to this license you and any business entity you represent are 
                *  legally bound to the AllBinary Open License Version 1 legal agreement. 
                *   
                *  You may obtain the AllBinary Open License Version 1 legal agreement from 
                *  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
                *   
                *  Created By: Travis Berthelot    
        */
        
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { ThreadLocal } from '../../../../java/lang/ThreadLocal.js';
        
            import { IllegalStateException } from '../../../../java/lang/IllegalStateException.js';
        
import { GameInputProcessor } from '../../../../org/allbinary/game/input/GameInputProcessor.js';
//not GWT import const GameInputProcessor

import { InputFactory } from '../../../../org/allbinary/game/input/InputFactory.js';
//not GWT import const InputFactory

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState

export class GDSceneGlobals
            extends Object
         {
        
// Public field names match the named children in a GDevelop coordinate array. 
//inner= member=true isStatic=static
static VariablePoint = class VariablePoint
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    public X: number= 0.0;

    public Y: number= 0.0;

public constructor (x: number, y: number){

            super();
        this.X= x;
    
this.Y= y;
    
}


}
    private static readonly ACTIVE: ThreadLocal<GDSceneGlobals> = new ThreadLocal();

    public static hasCurrent(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDSceneGlobals.ACTIVE.get() != 
                                    null
                                ;
    
}


    public static current(): GDSceneGlobals{

    let globals: GDSceneGlobals = GDSceneGlobals.ACTIVE.get()!;;
    

                        if(globals == 
                                    null
                                )
                        
                                    {
                                    


                            throw new IllegalStateException("No active GDevelop scene");
                    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return globals;
    
}


    public deactivate(){

                        if(GDSceneGlobals.ACTIVE.get() == this)
                        
                                    {
                                    GDSceneGlobals.ACTIVE.remove();
    

                                    }
                                
}


    public activate(){
GDSceneGlobals.ACTIVE.set(this);
    
}


    public readonly instructions: GDInstructionState = new GDInstructionState();

    public readonly anyKeyProcessorArray: GameInputProcessor[] = new Array(1).fill(null);

    public readonly inputProcessorArray: GameInputProcessor[] = new Array(InputFactory.getInstance()!.MAX).fill(null);

    public readonly unmappedInputProcessorArray: GameInputProcessor[] = new Array(InputFactory.getInstance()!.MAX).fill(null);

}

