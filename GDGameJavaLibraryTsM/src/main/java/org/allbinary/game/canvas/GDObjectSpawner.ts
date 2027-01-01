
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
import { GDExtensionObjectList } from './GDExtensionObjectList.js';
//sameFolderImports - not GWT import - same folder const GDExtensionObjectList

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$long(a: any): any { const b = (globalThis as any).BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lsub(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a - b; if (jr$safe(c)) return c; } return jr$long(jr$big(a) - jr$big(b)); }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
// Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 
export class GDObjectSpawner
            extends Object
         {
        

    private readonly children: ArrayList<GDGameLayer> = new ArrayList();

    private maximum: number= 0;

    private offsetX: number= 0;

    private offsetY: number= 0;

    private last: number= 0;

    private full: boolean= false;

    private unlimited: boolean= false;

    capacity_: number= 0;

    period_: number= 0.0;

    spawned: boolean= false;

    public configure(period: number, capacity: number, maximum: number, offsetX: number, offsetY: number, unlimited: boolean){
this.period_= period;
    
this.capacity_= capacity;
    
this.maximum= maximum;
    
this.offsetX= offsetX;
    
this.offsetY= offsetY;
    
this.unlimited= unlimited;
    
}


    public capacity(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.capacity_;
    
}


    public period(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.period_;
    
}


    public active(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.children.length;;
    
}


                //@Throws(Exception.constructor)
            
    spawn(state: GDInstructionState, owner: GDGameLayer, target: GDExtensionObjectList){
this.spawned= false;
    

    let now: number = state.sceneTime()!;;
    




                        for (
    let i: number = this.children.length -1 | 0;i >= 0; i--)
        {

    let child: GDGameLayer = this.children.get(i)!;;
    

                        if(child.isDestroyed() ||  !target.instances.contains(child))
                        
                                    {
                                    this.children.removeByIndex(i);
    

                                    }
                                
}


                        if(this.maximum > 0 && this.children.length >= this.maximum)
                        
                                    {
                                    this.full= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.full || now < this.last)
                        
                                    {
                                    this.last= now;
    
this.full= false;
    

                                    }
                                

                        if((!this.unlimited && this.capacity_ <= 0) || jr$lsub(now, this.last) <= 1000 *this.period_)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let child: GDGameLayer = target.create(state, (owner.gdObject!.BoundingBoxCenterX() +this.offsetX | 0), (owner.gdObject!.BoundingBoxCenterY() +this.offsetY | 0), owner.gdObject!.gdLayerName)!;;
    
child.linkedGDGameLayerList!.add(owner);
    
owner.linkedGDGameLayerList!.add(child);
    
this.children.add(child);
    

                        if(!this.unlimited)
                        
                                    {
                                    this.capacity_= this.capacity_ -1 | 0;
    

                                    }
                                
this.last= now;
    
this.spawned= true;
    
}


}

