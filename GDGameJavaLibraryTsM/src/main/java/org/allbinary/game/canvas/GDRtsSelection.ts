
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { HashSet } from '../../../../java/util/HashSet.js';
//not GWT import const HashSet

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

import { GDObject } from '../../../../org/allbinary/game/layout/GDObject.js';
//not GWT import const GDObject

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
// Tracks the drag preview independently of the committed selection. 
export class GDRtsSelection
            extends Object
         {
        

    private readonly selected: HashSet<GDGameLayer> = new HashSet();

    private readonly preview: HashSet<GDGameLayer> = new HashSet();

    private startX: number= 0;

    private startY: number= 0;

    private dragging: boolean= false;

    private additive: boolean= false;

    private subtractive: boolean= false;

    reset(){
this.selected.clear();
    
this.preview.clear();
    
this.dragging= false;
    
}


    contains(unit: GDGameLayer, pending: boolean): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (pending ? this.preview : this.selected).contains(unit);;
    
}


                //@Throws(Exception.constructor)
            
    update(state: GDInstructionState, units: ArrayList<GDGameLayer>, painter: GDGameLayer, x: number, y: number, button: string, add: string, subtract: string, color: number){
painter.control()!.beginFrame();
    

    let pressed: boolean = state.pointerDown$overload1(button)!;;
    

                        if(pressed &&  !this.dragging)
                        
                                    {
                                    this.dragging= true;
    
this.startX= x;
    
this.startY= y;
    
this.additive= state.held(add);
    
this.subtractive= state.held(subtract);
    

                        if(!this.additive &&  !this.subtractive)
                        
                                    {
                                    this.selected.clear();
    

                                    }
                                

                                    }
                                

                        if(!this.dragging)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let left: number = Math.min(this.startX, x)!;;
    

    let right: number = Math.max(this.startX, x)!;;
    

    let top: number = Math.min(this.startY, y)!;;
    

    let bottom: number = Math.max(this.startY, y)!;;
    

    let box: boolean = left != right && top != bottom;;
    

                        if(pressed && box)
                        
                                    {
                                    painter.control()!.rectangle(left, top, right, bottom, color);
    

                                    }
                                
this.preview.clear();
    

                        for (const unit of units)
        {

                        if(unit.isDestroyed())
                        
                                    {
                                    this.selected.remove(unit);
    


                        continue

                                    }
                                

    let anyType: GDObject = unit.gdObject;;
    

    let centerX: number = anyType!.CenterX() -unit.spriteOriginX() | 0;;
    

    let centerY: number = anyType!.CenterY() -unit.spriteOriginY() | 0;;
    

    let contains: boolean = (box ? centerX >= left && centerX <= right && centerY >= top && centerY <= bottom : unit.pathContains(x, y));;
    

                        if(contains)
                        
                                    {
                                    this.preview.add(unit);
    

                                    }
                                
}


                        if(!pressed)
                        
                                    {
                                    
                        if(this.subtractive)
                        
                                    {
                                    this.selected.removeAll(this.preview);
    

                                    }
                                
                        else {
                            this.selected.addAll(this.preview);
    

                        }
                            
this.preview.clear();
    
this.dragging= false;
    

                                    }
                                
}


}

