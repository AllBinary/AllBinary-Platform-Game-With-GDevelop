
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            //import { NumberFormatException } from '../../../../java/lang/NumberFormatException.js';
            const NumberFormatException = (globalThis.java?.lang?.NumberFormatException ?? class {}) as typeof globalThis.java.lang.NumberFormatException;
        
            import { Math } from '../../../../java/lang/Math.js';
        
            import { Integer } from '../../../../java/lang/Integer.js';
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //import { Output } from './Output.js';
//sameFolderImports - not GWT import - same folder const Output

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$lmax(a: any, b: any): any { return a >= b ? a : b; }
function jr$long(a: any): any { const b = (globalThis as any).BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lsub(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a - b; if (jr$safe(c)) return c; } return jr$long(jr$big(a) - jr$big(b)); }
function jr$regex(a: string, flags: string, isWhole?: boolean): RegExp { const m = /^\(\?([ims]+)\)/.exec(a); const b = m ? a.substring(m[0]!.length) : a; return new RegExp(isWhole ? '^(?:' + b + ')$' : b, flags + (m ? m[1] : '')); }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$split(a: any, b: string, limit: number = 0): string[] { const c = jr$regex(b, 'g'); const d: string[] = []; let start = 0; let m; while ((limit <= 0 || d.length < limit - 1) && (m = c.exec(a)) !== null) { if (m[0]!.length === 0) { c.lastIndex++; if (m.index === 0 || m.index >= a.length) continue; } d.push(a.substring(start, m.index)); start = m.index + m[0]!.length; } if (d.length === 0) return [a]; d.push(a.substring(start)); if (limit === 0) while (d.length > 0 && d[d.length - 1] === '') d.pop(); return d; }
// A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 
export class GDDeviceVibration
            extends Object
         {
        

//inner= member=true isStatic=static
static Output = class Output
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    public vibrate(milliseconds: number){
}


}
    public static output = new GDDeviceVibration.Output();

    private static platformInstalled: boolean= false;

    public static installPlatform(output: Output){
GDDeviceVibration.output= output;
    
GDDeviceVibration.platformInstalled= true;
    
}


    public static installDisplay(output: Output){

                        if(!GDDeviceVibration.platformInstalled)
                        
                                    {
                                    GDDeviceVibration.output= output;
    

                                    }
                                
}


    private static readonly EMPTY: number[] = [];

    private pattern: number[] = GDDeviceVibration.EMPTY;

    private index: number= 0;

    private remaining: number= 0;

    private pulseCount_: number= 0;

    private lastPulse_: number= 0;

    public pulseCount(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.pulseCount_;
    
}


    public lastPulse(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.lastPulse_;
    
}


    public active(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.index < this.pattern.length;
    
}


    public stop(){

                        if(this.active())
                        
                                    {
                                    GDDeviceVibration.output.vibrate(0);
    

                                    }
                                
this.pattern= GDDeviceVibration.EMPTY;
    
this.index= 0;
    
this.remaining= 0;
    
}


    public start(duration: number){
this.stop();
    

                        if(duration > 0)
                        
                                    {
                                    this.play([duration]);
    

                                    }
                                
}


    public startPattern(text: string){

    let parts: string[] = jr$split(text, ",",  -1)!;;
    

    let values: number[] = new Array(parts.length).fill(0);;
    




                        for (
    let i: number = 0;i < parts.length; i++)
        {

 try { values[i]= Math.max(0, Integer.parseInt(parts[i]!.trim()));
    
 }
 catch (caught: any) {
 if (caught instanceof NumberFormatException || caught?.name === 'java.lang.NumberFormatException') {
  const invalid = caught;
  



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

 }
  else { throw caught; } }
 
}

this.stop();
    
this.play(values);
    
}


    play(values: number[]){
this.pattern= values;
    
this.remaining= values[0]!;
    
this.advance$overload2(0, true);
    
}

advance(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[0] === 'number' && typeof args[1] === 'boolean') return this.advance$overload2(args[0], args[1]);
   
    if (args.length === 1 && typeof args[0] === 'number') return this.advance$overload1(args[0]);
   
   throw new TypeError('No matching overload: advance'); }
  
    public advance$overload1(elapsed: number){

                        if(elapsed > 0)
                        
                                    {
                                    this.advance$overload2(elapsed, false);
    

                                    }
                                
}


    advance$overload2(elapsed: number, starting: boolean){

                        if(!this.active())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let previous: number = this.index;;
    

    let delta: number = jr$lmax(0, elapsed);;
    

        while(this.active() && delta >= this.remaining)
        {
delta= jr$lsub(delta, this.remaining);
    
this.index= this.index +1 | 0;
    

                        if(this.active())
                        
                                    {
                                    this.remaining= this.pattern[this.index]!;
    

                                    }
                                
}


                        if(!this.active())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.remaining= this.remaining -jr$l2i(delta) | 0;
    

                        if((this.index&1) == 0 && (previous != this.index || starting))
                        
                                    {
                                    this.pulseCount_= this.pulseCount_ +1 | 0;
    
this.lastPulse_= this.pattern[this.index]!;
    
GDDeviceVibration.output.vibrate(this.remaining);
    

                                    }
                                
}


}

