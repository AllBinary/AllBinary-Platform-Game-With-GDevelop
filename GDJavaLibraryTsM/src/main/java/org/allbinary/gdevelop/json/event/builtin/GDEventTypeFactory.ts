
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../../../java/lang/Object.js';
        
//not plain js import { StringUtil } 
const StringUtil = globalThis.org.allbinary.logic.string.StringUtil;
type StringUtil<T = any, U = any> = typeof StringUtil extends abstract new (...args: any[]) => infer Instance ? Instance : typeof StringUtil;

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
function jr$scmp(a: any, b: any): number { const size = globalThis.Math.min(a.length, b.length); for (let i = 0; i < size; i++) { const c = a.charCodeAt(i) - b.charCodeAt(i); if (c !== 0) return c; } return a.length - b.length; }

export class GDEventTypeFactory
            extends Object
         {
        

    private static readonly instance: GDEventTypeFactory = new GDEventTypeFactory();

    public static getInstance(): GDEventTypeFactory{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDEventTypeFactory.instance;
    
}


    public readonly COMMENT: string = "BuiltinCommonInstructions::Comment";

    public readonly FOR_EACH: string = "BuiltinCommonInstructions::ForEach";

    public readonly FOR_EACH_CHILD: string = "BuiltinCommonInstructions::ForEachChild";

    public readonly GROUP: string = "BuiltinCommonInstructions::Group";

    public readonly LINK: string = "BuiltinCommonInstructions::Link";

    public readonly REPEAT: string = "BuiltinCommonInstructions::Repeat";

    public readonly STANDARD: string = "BuiltinCommonInstructions::Standard";

    public readonly WHILE: string = "BuiltinCommonInstructions::While";

    public get(type: string): string{

                        if(jr$scmp(type, this.COMMENT) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.COMMENT;
    

                                    }
                                
                             else 
                        if(jr$scmp(type, this.FOR_EACH) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.FOR_EACH;
    

                                    }
                                
                             else 
                        if((this.FOR_EACH_CHILD === type) || ("BuiltinCommonInstructions::ForEachChildVariable" === type))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.FOR_EACH_CHILD;
    

                                    }
                                
                             else 
                        if(jr$scmp(type, this.GROUP) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.GROUP;
    

                                    }
                                
                             else 
                        if(jr$scmp(type, this.LINK) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.LINK;
    

                                    }
                                
                             else 
                        if(jr$scmp(type, this.REPEAT) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.REPEAT;
    

                                    }
                                
                             else 
                        if(jr$scmp(type, this.STANDARD) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.STANDARD;
    

                                    }
                                
                             else 
                        if(jr$scmp(type, this.WHILE) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.WHILE;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return StringUtil.getInstance()!.NULL_STRING;
    
}


}

