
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
        package org.allbinary.game.layer.form




        import java.lang.Object        
        
        
        import kotlin.Array
        import kotlin.reflect.KClass
                    
        

open public class GDFormInputProcessor
            : Object
         {
        
companion object {
            
    private val instance: GDFormInputProcessor = GDFormInputProcessor()

    val gdForm: GDForm = GDForm()

    open fun getInstance()
        //nullable =  from not(true or (false and true)) = 
: GDFormInputProcessor{

                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDFormInputProcessor.instance
}


        }
            
            //Auto Generated
            public constructor() : super()
            {
            }            
        
    open fun append(gdFormInput: GDFormInput)
        //nullable = true from not(false or (false and false)) = true
{
    //var gdFormInput = gdFormInput
}


    open fun open()
        //nullable = true from not(false or (false and true)) = true
{
}


    open fun close()
        //nullable = true from not(false or (false and true)) = true
{
}


    open fun reset()
        //nullable = true from not(false or (false and true)) = true
{
}


}
                
            

