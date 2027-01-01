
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
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { Animation } from '../../../../org/allbinary/animation/Animation.js';
//not GWT import const Animation

import { AnimationInterfaceFactoryInterface } from '../../../../org/allbinary/animation/AnimationInterfaceFactoryInterface.js';
//not GWT import const AnimationInterfaceFactoryInterface

import { ProceduralAnimationInterfaceFactoryInterface } from '../../../../org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.js';
//not GWT import const ProceduralAnimationInterfaceFactoryInterface

import { ScaleProperties } from '../../../../org/allbinary/media/ScaleProperties.js';
//not GWT import const ScaleProperties

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDPrimitiveDrawing } from './GDPrimitiveDrawing.js';
//sameFolderImports - not GWT import - same folder const GDPrimitiveDrawing

export class GDPrimitiveDrawingAnimationFactory
            extends Object
         implements AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface {
        

    private clearBetweenFrames: boolean;

    private absolute: boolean;

    private filled: boolean;

    private outlineSize: number;

    private outlineColor: number;

    private fillColor: number;

    public constructor(...args: any[]) {
        super();if(args.length === 0) {
            
            this.constructor$GDPrimitiveDrawingAnimationFactory$0();
            
        }
        else if(args.length === 5) {
            
            this.constructor$GDPrimitiveDrawingAnimationFactory$1(args[0], args[1], args[2], args[3], args[4]);
            
        }
        else if(args.length === 6) {
            
            this.constructor$GDPrimitiveDrawingAnimationFactory$2(args[0], args[1], args[2], args[3], args[4], args[5]);
            
        }
        
    }
    
    private constructor$GDPrimitiveDrawingAnimationFactory$0(): void {
        
        this.constructor$GDPrimitiveDrawingAnimationFactory$1(false, true, 1, 0, 0xffffff);
        

                            //For kotlin this is before the body of the constructor.
                    

    }
    
    private constructor$GDPrimitiveDrawingAnimationFactory$1(absolute: boolean, filled: boolean, outlineSize: number, outlineColor: number, fillColor: number): void {
        
        this.constructor$GDPrimitiveDrawingAnimationFactory$2(absolute, filled, outlineSize, outlineColor, fillColor, true);
        

                            //For kotlin this is before the body of the constructor.
                    

    }
    
    private constructor$GDPrimitiveDrawingAnimationFactory$2(absolute: boolean, filled: boolean, outlineSize: number, outlineColor: number, fillColor: number, clearBetweenFrames: boolean): void {
        this.clearBetweenFrames= clearBetweenFrames;
    
this.absolute= absolute;
    
this.filled= filled;
    
this.outlineSize= Math.max(0, outlineSize);
    
this.outlineColor= outlineColor;
    
this.fillColor= fillColor;
    

    }
    
    drawing(): GDPrimitiveDrawing{

    let drawing: GDPrimitiveDrawing = new GDPrimitiveDrawing();;
    
drawing.clearBetweenFrames= this.clearBetweenFrames;
    
drawing.absolute= this.absolute;
    
drawing.filled= this.filled;
    
drawing.outlineSize= this.outlineSize;
    
drawing.color(false, this.outlineColor);
    
drawing.color(true, this.fillColor);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return drawing;
    
}


                //@Throws(Exception.constructor)
            
    public getInstance(instanceId: number): Animation{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.drawing();;
    
}


                //@Throws(Exception.constructor)
            
    public getInstanceAnimation(animationInterface: Animation): Animation{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.drawing();;
    
}


    public setInitialScale(scaleProperties: ScaleProperties){
}


}

