
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

import { GDObject } from '../../../../org/allbinary/game/layout/GDObject.js';
//not GWT import const GDObject

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDPhysicsWorld } from './GDPhysicsWorld.js';
//sameFolderImports - not GWT import - same folder const GDPhysicsWorld
import { GDInstruction } from './GDInstruction.js';
//sameFolderImports - not GWT import - same folder const GDInstruction

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
const jr$fround = globalThis.Math.fround;
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
// Native implementation of the supplied Absorbus event functions. 
export class GDAbsorbus
            extends Object
         {
        

    private static readonly REFERENCE_DIAMETER: number = 124;

    static selected(candidates: ArrayList<GDGameLayer>, picked: GDGameLayer[], slot: number, newest: boolean): GDGameLayer{

                        if(slot >= 0 && slot < picked.length && candidates.contains(picked[slot]!))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return picked[slot]!;
    

                                    }
                                

                        for (const candidate of picked)
        {

                        if(candidate != 
                                    null
                                 && candidates.contains(candidate))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return candidate;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return candidates.get((newest ? (candidates.length -1 | 0) : 0));;
    
}


                //@Throws(Exception.constructor)
            
    static execute(data: GDInstruction, action: string, picked: GDGameLayer[], sourceSlot: number, targetSlot: number): boolean{

    let place: boolean = (action === "Absorbus::PlaceImage")!;;
    

    let remove: boolean = (action === "Absorbus::RemoveWithImage")!;;
    

    let sources: ArrayList<GDGameLayer> = new ArrayList();;
    

    let targets: ArrayList<GDGameLayer> = new ArrayList();;
    
data.collect(data.p(1), sources);
    
data.collect(data.p((place || remove ? 2 : 3)), targets);
    

                        if(sources.isEmpty() || targets.isEmpty())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

    let first: GDGameLayer = GDAbsorbus.selected(sources, picked, sourceSlot, place)!;;
    

                        if(first.isDestroyed())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

                        if(remove)
                        
                                    {
                                    
    let attached: boolean = false;;
    

                        for (const image of targets)
        {

                        if(!image.isDestroyed() && data.state.attached(image, first))
                        
                                    {
                                    image.setDestroyed(true);
    
attached= true;
    

                                    }
                                
}


                        if(attached)
                        
                                    {
                                    first.setDestroyed(true);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return attached;
    

                                    }
                                

    let second: GDGameLayer = GDAbsorbus.selected(targets, picked, targetSlot, place)!;;
    

                        if(second == first || second.isDestroyed())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

                        if(place)
                        
                                    {
                                    
    let scale: number = jr$fround(jr$fround(first.gdObject!.width) /GDAbsorbus.REFERENCE_DIAMETER);;
    
second.gdObject!.scaleX= scale;
    
second.gdObject!.scaleY= scale;
    
second.setScalable();
    
GDAbsorbus.center(second, first.gdObject!.CenterX(), first.gdObject!.CenterY());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                

    let physics: GDPhysicsWorld = data.state.physics()!;;
    

                        if(!physics.ready())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

    let dx: number = second.gdObject!.CenterX() -first.gdObject!.CenterX() | 0;;
    

    let dy: number = second.gdObject!.CenterY() -first.gdObject!.CenterY() | 0;;
    

    let vx: number = physics.velocity$overload1(first, true)!;;
    

    let vy: number = physics.velocity$overload1(first, false)!;;
    

    let otherX: number = physics.velocity$overload1(second, true)!;;
    

    let otherY: number = physics.velocity$overload1(second, false)!;;
    

                        if((action === "Absorbus::AreGoingNearer"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return dx *(vx -otherX) +dy *(vy -otherY) > 0;
    

                                    }
                                

    let diameter: number = first.gdObject!.width;;
    

    let other: number = second.gdObject!.width;;
    

    let reduced: number = Math.max(0, 2 *Math.hypot(dx, dy) -diameter)!;;
    

                        if(reduced >= other || diameter <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

    let original: number = diameter *diameter;;
    

    let transferred: number = other *other -reduced *reduced;;
    

    let total: number = original +transferred;;
    
GDAbsorbus.resize(physics, first, jr$l2i(jr$d2l(Math.round(Math.sqrt(total)))));
    
GDAbsorbus.resize(physics, second, jr$l2i(jr$d2l(Math.round(reduced))));
    
physics.velocity$overload2(first, (vx *original +otherX *transferred) /total, (vy *original +otherY *transferred) /total);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


                //@Throws(Exception.constructor)
            
    static center(layer: GDGameLayer, x: number, y: number){
layer.setPosition((layer.getXP() +x -layer.gdObject!.CenterX() | 0), (layer.getYP() +y -layer.gdObject!.CenterY() | 0), layer.getZP());
    
layer.updateGDObject(0);
    
}


                //@Throws(Exception.constructor)
            
    static resize(physics: GDPhysicsWorld, layer: GDGameLayer, size: number){

    let anyType: GDObject = layer.gdObject;;
    

    let x: number = anyType!.CenterX()!;;
    

    let y: number = anyType!.CenterY()!;;
    
anyType!.scaleX= jr$fround(anyType!.scaleX *jr$fround(jr$fround(size) /jr$fround(Math.max(1, anyType!.width))));
    
anyType!.scaleY= jr$fround(anyType!.scaleY *jr$fround(jr$fround(size) /jr$fround(Math.max(1, anyType!.height))));
    
anyType!.updateSize(size, size);
    
layer.updateSize();
    
layer.setScalable();
    
GDAbsorbus.center(layer, x, y);
    
physics.resizeCircle(layer, size);
    
}


private constructor (){

            super();
        }


}

