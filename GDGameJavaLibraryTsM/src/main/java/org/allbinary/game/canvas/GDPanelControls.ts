
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
            //import { Double } from '../../../../java/lang/Double.js';
            const Double = (globalThis.java?.lang?.Double ?? class {}) as typeof globalThis.java.lang.Double;
        
import { WeakHashMap } from '../../../../java/util/WeakHashMap.js';
//not GWT import const WeakHashMap

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
type BasicArrayList<T = any, U = any> = typeof BasicArrayList extends abstract new (...args: any[]) => infer Instance ? Instance : typeof BasicArrayList;

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //import { Range } from './Range.js';
//sameFolderImports - not GWT import - same folder const Range
import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$null(): never { throw new TypeError('null'); }
function jr$num(a: any): any { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.doubleValue ? a.doubleValue() : a.longValue ? a.longValue() : a.valueOf(); }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
// Translate panel slider limits and steps to the native 0..100 thumb position. 
export class GDPanelControls
            extends Object
         {
        

//inner= member=true isStatic=static
static Range = class Range
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    readonly min: number;

    readonly max: number;

    readonly step: number;

    value: number= 0.0;

    percent: number= 0;

 constructor (min: number, max: number, step: number){

            super();
        this.min= min;
    
this.max= max;
    
this.step= step;
    
}


    assign(layer: GDGameLayer, input: number){

    let normalized: number = (this.step > 0 ? this.min +Number(jr$d2l(Math.round((input -this.min) /this.step))) *this.step : input);;
    
this.value= Math.max(this.min, Math.min(this.max, normalized));
    
this.percent= (this.max > this.min ? jr$l2i(jr$d2l(Math.round((this.value -this.min) *100 /(this.max -this.min)))) : 0);
    
layer.setValue(this.percent);
    
}


}
    private readonly values: WeakHashMap<GDGameLayer, Range> = new WeakHashMap();

    private readonly pending: WeakHashMap<GDGameLayer, Double> = new WeakHashMap();

    public update(state: GDInstructionState, sliders: BasicArrayList, min: number, max: number, step: number, initial: number){




                        for (
    let i: number = 0;i < sliders.size(); i++)
        {

    let slider: GDGameLayer = sliders.get(i) as GDGameLayer;;
    

                        if(!this.values.containsKey(slider))
                        
                                    {
                                    
    let range = new GDPanelControls.Range(min, max, step);;
    
this.values.put(slider, range);
    
range.assign(slider, (this.pending.containsKey(slider) ? jr$num(this.pending.remove(slider)) : initial));
    

                                    }
                                

    let range = this.values.get(slider)!;;
    

                        if(!state.enabled(slider, "PanelSpriteSlider"))
                        
                                    {
                                    
                        if(slider.Value() != range.percent)
                        
                                    {
                                    slider.setValue(range.percent);
    

                                    }
                                


                        continue

                                    }
                                

                        if(state.pressing(slider))
                        
                                    {
                                    
    let x: number = state.pressingX(slider)!;;
    

    let width: number = Math.max(1, (slider.getX2() -slider.getXP() | 0))!;;
    
range.assign(slider, min +(max -min) *(x -slider.getXP() | 0) /width);
    

                                    }
                                
                             else 
                        if(slider.Value() != range.percent)
                        
                                    {
                                    range.assign(slider, min +(max -min) *slider.Value() /100.0);
    

                                    }
                                
}

}


    set(layer: GDGameLayer, value: number){

                        if(this.values.containsKey(layer))
                        
                                    {
                                    this.values.get(layer)!.assign(layer, value);
    

                                    }
                                
                        else {
                            this.pending.put(layer, value);
    

                        }
                            
}


    get(layer: GDGameLayer): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.values.containsKey(layer) ? this.values.get(layer)!.value : layer.Value());
    
}


    reset(){
this.values.clear();
    
this.pending.clear();
    
}


}

