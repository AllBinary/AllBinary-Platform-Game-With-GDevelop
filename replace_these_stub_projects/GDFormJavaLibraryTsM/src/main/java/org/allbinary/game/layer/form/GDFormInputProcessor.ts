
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

        


            import { Object } from '../../../../../java/lang/Object.js';
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDForm } from './GDForm.js';
//sameFolderImports - not GWT import - same folder const GDForm
import { GDFormInput } from './GDFormInput.js';
//sameFolderImports - not GWT import - same folder const GDFormInput

export class GDFormInputProcessor
            extends Object
         {
        

    private static readonly instance: GDFormInputProcessor = new GDFormInputProcessor();

    public static readonly gdForm: GDForm = new GDForm();

    public static getInstance(): GDFormInputProcessor{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDFormInputProcessor.instance;
    
}


    public append(gdFormInput: GDFormInput){
}


    public open(){
}


    public close(){
}


    public reset(){
}


}

