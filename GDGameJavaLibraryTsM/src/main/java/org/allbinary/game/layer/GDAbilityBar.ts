
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
        
            import { IllegalStateException } from '../../../../java/lang/IllegalStateException.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
            import { Integer } from '../../../../java/lang/Integer.js';
        
            import { Long } from '../../../../java/lang/Long.js';
        
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

import { Image } from '../../../../javax/microedition/lcdui/Image.js';
//not GWT import const Image

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDWorldImage } from './GDWorldImage.js';
//sameFolderImports - not GWT import - same folder const GDWorldImage
//import { Slot } from './Slot.js';
//sameFolderImports - not GWT import - same folder const Slot

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
const jr$imul = globalThis.Math.imul;
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$ladd(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a + b; if (jr$safe(c)) return c; } return jr$long(jr$big(a) + jr$big(b)); }
function jr$ldiv(a: any, b: any): any { if (b == 0) jr$zero(); return typeof a === 'number' && typeof b === 'number' ? globalThis.Math.trunc(a / b) + 0 : jr$long(jr$big(a) / jr$big(b)); }
function jr$lmax(a: any, b: any): any { return a >= b ? a : b; }
function jr$lmin(a: any, b: any): any { return a <= b ? a : b; }
function jr$lmul(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a * b + 0; if (jr$safe(c)) return c; } return jr$long(jr$big(a) * jr$big(b)); }
function jr$long(a: any): any { const b = (globalThis as any).BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lsub(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a - b; if (jr$safe(c)) return c; } return jr$long(jr$big(a) - jr$big(b)); }
function jr$regex(a: string, flags: string, isWhole?: boolean): RegExp { const m = /^\(\?([ims]+)\)/.exec(a); const b = m ? a.substring(m[0]!.length) : a; return new RegExp(isWhole ? '^(?:' + b + ')$' : b, flags + (m ? m[1] : '')); }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$split(a: any, b: string, limit: number = 0): string[] { const c = jr$regex(b, 'g'); const d: string[] = []; let start = 0; let m; while ((limit <= 0 || d.length < limit - 1) && (m = c.exec(a)) !== null) { if (m[0]!.length === 0) { c.lastIndex++; if (m.index === 0 || m.index >= a.length) continue; } d.push(a.substring(start, m.index)); start = m.index + m[0]!.length; } if (d.length === 0) return [a]; d.push(a.substring(start)); if (limit === 0) while (d.length > 0 && d[d.length - 1] === '') d.pop(); return d; }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 
export class GDAbilityBar
            extends Object
         {
        

//inner= member=true isStatic=static
static Slot = class Slot
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    id: string = "";

    name: string = "";

    key: string = "";

    icon: number= 0;

    interval: number= 0;

    deadline: number= 0;

    maximum: number= 0;

    charges: number= 0;

    locked: boolean= false;

    highlighted: boolean= false;

    triggered: boolean= false;

    held: boolean= false;

    reset(){
this.deadline= 0;
    
this.charges= this.maximum;
    
}


    advance(now: number){
this.triggered= false;
    

                        if(this.deadline == 0 || this.deadline > now)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.maximum > 0 && this.charges < this.maximum)
                        
                                    {
                                    this.charges= this.charges +1 | 0;
    

                                    }
                                
this.deadline= (this.charges < this.maximum ? jr$ladd(now, this.interval) : 0);
    
}


    trigger(now: number){

                        if(this.locked || this.triggered || ((this.maximum == 0 ? this.deadline > now : this.charges == 0)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.maximum > 0)
                        
                                    {
                                    this.charges= this.charges -1 | 0;
    

                                    }
                                

                        if(this.interval > 0 && this.deadline == 0)
                        
                                    {
                                    this.deadline= jr$ladd(now, this.interval);
    

                                    }
                                
this.triggered= true;
    
}


}
    public static readonly EMPTY: GDAbilityBar = new GDAbilityBar();

    private readonly slots: ArrayList<Slot> = new ArrayList();

    private readonly icons: ArrayList<string> = new ArrayList();

    private startX: number= 0;

    private startY: number= 0;

    private stepX: number= 0;

    private stepY: number= 0;

    private size: number= 0;

    private width: number= 0;

    private height: number= 0;

    private stride: number= 0;

    private pixels: number[] = [];

    private useKeys: boolean= false;

    private time: number= 0;

    public constructor(...args: any[]) {
        super();if(args.length === 0) {
            
            this.constructor$GDAbilityBar$0();
            
        }
        else if(args.length === 10) {
            
            this.constructor$GDAbilityBar$1(args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9]);
            
        }
        
    }
    
    private constructor$GDAbilityBar$0(): void {
        
    }
    
    private constructor$GDAbilityBar$1(atlas: string, names: string, width: number, height: number, x: number, y: number, size: number, spacing: number, vertical: boolean, keys: boolean): void {
        this.width= width;
    
this.height= height;
    
this.startX= x;
    
this.startY= y;
    
this.size= size;
    
this.stepX= (vertical ? 0 : (size +spacing | 0));
    
this.stepY= (vertical ? (size +spacing | 0) : 0);
    
this.useKeys= keys;
    

                        for (const icon of jr$split(names, ","))
        {
this.icons.add(icon);
    
}


    let image: Image = GDWorldImage.load(atlas)!;;
    
this.stride= image.getWidth();
    
this.pixels= new Array(jr$imul(this.stride, image.getHeight())).fill(0);
    
image.getRGB(this.pixels, 0, this.stride, 0, 0, this.stride, image.getHeight());
    

    }
    
    slot(id: string): Slot{

                        for (const slot of this.slots)
        {

                        if((slot.id === id))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return slot;
    

                                    }
                                
}




                            throw new IllegalArgumentException("Unknown ability " +id);
                    
}


    public add(id: string, name: string, icon: string, key: string, seconds: number, maximum: number){

                        if(this == GDAbilityBar.EMPTY)
                        
                                    {
                                    


                            throw new IllegalStateException("Uninitialized ability bar");
                    

                                    }
                                

    let found: boolean = false;;
    

                        for (const existing of this.slots)
        {

                        if((existing.id === id))
                        
                                    {
                                    found= true;
    
break;

                    

                                    }
                                
}


    let slot = (found ? this.slot(id) : new GDAbilityBar.Slot());;
    
slot.id= id;
    
slot.name= name;
    
slot.key= key;
    
slot.icon= this.icons.indexOf(icon);
    

                        if(slot.icon < 0)
                        
                                    {
                                    


                            throw new IllegalArgumentException("Missing ability icon " +icon);
                    

                                    }
                                
slot.interval= jr$lmax(0, jr$d2l(Math.round(seconds *1000)));
    
slot.maximum= Math.max(0, maximum);
    
slot.reset();
    

                        if(!found)
                        
                                    {
                                    this.slots.add(slot);
    

                                    }
                                
}


    public reset(){

                        for (const item of this.slots)
        {
item.reset();
    
}

}


    public lock(id: string, locked: boolean){
this.slot(id)!.locked= locked;
    
}


    public highlight(id: string, active: boolean){
this.slot(id)!.highlighted= active;
    
}


    public triggered(id: string): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.slot(id)!.triggered;
    
}


    public locked(id: string): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.slot(id)!.locked;
    
}


    public charges(id: string): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.slot(id)!.charges;
    
}


    public count(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.slots.length;;
    
}


    public key(index: number): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.slots.get(index)!.key;
    
}


    public keys(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.useKeys;
    
}


    public remaining(id: string): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$lmax(0, jr$lsub(this.slot(id)!.deadline, this.time));
    
}


    public begin(now: number){
this.time= now;
    

                        for (const item of this.slots)
        {
item.advance(now);
    
}

}


    public input(index: number, held: boolean, pressed: boolean){

    let slot = this.slots.get(index)!;;
    

                        if(pressed || (held &&  !slot.held))
                        
                                    {
                                    slot.trigger(this.time);
    

                                    }
                                
slot.held= held;
    
}


    at(x: number, y: number): number{




                        for (
    let index: number = 0;index < this.slots.length; index++)
        {

    let dx: number = x -this.startX -jr$imul(index, this.stepX) | 0;;
    

    let dy: number = y -this.startY -jr$imul(index, this.stepY) | 0;;
    

                        if(dx >= 0 && dx < this.size && dy >= 0 && dy < this.size)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return index;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return  -1;
    
}


    public click(x1: number, y1: number, x2: number, y2: number){

    let index: number = this.at(x1, y1)!;;
    

                        if(index >= 0 && index == this.at(x2, y2))
                        
                                    {
                                    this.slots.get(index)!.trigger(this.time);
    

                                    }
                                
}


    draw(graphics: Graphics, index: number, x: number, y: number, rows: number){

    let start: number = this.size -rows | 0;;
    

                        if(rows > 0)
                        
                                    {
                                    
    let offset: number = jr$imul((this.height +jr$imul((index /4 | 0), this.size) +start), this.stride) +index % 4 *this.size | 0;;
    
graphics.drawRGB(this.pixels, offset, this.stride, x, (y +start | 0), this.size, rows, true);
    

                                    }
                                
}


    label(graphics: Graphics, value: string, kind: number, x: number, y: number){

    let first: number = this.height +jr$imul(this.size, (((this.icons.length +6 | 0) /4 | 0))) | 0;;
    




                        for (
    let i: number = 0;i < value.length; i++)
        {

    let glyph: number = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ".indexOf((value[i]).toUpperCase())!;;
    

                        if(glyph < 0)
                        
                                    {
                                    

                        continue

                                    }
                                

    let offset: number = jr$imul((first +(kind +(glyph /10 | 0)) *30), this.stride) +glyph % 10 *28 | 0;;
    
graphics.drawRGB(this.pixels, offset, this.stride, (x +i *16 | 0), y, 28, 30, true);
    
}

}


    public paint(graphics: Graphics, x: number, y: number){
graphics.drawRGB(this.pixels, 0, this.stride, x, y, this.width, this.height, true);
    




                        for (
    let index: number = 0;index < this.slots.length; index++)
        {

    let slot = this.slots.get(index)!;;
    

    let left: number = x +this.startX +jr$imul(index, this.stepX) | 0;;
    

    let top: number = y +this.startY +jr$imul(index, this.stepY) | 0;;
    
this.draw(graphics, slot.icon, left, top, this.size);
    

                        if(slot.highlighted)
                        
                                    {
                                    this.draw(graphics, (this.icons.length +1 | 0), left, top, this.size);
    

                                    }
                                

                        if(slot.locked)
                        
                                    {
                                    this.draw(graphics, this.icons.length, left, top, this.size);
    

                                    }
                                

    let remaining: number = jr$lmax(0, jr$lsub(slot.deadline, this.time));;
    

                        if(remaining > 0 && slot.interval > 0)
                        
                                    {
                                    this.draw(graphics, (this.icons.length +2 | 0), left, top, jr$l2i(jr$lmin(this.size, jr$ldiv(jr$lmul(remaining, this.size), slot.interval))));
    
this.label(graphics, (jr$ldiv((jr$ladd(remaining, 999)), 1000)).toString(), 5, (left +(this.size /2 | 0) -14 | 0), (top +(this.size /2 | 0) -12 | 0));
    

                                    }
                                

                        if(this.useKeys)
                        
                                    {
                                    this.label(graphics, slot.key, 0, left, (top -3 | 0));
    

                                    }
                                

                        if(slot.maximum > 0)
                        
                                    {
                                    this.label(graphics, slot.charges.toString(), 4, (left +this.size -29 | 0), (top +this.size -31 | 0));
    

                                    }
                                
}

}


}

