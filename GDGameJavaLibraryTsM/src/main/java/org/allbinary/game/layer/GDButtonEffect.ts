
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

import { Image } from '../../../../javax/microedition/lcdui/Image.js';
//not GWT import const Image

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDRichText } from './GDRichText.js';
//sameFolderImports - not GWT import - same folder const GDRichText
import { GDWorldImage } from './GDWorldImage.js';
//sameFolderImports - not GWT import - same folder const GDWorldImage
import { GDGameLayer } from './GDGameLayer.js';
//sameFolderImports - not GWT import - same folder const GDGameLayer

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$div(a: number, b: number): number { if (b === 0) jr$zero(); return a / b | 0; }
const jr$fround = globalThis.Math.fround;
const jr$imul = globalThis.Math.imul;
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$lmax(a: any, b: any): any { return a >= b ? a : b; }
function jr$long(a: any): any { const b = (globalThis as any).BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lsub(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a - b; if (jr$safe(c)) return c; } return jr$long(jr$big(a) - jr$big(b)); }
function jr$nfe(a: any): never { const e: any = new Error(a === null || a === undefined ? 'Cannot parse null string' : a === '' ? 'empty String' : 'For input string: "' + a + '"'); e.name = 'java.lang.NumberFormatException'; throw e; }
function jr$null(): never { throw new TypeError('null'); }
function jr$pd(a: any): number { if (a === null || a === undefined) jr$null(); const m = /^([+-]?(?:\d+\.?\d*|\.\d+)(?:[eE][+-]?\d+)?)[fFdD]?$/.exec(a.trim()); if (m) return Number(m[1]); const b = a.trim(); return /^[+-]?NaN$/.test(b) ? NaN : /^[+-]?Infinity$/.test(b) ? Number(b) : jr$nfe(b); }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// State transitions for built-in sprite button effects with a single idle frame. 
export class GDButtonEffect
            extends Object
         {
        

    public static readonly EMPTY: GDButtonEffect = new GDButtonEffect();

    private mode: string = "";

    private state: string = "";

    private target_: string = "";

    private easing: string = "";

    private start: number= 0;

    private duration: number= 0;

    private from: number= 0.0;

    private to: number= 0.0;

    private value_: number= 0.0;

    private color_: number = 0xffffff;

    private fromColor: number= 0;

    private toColor: number= 0;

    private source: number[] = [];

    private output: number[] = [];

    private width: number= 0;

    private height: number= 0;

    private drawWidth: number= 0;

    private drawHeight: number= 0;

    private thickness: number= 0;

    private edge: number= 0;

    private outlined: boolean= false;

    private outline: number[] = [];

    public constructor(...args: any[]) {
        super();if(args.length === 0) {
            
            this.constructor$GDButtonEffect$0();
            
        }
        else if(args.length === 4) {
            
            this.constructor$GDButtonEffect$1(args[0], args[1], args[2], args[3]);
            
        }
        
    }
    
    private constructor$GDButtonEffect$0(): void {
        
    }
    
    private constructor$GDButtonEffect$1(mode: string, asset: string, thickness: number, outline: string): void {
        this.mode= mode;
    
this.thickness= thickness;
    

                        if(!(outline.length === 0))
                        
                                    {
                                    this.edge= GDRichText.rgb(outline);
    

                                    }
                                

                        if(mode.endsWith("ButtonAnimationName") || mode.endsWith("ButtonAngleTween"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let image: Image = GDWorldImage.load(asset)!;;
    
this.width= image.getWidth();
    
this.height= image.getHeight();
    
this.source= new Array(jr$imul(this.width, this.height)).fill(0);
    
image.getRGB(this.source, 0, this.width, 0, 0, this.width, this.height);
    

    }
    
    public target(): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.target_;
    
}


    public value(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.value_;
    
}


    public color(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.color_;
    
}


    ease(t: number): number{

                        if(("easeOutQuad" === this.easing))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return t *(2 -t);
    

                                    }
                                

                        if(("easeInOutQuad" === this.easing))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (t < 0.5 ? 2 *t *t : 1 -2 *(1 -t) *(1 -t));
    

                                    }
                                

                        if(("easeOutBounce" === this.easing))
                        
                                    {
                                    
                        if(t < 1 /2.75)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 7.5625 *t *t;
    

                                    }
                                

    let shift: number = (t < 2 /2.75 ? 1.5 : (t < 2.5 /2.75 ? 2.25 : 2.625));;
    

    let bump: number = t -shift /2.75;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 7.5625 *bump *bump +((shift == 1.5 ? 0.75 : (shift == 2.25 ? 0.9375 : 0.984375)));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return t;
    
}


                //@Throws(Exception.constructor)
            
    public update(layer: GDGameLayer, next: string, requested: string, now: number, easing: string, millis: number){

    let changed: boolean = !(next === this.state);;
    

                        if(changed)
                        
                                    {
                                    this.duration= ((this.state.length === 0) ? 0 : millis);
    
this.state= next;
    
this.start= now;
    
this.easing= easing;
    
this.target_= requested;
    

                        if(this.mode.endsWith("ButtonAnimationName"))
                        
                                    {
                                    
                        if(!(requested.length === 0) && layer.gdObject!.setAnimation(layer.gdObject!.getAnimation(requested)))
                        
                                    {
                                    layer.resetAnimation();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.mode.endsWith("ButtonColorTintTween"))
                        
                                    {
                                    this.fromColor= this.color_;
    
this.toColor= GDRichText.rgb(requested);
    

                                    }
                                
                             else 
                        if(!this.mode.endsWith("ButtonObjectEffects"))
                        
                                    {
                                    this.from= this.value_;
    
this.to= jr$pd(requested);
    

                                    }
                                

                                    }
                                
                             else 
                        if(this.duration == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let elapsed: number = jr$lmax(0, jr$lsub(now, this.start));;
    

                        if(elapsed >= this.duration)
                        
                                    {
                                    this.duration= 0;
    

                                    }
                                

    let progress: number = (this.duration == 0 ? 1 : this.ease(Number(elapsed) /Number(this.duration)));;
    
this.value_= this.from +(this.to -this.from) *progress;
    

                        if(this.mode.endsWith("ButtonAngleTween"))
                        
                                    {
                                    layer.gdObject!.setAngle$overload2((jr$l2i(jr$d2l(Math.round(this.value_))) << 16 >> 16), layer);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.mode.endsWith("ButtonScaleTween"))
                        
                                    {
                                    layer.gdObject!.scaleX= jr$fround(this.value_);
    
layer.gdObject!.scaleY= jr$fround(this.value_);
    

                                    }
                                

                        if(this.mode.endsWith("ButtonColorTintTween"))
                        
                                    {
                                    this.color_= 0;
    




                        for (
    let shift: number = 0;shift <= 16; shift= shift +8 | 0)
        {

    let a: number = (this.fromColor>>>shift)&255;;
    

    let b: number = (this.toColor>>>shift)&255;;
    
this.color_= this.color_ | (jr$l2i(jr$d2l(Math.round(a +(b -a | 0) *progress)))<<shift);
    
}


                                    }
                                
this.rasterize(layer);
    
}


    rasterize(layer: GDGameLayer){

                        if(this.source.length == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let scale: boolean = this.mode.endsWith("ButtonScaleTween")!;;
    
this.drawWidth= Math.max(1, (scale ? jr$l2i(jr$d2l(Math.round(this.width *this.value_))) : layer.gdObject!.width));
    
this.drawHeight= Math.max(1, (scale ? jr$l2i(jr$d2l(Math.round(this.height *this.value_))) : layer.gdObject!.height));
    

    let count: number = jr$imul(this.drawWidth, this.drawHeight);;
    

                        if(this.output.length < count)
                        
                                    {
                                    this.output= new Array(count).fill(0);
    

                                    }
                                

    let grey: boolean = ("BlackAndWhite" === this.target_)!;;
    

    let brightness: number = (this.mode.endsWith("ButtonObjectEffectTween") ? this.value_ : 1);;
    

    let red: number = (this.color_>>16&255) *brightness /255;;
    

    let green: number = (this.color_>>8&255) *brightness /255;;
    

    let blue: number = (this.color_&255) *brightness /255;;
    




                        for (
    let y: number = 0;y < this.drawHeight; y++)
        {

    let row: number = jr$imul((jr$div(jr$imul(y, this.height), this.drawHeight)), this.width);;
    




                        for (
    let x: number = 0;x < this.drawWidth; x++)
        {

    let px: number = this.source[row +jr$div(jr$imul(x, this.width), this.drawWidth)]!;;
    

    let r: number = Math.min(255, jr$d2i((px>>16&255) *red))!;;
    

    let g: number = Math.min(255, jr$d2i((px>>8&255) *green))!;;
    

    let b: number = Math.min(255, jr$d2i((px&255) *blue))!;;
    

    let rgb: number = (grey ? ((((r *299 +g *587 +b *114 | 0) /1000 | 0)) *0x010101 | 0) : r<<16 | g<<8 | b);;
    
this.output[jr$imul(y, this.drawWidth) +x]= (px&-16777216) | rgb;
    
}

}

this.outlined= ("Outline" === this.target_);
    

                        if(this.outlined)
                        
                                    {
                                    
                        if(this.outline.length != count)
                        
                                    {
                                    this.outline= new Array(count).fill(0);
    

                                    }
                                




                        for (
    let i: number = 0;i < count; i++)
        {
this.outline[i]= (this.output[i]&-16777216) | this.edge;
    
}


                                    }
                                
}


    public paint(graphics: Graphics, x: number, y: number): boolean{

                        if(this.output.length == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

                        if(this.outlined)
                        
                                    {
                                    



                        for (
    let step: number = 0;step < 16; step++)
        {

    let dx: number = jr$l2i(jr$d2l(Math.round(this.thickness *Math.cos(step *Math.PI /8))));;
    

    let dy: number = jr$l2i(jr$d2l(Math.round(this.thickness *Math.sin(step *Math.PI /8))));;
    
graphics.drawRGB(this.outline, 0, this.drawWidth, (x +dx | 0), (y +dy | 0), this.drawWidth, this.drawHeight, true);
    
}


                                    }
                                
graphics.drawRGB(this.output, 0, this.drawWidth, x, y, this.drawWidth, this.drawHeight, true);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


}

