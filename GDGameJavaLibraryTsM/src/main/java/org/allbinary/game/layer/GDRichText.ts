
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
            import { Integer } from '../../../../java/lang/Integer.js';
        
import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDGameLayer } from './GDGameLayer.js';
//sameFolderImports - not GWT import - same folder const GDGameLayer
//import { Renderer } from './Renderer.js';
//sameFolderImports - not GWT import - same folder const Renderer

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
// Text properties used by BBText and label-effect events. 
export class GDRichText
            extends Object
         {
        

//inner= member=true isStatic=static
static Renderer = class Renderer
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    public paint(style: GDRichText, graphics: Graphics, layer: GDGameLayer, x: number, y: number): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}


}
    public static readonly NONE: GDRichText = new GDRichText();

    private static renderer = new GDRichText.Renderer();

    public static install(renderer: Renderer){
GDRichText.renderer= renderer;
    
}


    public static rgb(value: string): number{

                        if(value.startsWith("#"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Integer.parseInt(value.substring(1), 16);;
    

                                    }
                                

    let first: number = value.indexOf(';')!;;
    

    let last: number = value.lastIndexOf(';')!;;
    

                        if(first <= 0 || first == last)
                        
                                    {
                                    


                            throw new IllegalArgumentException(value);
                    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (Integer.parseInt(value.substring(0, first))<<16) | (Integer.parseInt(value.substring((first +1 | 0), last))<<8) | Integer.parseInt(value.substring((last +1 | 0)));
    
}


    public markup: boolean= false;

    public family: string = "Arial";

    public align: string = "left";

    public size: number = 24;

    public fontScale: number = 1;

    public fontPixels: number = 24;

    public naturalWrap: number= 0.0;

    public refreshDimensions(){
this.size= Math.max(1, jr$l2i(jr$d2l(Math.round(this.fontPixels *this.fontScale))));
    
this.wrap= Math.max(0, jr$l2i(jr$d2l(Math.round(this.naturalWrap *this.fontScale))));
    
}


    public wrap: number= 0;

    public color: number = 0xffffff;

    public outline: number= 0;

    public outlineWidth: number= 0;

    public shadow: boolean= false;

    public shadowColor: number= 0;

    public distance: number= 0;

    public direction: number= 0.0;

    public drawnLines: number= 0;

    public drawnStyles: number= 0;

    public configure(font: string, alignment: string, fontSize: number, color: number, width: number){
this.markup= true;
    
this.family= font;
    
this.align= alignment;
    
this.size= fontSize;
    
this.fontPixels= fontSize;
    
this.naturalWrap= width;
    
this.color= color;
    
this.wrap= width;
    
}


    public configureOutlined(alignment: string, fontSize: number, color: number, width: number, strokeColor: string, strokeWidth: number){
this.configure(this.family, alignment, fontSize, color, width);
    
this.markup= false;
    
this.outline= GDRichText.rgb(strokeColor);
    
this.outlineWidth= strokeWidth;
    
}


    public paint(graphics: Graphics, layer: GDGameLayer, x: number, y: number): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDRichText.renderer.paint(this, graphics, layer, x, y);;
    
}


}

