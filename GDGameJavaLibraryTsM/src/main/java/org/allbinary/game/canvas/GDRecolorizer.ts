
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { System } from '../../../../java/lang/System.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { HashMap } from '../../../../java/util/HashMap.js';
//not GWT import const HashMap

import { Image } from '../../../../javax/microedition/lcdui/Image.js';
//not GWT import const Image

import { GDWorldImage } from '../../../../org/allbinary/game/layer/GDWorldImage.js';
//not GWT import const GDWorldImage

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //import { Rule } from './Rule.js';
//sameFolderImports - not GWT import - same folder const Rule
//import { Hsl } from './Hsl.js';
//sameFolderImports - not GWT import - same folder const Hsl
import { GDInstructionOperands } from './GDInstructionOperands.js';
//sameFolderImports - not GWT import - same folder const GDInstructionOperands

const jr$imul = globalThis.Math.imul;
// Recolor each source texture independently. Later matches take precedence, without changing the shared asset. 
export class GDRecolorizer
            extends Object
         {
        

//inner= member=true isStatic=static
static Hsl = class Hsl
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    hue: number= 0.0;

    saturation: number= 0.0;

    lightness: number= 0.0;

 constructor (color: number){

            super();
        this.set(color);
    
}


    set(color: number){

    let r: number = (color>>16&255) /255.0;;
    

    let g: number = (color>>8&255) /255.0;;
    

    let b: number = (color&255) /255.0;;
    

    let high: number = Math.max(r, Math.max(g, b))!;;
    

    let low: number = Math.min(r, Math.min(g, b))!;;
    

    let range: number = high -low;;
    
this.lightness= (high +low) /2;
    

                        if(range == 0)
                        
                                    {
                                    this.hue= 0;
    
this.saturation= 0;
    

                                    }
                                
                        else {
                            this.saturation= range /((this.lightness > 0.5 ? 2 -high -low : high +low));
    

                        if(high == r)
                        
                                    {
                                    this.hue= (g -b) /range +((g < b ? 6 : 0));
    

                                    }
                                
                             else 
                        if(high == g)
                        
                                    {
                                    this.hue= (b -r) /range +2;
    

                                    }
                                
                        else {
                            this.hue= (r -g) /range +4;
    

                        }
                            
this.hue /= 6;
    

                        }
                            
}


}
//inner= member=true isStatic=static
static Rule = class Rule
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*/
    static clamp(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.max(0, Math.min(1, value));;
    
}


    static wrap(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value -Math.floor(value);
    
}

/**/


    private readonly from;

    private readonly to;

    private readonly hueScope: number;

    private readonly saturationScope: number;

    private readonly lightnessScope: number;

 constructor (from: number, to: number, hue: number, saturation: number, lightness: number){

            super();
        this.from= new GDRecolorizer.Hsl(from);
    
this.to= new GDRecolorizer.Hsl(to);
    
this.hueScope= Math.max(0, hue /360);
    
this.saturationScope= Math.max(0, saturation /100);
    
this.lightnessScope= Math.max(0, lightness /100);
    
}


    matches(pixel: Hsl): boolean{

    let difference: number = Rule.wrap(pixel.hue -this.from.hue +0.5) -0.5;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.hueScope >= 0.5 || Math.abs(difference) <= this.hueScope) && Math.abs(pixel.saturation -this.from.saturation) <= this.saturationScope && Math.abs(pixel.lightness -this.from.lightness) <= this.lightnessScope;
    
}


    rgb(pixel: Hsl): number{

    let hue: number = 360 *((pixel.saturation == 0 ? this.to.hue : Rule.wrap(pixel.hue -this.from.hue +this.to.hue)));;
    

    let saturation: number = (pixel.lightness > 0.999 ? this.to.saturation : Rule.clamp(pixel.saturation +this.to.saturation -this.from.saturation));;
    

    let lightness: number = Rule.clamp(pixel.lightness +this.to.lightness -this.from.lightness)!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDInstructionOperands.channel(hue, saturation, lightness, 0)<<16 | GDInstructionOperands.channel(hue, saturation, lightness, 8)<<8 | GDInstructionOperands.channel(hue, saturation, lightness, 4);
    
}


}
    public static readonly EMPTY: GDRecolorizer = new GDRecolorizer();

    static apply(pixels: number[], rules: Rule[]){

    let pixel = new GDRecolorizer.Hsl(0);;
    




                        for (
    let i: number = 0;i < pixels.length; i++)
        {

    let color: number = pixels[i]!;;
    

                        if((color>>>24) == 0)
                        
                                    {
                                    

                        continue

                                    }
                                
pixel.set(color);
    




                        for (
    let j: number = rules.length -1;j >= 0; j--)
        {

                        if(rules[j]!.matches(pixel))
                        
                                    {
                                    pixels[i]= (color&-16777216) | rules[j]!.rgb(pixel);
    
break;

                    

                                    }
                                
}

}

}


    private rules: Rule[];

    private sources: GDWorldImage[][];

    private readonly rendered: HashMap<GDWorldImage, GDWorldImage> = new HashMap();

    public constructor(...args: any[]) {
        super();if(args.length === 0) {
            
            this.constructor$GDRecolorizer$0();
            
        }
        else if(args.length === 3) {
            
            this.constructor$GDRecolorizer$1(args[0], args[1], args[2]);
            
        }
        
    }
    
    private constructor$GDRecolorizer$0(): void {
        this.rules= [];
    
this.sources= new Array(0).fill(null).map(() => new Array(0).fill(null))
                                                            ;
    

    }
    
    private constructor$GDRecolorizer$1(previous: GDRecolorizer, sources: GDWorldImage[][], rule: Rule): void {
        this.sources= sources;
    
this.rules= new Array((previous.rules.length +1 | 0)).fill(null);
    
System.arraycopy(previous.rules, 0, this.rules, 0, previous.rules.length);
    
this.rules[previous.rules.length]= rule;
    

    }
    
    public frame(animation: number, frame: number): GDWorldImage{

    let frames: GDWorldImage[] = this.sources[Math.max(0, Math.min(animation, this.sources.length -1))]!;;
    

    let source: GDWorldImage = frames[Math.floorMod(frame, frames.length)]!;;
    

                        if(!this.rendered.containsKey(source))
                        
                                    {
                                    
    let image: Image = source.getSource()!;;
    

    let width: number = image.getWidth()!;;
    

    let height: number = image.getHeight()!;;
    

    let pixels: number[] = new Array(jr$imul(width, height)).fill(0);;
    
image.getRGB(pixels, 0, width, 0, 0, width, height);
    
GDRecolorizer.apply(pixels, this.rules);
    

    let mapped: GDWorldImage = new GDWorldImage(image);;
    
mapped.setFrame(pixels);
    
this.rendered.put(source, mapped);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.rendered.get(source);;
    
}


}

