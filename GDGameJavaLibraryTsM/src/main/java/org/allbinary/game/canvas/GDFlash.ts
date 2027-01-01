
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

import { BasicColor } from '../../../../org/allbinary/graphics/color/BasicColor.js';
//not GWT import const BasicColor

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
const jr$fround = globalThis.Math.fround;
function jr$ladd(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a + b; if (jr$safe(c)) return c; } return jr$long(jr$big(a) + jr$big(b)); }
function jr$lmax(a: any, b: any): any { return a >= b ? a : b; }
function jr$long(a: any): any { const b = (globalThis as any).BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
// One running flash per behavior and object, advanced in layer time. 
export class GDFlash
            extends Object
         {
        

    private readonly kind: string;

    private halfPeriod: number= 0.0;

    private elapsed: number= 0;

    private duration: number= 0;

    private running_: boolean= false;

    private original: boolean= false;

    private opacity: number= 0.0;

    private target: number= 0.0;

    private color: BasicColor;

    private tint: BasicColor;

    private effect: string = "";

 constructor (kind: string, period: number){

            super();
        this.kind= kind;
    
this.halfPeriod= period;
    
}


    running(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.running_;
    
}

period(...args: any[]): any {
   
   
    if (args.length === 1 && typeof args[0] === 'number') return this.period$overload2(args[0]);
   
    if (args.length === 0) return this.period$overload1();
   
   throw new TypeError('No matching overload: period'); }
  
    period$overload1(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.halfPeriod;
    
}


    period$overload2(seconds: number){
this.halfPeriod= Math.max(0.001, seconds);
    
}


                //@Throws(Exception.constructor)
            
    start(layer: GDGameLayer, state: GDInstructionState, seconds: number, tint: BasicColor, target: number, effect: string){

                        if(this.running_ &&  !(this.effect === effect))
                        
                                    {
                                    this.stop(layer, state);
    

                                    }
                                

                        if(!this.running_)
                        
                                    {
                                    this.color= layer.gdObject!.basicColor;
    
this.opacity= layer.gdObject!.opacity;
    
this.original= ((this.kind === "FlashEffect") ? ('true' === String(state.effects(layer)!.getOrDefault(effect, "false")).toLowerCase()) : layer.isVisible());
    
this.running_= true;
    
this.elapsed= 0;
    

                                    }
                                
this.tint= tint;
    
this.effect= effect;
    
this.target= Math.max(0, Math.min(255, target));
    
this.duration= (seconds > 0 ? jr$ladd(this.elapsed, jr$lmax(1, jr$d2l(Math.round(seconds *1000)))) : 0);
    
this.step(layer, state, 0);
    
}


                //@Throws(Exception.constructor)
            
    stop(layer: GDGameLayer, state: GDInstructionState){

                        if(this.running_)
                        
                                    {
                                    this.running_= false;
    
this.apply(layer, state, false, 0);
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    step(layer: GDGameLayer, state: GDInstructionState, delta: number){

                        if(!this.running_)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.elapsed= jr$ladd(this.elapsed, delta);
    

                        if(this.duration > 0 && this.elapsed >= this.duration)
                        
                                    {
                                    this.stop(layer, state);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let phase: number = Number(this.elapsed) /Math.max(1.0, 1000 *this.halfPeriod) % 2;;
    

    let t: number = (phase <= 1 ? phase : 2 -phase);;
    

    let ease: number = (t < 0.5 ? 4 *t *t *t : 1 -4 *(1 -t) *(1 -t) *(1 -t));;
    
this.apply(layer, state, phase < 1, ease);
    
}


                //@Throws(Exception.constructor)
            
    apply(layer: GDGameLayer, state: GDInstructionState, on: boolean, ease: number){



        switch (this.kind) {
            case "Flash": {layer.setVisible(on != this.original);
    
break;

                    
}
case "FlashColor": {layer.gdObject!.basicColor= (on ? this.tint : this.color);
    
layer.setBasicColor(layer.gdObject!.basicColor);
    
break;

                    
}
case "FlashOpacity": {layer.gdObject!.opacity= jr$fround(this.opacity +(this.target -this.opacity) *ease);
    
layer.updateGDObject(0);
    
break;

                    
}
case "FlashEffect": {state.effects(layer)!.put(this.effect, String(on != this.original));
    
break;

                    
}

        }       
        
    
}


}

