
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
        
//not plain js import { NullUtil } 
const NullUtil = globalThis.org.allbinary.logic.NullUtil;
type NullUtil<T = any, U = any> = typeof NullUtil extends abstract new (...args: any[]) => infer Instance ? Instance : typeof NullUtil;

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
function jr$bool(a: any): any { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.booleanValue ? a.booleanValue() : a.valueOf(); }
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
const jr$fround = globalThis.Math.fround;
function jr$null(): never { throw new TypeError('null'); }
function jr$num(a: any): any { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.doubleValue ? a.doubleValue() : a.longValue ? a.longValue() : a.valueOf(); }

export class GDVariableNameUtil
            extends Object
         {
        

    private static readonly instance: GDVariableNameUtil = new GDVariableNameUtil();

    public static getInstance(): GDVariableNameUtil{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDVariableNameUtil.instance;
    
}


    public readonly NOT_FOUND: any = NullUtil.getInstance()!.NULL_OBJECT;

private constructor (){

            super();
        }

convert(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[0] === 'number' && Number.isInteger(args[0])) return this.convert$overload1(args[0], args[1]);
   
    if (args.length === 2 && typeof args[0] === 'number' && Number.isInteger(args[0])) return this.convert$overload2(args[0], args[1]);
   
    if (args.length === 2 && typeof args[0] === 'number' && !Number.isInteger(args[0])) return this.convert$overload3(args[0], args[1]);
   
    if (args.length === 2 && typeof args[0] === 'number' && !Number.isInteger(args[0])) return this.convert$overload4(args[0], args[1]);
   
    if (args.length === 2 && typeof args[0] === 'boolean') return this.convert$overload5(args[0], args[1]);
   
    if (args.length === 2 && typeof args[0] === 'string') return this.convert$overload6(args[0], args[1]);
   
   throw new TypeError('No matching overload: convert'); }
  
    public convert$overload1(old: number, value: any): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (((value: any) => typeof value === 'number' || typeof value === 'bigint' || value instanceof globalThis.Object && typeof value.doubleValue === 'function')(value) ? jr$d2i(jr$num(value as Number)) : old);
    
}


    public convert$overload2(old: number, value: any): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (((value: any) => typeof value === 'number' || typeof value === 'bigint' || value instanceof globalThis.Object && typeof value.doubleValue === 'function')(value) ? jr$num(value as Number) : old);
    
}


    public convert$overload3(old: number, value: any): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (((value: any) => typeof value === 'number' || typeof value === 'bigint' || value instanceof globalThis.Object && typeof value.doubleValue === 'function')(value) ? jr$fround(jr$num(value as Number)) : old);
    
}


    public convert$overload4(old: number, value: any): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (((value: any) => typeof value === 'number' || typeof value === 'bigint' || value instanceof globalThis.Object && typeof value.doubleValue === 'function')(value) ? jr$num(value as Number) : old);
    
}


    public convert$overload5(old: boolean, value: any): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (((value: any) => typeof value === 'boolean' || value instanceof Boolean)(value) ? jr$bool(value as Boolean) : old);
    
}


    public arrayValue<T>(current: T, value: any): T{

                        if(value != 
                                    null
                                 && current.constructor == value.constructor)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value as T;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return current;
    
}


    public convert$overload6(old: string, value: any): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value.toString();;
    
}


}

