
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
            import { Integer } from '../../../../java/lang/Integer.js';
        
            import { StringBuilder } from '../../../../java/lang/StringBuilder.js';
        
import { HashMap } from '../../../../java/util/HashMap.js';
//not GWT import const HashMap

import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

import { Image } from '../../../../javax/microedition/lcdui/Image.js';
//not GWT import const Image

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDRichText } from './GDRichText.js';
//sameFolderImports - not GWT import - same folder const GDRichText
import { GDWorldImage } from './GDWorldImage.js';
//sameFolderImports - not GWT import - same folder const GDWorldImage

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
const jr$imul = globalThis.Math.imul;
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$regex(a: string, flags: string, isWhole?: boolean): RegExp { const m = /^\(\?([ims]+)\)/.exec(a); const b = m ? a.substring(m[0]!.length) : a; return new RegExp(isWhole ? '^(?:' + b + ')$' : b, flags + (m ? m[1] : '')); }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$split(a: any, b: string, limit: number = 0): string[] { const c = jr$regex(b, 'g'); const d: string[] = []; let start = 0; let m; while ((limit <= 0 || d.length < limit - 1) && (m = c.exec(a)) !== null) { if (m[0]!.length === 0) { c.lastIndex++; if (m.index === 0 || m.index >= a.length) continue; } d.push(a.substring(start, m.index)); start = m.index + m[0]!.length; } if (d.length === 0) return [a]; d.push(a.substring(start)); if (limit === 0) while (d.length > 0 && d[d.length - 1] === '') d.pop(); return d; }
// Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 
export class GDBitmapText
            extends Object
         {
        

    public static readonly EMPTY: GDBitmapText = new GDBitmapText();

    private readonly glyphs: HashMap<Integer, number[]> = new HashMap();

    private lineHeight: number= 0;

    private wrap: number= 0;

    private atlasWidth: number= 0;

    private scale: number= 0.0;

    private atlas: number[] = [];

    private pixels: number[] = [];

    private mask: number[] = [];

    private width_: number= 0;

    private height_: number= 0;

    private tint_: number= 0;

    private text_: string = "";

    private recolor: boolean = true;

    private outlined: string = "";

    private buttonThickness: number= 0;

    private buttonColor: number= 0;

    private buttonPixels: number[] = [];

    public buttonOutline(thickness: number, color: string){

                        if(this == GDBitmapText.EMPTY)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let edge: number = (thickness > 0 &&  !(color.length === 0) ? GDRichText.rgb(color) : 0);;
    

                        if(this.buttonThickness == thickness && this.buttonColor == edge)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.buttonThickness= thickness;
    
this.buttonColor= edge;
    
this.recolor= true;
    
}


    public constructor(...args: any[]) {
        super();if(args.length === 0) {
            
            this.constructor$GDBitmapText$0();
            
        }
        else if(args.length === 6) {
            
            this.constructor$GDBitmapText$1(args[0], args[1], args[2], args[3], args[4], args[5]);
            
        }
        
    }
    
    private constructor$GDBitmapText$0(): void {
        
    }
    
    private constructor$GDBitmapText$1(asset: string, metrics: string, scale: number, wrap: number, tint: number, initial: string): void {
        
    let image: Image = GDWorldImage.load(asset)!;;
    
this.atlasWidth= image.getWidth();
    
this.atlas= new Array(jr$imul(this.atlasWidth, image.getHeight())).fill(0);
    
image.getRGB(this.atlas, 0, this.atlasWidth, 0, 0, this.atlasWidth, image.getHeight());
    
this.scale= scale;
    
this.wrap= wrap;
    
this.tint_= tint;
    

    let fields: string[] = jr$split(metrics, ",")!;;
    
this.lineHeight= Integer.parseInt(fields[0]!);
    




                        for (
    let i: number = 1;(i +7 | 0) < fields.length; i= i +8 | 0)
        {

    let glyph: number[] = new Array(7).fill(0);;
    




                        for (
    let k: number = 0;k < 7; k++)
        {
glyph[k]= Integer.parseInt(fields[i +k +1]!);
    
}

this.glyphs.put(Integer.parseInt(fields[i]!), glyph);
    
}


    let value: StringBuilder = new StringBuilder();;
    

                        if(!(initial.length === 0))
                        
                                    {
                                    
                        for (const code of jr$split(initial, ","))
        {
value.append(String.fromCharCode(Integer.parseInt(code)));
    
}


                                    }
                                
this.setText(value.toString());
    

    }
    
    public text(): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.text_;
    
}


    public tint(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.tint_;
    
}


    public width(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.width_;
    
}


    public height(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.height_;
    
}


    public setTint(color: number){

                        if(this != GDBitmapText.EMPTY && this.tint_ != color)
                        
                                    {
                                    this.tint_= color;
    
this.recolor= true;
    

                                    }
                                
}


    wordWidth(start: number): number{

    let length: number = 0;;
    




                        for (
    let i: number = start;i < this.text_.length &&  !/[\t-\r\x1c-\x20\u1680\u2000-\u2006\u2008-\u200a\u2028\u2029\u205f\u3000]/.test(this.text_[i]); i= i +1 | 0)
        {

    let glyph: number[] = this.glyphs.get(this.text_[i].charCodeAt(0))!;;
    

                        if(glyph != 
                                    null
                                )
                        
                                    {
                                    length= length +glyph[6] | 0;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return length;
    
}


    public colorGlyphs(symbols: string, rgb: number){
this.outlined= ((rgb&0xffffff) == 0xffffff ? symbols : "");
    




                        for (
    let i: number = 0;i < symbols.length; i++)
        {

    let glyph: number[] = this.glyphs.get(symbols[i].charCodeAt(0))!;;
    

                        if(glyph == 
                                    null
                                )
                        
                                    {
                                    

                        continue

                                    }
                                




                        for (
    let y: number = 0;y < glyph[3]; y++)
        {

    let start: number = jr$imul((glyph[1] +y), this.atlasWidth) +glyph[0] | 0;;
    




                        for (
    let x: number = 0;x < glyph[2]; x++)
        {
this.atlas[start +x]= (this.atlas[start +x]&-16777216) | (rgb&0xffffff);
    
}

}

}

}


    public setText(value: string){

                        if(this == GDBitmapText.EMPTY || (this.text_ === value))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.text_= value;
    

    let maxWidth: number = 0;;
    




                        for (
    let pass: number = 0;pass < 2; pass++)
        {

    let x: number = 0;;
    

    let y: number = 0;;
    




                        for (
    let i: number = 0;i < value.length; i++)
        {

    let letter: string = value[i]!;;
    

                        if(letter == '\n')
                        
                                    {
                                    x= 0;
    
y= y +this.lineHeight | 0;
    


                        continue

                                    }
                                

    let glyph: number[] = this.glyphs.get(letter.charCodeAt(0))!;;
    

                        if(glyph == 
                                    null
                                )
                        
                                    {
                                    

                        continue

                                    }
                                

                        if(this.wrap > 0 && x > 0 && i > 0 && /[\t-\r\x1c-\x20\u1680\u2000-\u2006\u2008-\u200a\u2028\u2029\u205f\u3000]/.test(value[(i -1 | 0)]) && (x +this.wordWidth(i) | 0) *this.scale > this.wrap)
                        
                                    {
                                    x= 0;
    
y= y +this.lineHeight | 0;
    

                                    }
                                

                        if(pass == 1)
                        
                                    {
                                    
                        if(this.outlined.indexOf(letter) >= 0)
                        
                                    {
                                    this.outline(glyph, (x +glyph[4] | 0), (y +glyph[5] | 0));
    

                                    }
                                
this.drawGlyph(glyph, (x +glyph[4] | 0), (y +glyph[5] | 0));
    

                                    }
                                
maxWidth= Math.max(maxWidth, (x +glyph[4] +glyph[2] | 0));
    
x= x +glyph[6] | 0;
    
}


                        if(pass == 0)
                        
                                    {
                                    this.width_= Math.max(1, jr$d2i(Math.ceil(maxWidth *this.scale)));
    
this.height_= Math.max(1, jr$d2i(Math.ceil((y +this.lineHeight | 0) *this.scale)));
    
this.mask= new Array(jr$imul(this.width_, this.height_)).fill(0);
    
this.pixels= new Array(this.mask.length).fill(0);
    

                                    }
                                
}

this.recolor= true;
    
}


    drawGlyph(glyph: number[], dx: number, dy: number){

    let left: number = jr$l2i(jr$d2l(Math.round(dx *this.scale)));;
    

    let top: number = jr$l2i(jr$d2l(Math.round(dy *this.scale)));;
    




                        for (
    let y: number = 0;y < glyph[3] *this.scale && (top +y | 0) < this.height_; y= y +1 | 0)
        {

                        if((top +y | 0) < 0)
                        
                                    {
                                    

                        continue

                                    }
                                




                        for (
    let x: number = 0;x < glyph[2] *this.scale && (left +x | 0) < this.width_; x= x +1 | 0)
        {

                        if((left +x | 0) < 0)
                        
                                    {
                                    

                        continue

                                    }
                                

    let pixel: number = this.atlas[jr$imul((glyph[1] +jr$d2i(y /this.scale)), this.atlasWidth) +glyph[0] +jr$d2i(x /this.scale)]!;;
    

                        if((pixel>>>24) != 0)
                        
                                    {
                                    this.mask[jr$imul((top +y), this.width_) +left +x]= pixel;
    

                                    }
                                
}

}

}


    outline(glyph: number[], dx: number, dy: number){

    let left: number = jr$d2i(dx *this.scale);;
    

    let top: number = jr$d2i(dy *this.scale);;
    




                        for (
    let y: number = 0;y < glyph[3] *this.scale; y++)
        {




                        for (
    let x: number = 0;x < glyph[2] *this.scale; x++)
        {

    let pixel: number = this.atlas[jr$imul((glyph[1] +jr$d2i(y /this.scale)), this.atlasWidth) +glyph[0] +jr$d2i(x /this.scale)]!;;
    

                        if((pixel>>>24) < 128)
                        
                                    {
                                    

                        continue

                                    }
                                




                        for (
    let row: number = Math.max(0, (top +y -1 | 0))!;row <= Math.min((this.height_ -1 | 0), (top +y +1 | 0)); row= row +1 | 0)
        {




                        for (
    let col: number = Math.max(0, (left +x -1 | 0))!;col <= Math.min((this.width_ -1 | 0), (left +x +1 | 0)); col= col +1 | 0)
        {

    let index: number = jr$imul(row, this.width_) +col | 0;;
    

                        if(this.mask[index] == 0)
                        
                                    {
                                    this.mask[index]= -14671840;
    

                                    }
                                
}

}

}

}

}


    public paint(graphics: Graphics, x: number, y: number){

                        if(this.pixels.length == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.recolor)
                        
                                    {
                                    
                        if(this.buttonThickness > 0 && this.buttonPixels!.length != this.mask.length)
                        
                                    {
                                    this.buttonPixels= new Array(this.mask.length).fill(0);
    

                                    }
                                




                        for (
    let i: number = 0;i < this.mask.length; i++)
        {

    let pixel: number = this.mask[i]!;;
    

                        if(this.buttonThickness > 0)
                        
                                    {
                                    this.buttonPixels[i]= (pixel&-16777216) | (this.buttonColor&0xffffff);
    

                                    }
                                

    let red: number = (((pixel>>>16)&255) *((this.tint_>>>16)&255) /255 | 0);;
    

    let green: number = (((pixel>>>8)&255) *((this.tint_>>>8)&255) /255 | 0);;
    

    let blue: number = ((pixel&255) *(this.tint_&255) /255 | 0);;
    
this.pixels[i]= (pixel&-16777216) | (red<<16) | (green<<8) | blue;
    
}

this.recolor= false;
    

                                    }
                                

                        if(this.buttonThickness > 0)
                        
                                    {
                                    



                        for (
    let step: number = 0;step < 16; step++)
        {

    let dx: number = jr$l2i(jr$d2l(Math.round(this.buttonThickness *Math.cos(step *Math.PI /8))));;
    

    let dy: number = jr$l2i(jr$d2l(Math.round(this.buttonThickness *Math.sin(step *Math.PI /8))));;
    
graphics.drawRGB(this.buttonPixels, 0, this.width_, (x +dx | 0), (y +dy | 0), this.width_, this.height_, true);
    
}


                                    }
                                
graphics.drawRGB(this.pixels, 0, this.width_, x, y, this.width_, this.height_, true);
    
}


}

