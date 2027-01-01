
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

        


            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { IndexedAnimation } from '../../../../org/allbinary/animation/IndexedAnimation.js';
//not GWT import const IndexedAnimation

import { IndexedAnimationBehavior } from '../../../../org/allbinary/animation/IndexedAnimationBehavior.js';
//not GWT import const IndexedAnimationBehavior

import { GDObject } from '../../../../org/allbinary/game/layout/GDObject.js';
//not GWT import const GDObject

//not plain js import { CommonStrings } 
const CommonStrings = globalThis.org.allbinary.string.CommonStrings;
type CommonStrings<T = any, U = any> = typeof CommonStrings extends abstract new (...args: any[]) => infer Instance ? Instance : typeof CommonStrings;

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDAnimationBehaviorBase } from './GDAnimationBehaviorBase.js';
//sameFolderImports - not GWT import - same folder const GDAnimationBehaviorBase

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$ladd(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a + b; if (jr$safe(c)) return c; } return jr$long(jr$big(a) + jr$big(b)); }
function jr$ldiv(a: any, b: any): any { if (b == 0) jr$zero(); return typeof a === 'number' && typeof b === 'number' ? globalThis.Math.trunc(a / b) + 0 : jr$long(jr$big(a) / jr$big(b)); }
function jr$lit(a: string): any { return (globalThis as any).BigInt(a); }
function jr$lmin(a: any, b: any): any { return a <= b ? a : b; }
function jr$long(a: any): any { const b = (globalThis as any).BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lrem(a: any, b: any): any { if (b == 0) jr$zero(); return typeof a === 'number' && typeof b === 'number' ? a % b + 0 : jr$long(jr$big(a) % jr$big(b)); }
function jr$lsub(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a - b; if (jr$safe(c)) return c; } return jr$long(jr$big(a) - jr$big(b)); }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }

export class GDIndividualAnimationBehavior extends GDAnimationBehaviorBase {
        

    private static readonly instance: GDIndividualAnimationBehavior = new GDIndividualAnimationBehavior();

    public static getInstance(): GDIndividualAnimationBehavior{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDIndividualAnimationBehavior.instance;
    
}


    static hasAnimationEnded(current: IndexedAnimation): boolean{

                        if(!current.isLastFrame() ||  !(current.getAnimationBehavior() instanceof IndexedAnimationBehavior))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

    let behavior: IndexedAnimationBehavior = current.getAnimationBehavior() as IndexedAnimationBehavior;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return behavior.loopTotal >= 0 && behavior.elapsedTime >= behavior.frameDelayTime;
    
}


    public animate(gdObject: GDObject, initIndexedAnimationInterfaceArray: IndexedAnimation[], timeDelta: number){

 try { 
                        if(timeDelta <= 0 || gdObject!.timeScale == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let indexedAnimation: IndexedAnimation = initIndexedAnimationInterfaceArray[gdObject!.animation]!;;
    

    let expected: number = gdObject!.animationFrameCount()!;;
    

                        if(expected > 0 && expected != indexedAnimation!.getSize())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let timing: IndexedAnimationBehavior = indexedAnimation!.getAnimationBehavior() as IndexedAnimationBehavior;;
    

    let forward: boolean = gdObject!.timeScale > 0;;
    

    let looping: boolean = timing.loopTotal < 0;;
    

    let delay: number = timing.frameDelayTime;;
    

    let scaledDelta: number = jr$d2l(Math.round(Number(timeDelta) *Math.abs(gdObject!.timeScale)));;
    

    let elapsed: number = jr$ladd(jr$lmin(timing.elapsedTime, jr$lsub(jr$lit('9223372036854775807'), scaledDelta)), scaledDelta);;
    

    let steps: number = (delay > 0 ? jr$ldiv(elapsed, delay) : 1);;
    
timing.elapsedTime= (delay > 0 ? jr$lrem(elapsed, delay) : 0);
    

    let size: number = indexedAnimation!.getSize()!;;
    

                        if(looping && size > 0)
                        
                                    {
                                    steps= jr$lrem(steps, size);
    

                                    }
                                
                        else {
                            steps= jr$lmin(steps, Math.max(1, size));
    

                        }
                            

        while(steps > 0)
        {

                        if(!looping && forward && indexedAnimation!.isLastFrame())
                        
                                    {
                                    timing.elapsedTime= delay;
    
break;

                    

                                    }
                                

                        if(forward)
                        
                                    {
                                    indexedAnimation!.nextFrame();
    

                                    }
                                
                        else {
                            indexedAnimation!.previousFrame();
    

                        }
                            
steps= jr$lsub(steps, 1);
    
}

 }
 catch (caught: any) {
 {
  const e = caught;
  

    let commonStrings: CommonStrings = CommonStrings.getInstance()!;;
    
this.logUtil!.put(commonStrings!.EXCEPTION, this, "animate", e);
    

 }
   }
 
}


}

