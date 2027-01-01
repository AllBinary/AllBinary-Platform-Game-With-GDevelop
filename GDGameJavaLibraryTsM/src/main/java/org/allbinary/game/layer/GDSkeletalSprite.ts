
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { IllegalStateException } from '../../../../java/lang/IllegalStateException.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { HashMap } from '../../../../java/util/HashMap.js';
//not GWT import const HashMap

import { Image } from '../../../../javax/microedition/lcdui/Image.js';
//not GWT import const Image

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDWorldImage } from './GDWorldImage.js';
//sameFolderImports - not GWT import - same folder const GDWorldImage
//import { Factory } from './Factory.js';
//sameFolderImports - not GWT import - same folder const Factory
import { GDGameLayer } from './GDGameLayer.js';
//sameFolderImports - not GWT import - same folder const GDGameLayer

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
const jr$fround = globalThis.Math.fround;
const jr$imul = globalThis.Math.imul;
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
// A single optional animation binding per live layer. 
export class GDSkeletalSprite
            extends Object
         {
        

//inner= member=true isStatic=static
static Factory = class Factory
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


                //@Throws(Exception.constructor)
            
    public create(width: number, height: number): GDSkeletalSprite{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDSkeletalSprite.EMPTY;
    
}


}
//inner= member=true isStatic=static
static Texture = class Texture
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    public readonly width: number;

    public readonly height: number;

    public readonly pixels: number[];

public constructor (asset: string){

            super();
        
    let source: Image = GDWorldImage.load(asset)!;;
    
this.width= source.getWidth();
    
this.height= source.getHeight();
    
this.pixels= new Array(jr$imul(this.width, this.height)).fill(0);
    
source.getRGB(this.pixels, 0, this.width, 0, 0, this.width, this.height);
    
}


}
    public static readonly EMPTY: GDSkeletalSprite = new GDSkeletalSprite();

    private static readonly FACTORIES: HashMap<string, Factory> = new HashMap();

    public static register(key: string, factory: Factory){
GDSkeletalSprite.FACTORIES.put(key, factory);
    
}


                //@Throws(Exception.constructor)
            
    public static update(layer: GDGameLayer, key: string, millis: number){

                        if(layer.skeleton == GDSkeletalSprite.EMPTY)
                        
                                    {
                                    
    let factory = GDSkeletalSprite.FACTORIES.get(key)!;;
    

                        if(factory == 
                                    null
                                )
                        
                                    {
                                    


                            throw new IllegalStateException("Missing skeletal sprite factory " +key);
                    

                                    }
                                

    let width: number = layer.gdObject!.width;;
    

    let height: number = layer.gdObject!.height;;
    

                        if(width <= 0 || height <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
layer.skeleton= factory.create(width, height);
    

                                    }
                                

    let clip: string = layer.gdObject!.getAnimationFromIndex(layer.gdObject!.animation)!;;
    
layer.skeleton.setMixDuration(layer.gdObject!.animationMixingDuration);
    

    let pixels: number[] = layer.skeleton.advance(clip, (layer.animationPaused ? 0 : layer.skeleton.scaledMillis(millis, layer.gdObject!.timeScale)))!;;
    

                        if(pixels.length != 0)
                        
                                    {
                                    
                        if(layer.worldImage!.length == 0)
                        
                                    {
                                    
    let first: Image = Image.createRGBImage(pixels, layer.gdObject!.width, layer.gdObject!.height, true)!;;
    
layer.worldImage= [
new GDWorldImage(first)
                                                ];
    

                                    }
                                
layer.worldImage[0]!.setFrame(pixels);
    

                                    }
                                
}


    private fractionalMillis: number= 0.0;

    horizontalAnchor: number= 0.0;

    verticalAnchor: number= 0.0;

    public offsetX(width: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.round(jr$fround(jr$fround(width) *this.horizontalAnchor));;
    
}


    public offsetY(height: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.round(jr$fround(jr$fround(height) *this.verticalAnchor));;
    
}


    scaledMillis(elapsed: number, speed: number): number{

                        if(elapsed <= 0 || speed == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

    let scaled: number = this.fractionalMillis +Number(elapsed) *Math.abs(speed);;
    

    let whole: number = jr$d2l(scaled);;
    
this.fractionalMillis= scaled -Number(whole);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return whole;
    
}


    setMixDuration(seconds: number){
}


                //@Throws(Exception.constructor)
            
    advance(clip: string, millis: number): number[]{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return [];
    
}


}

