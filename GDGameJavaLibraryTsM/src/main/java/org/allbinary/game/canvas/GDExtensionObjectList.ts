
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

import { GDGameLayerFactory } from '../../../../org/allbinary/game/layer/GDGameLayerFactory.js';
//not GWT import const GDGameLayerFactory

import { GDWorldImage } from '../../../../org/allbinary/game/layer/GDWorldImage.js';
//not GWT import const GDWorldImage

import { GDConditionWithGroupActions } from '../../../../org/allbinary/game/layer/special/GDConditionWithGroupActions.js';
//not GWT import const GDConditionWithGroupActions

import { GDObject } from '../../../../org/allbinary/game/layout/GDObject.js';
//not GWT import const GDObject

import { GDObjectFactory } from '../../../../org/allbinary/game/layout/GDObjectFactory.js';
//not GWT import const GDObjectFactory

//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
type BasicArrayList<T = any, U = any> = typeof BasicArrayList extends abstract new (...args: any[]) => infer Instance ? Instance : typeof BasicArrayList;

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState

function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
// Creation bindings for an object-list parameter, including when the live list is empty. 
export class GDExtensionObjectList
            extends Object
         {
        

    private readonly layout: number;

    private readonly name: string;

    private readonly objects: GDObjectFactory;

    private readonly layers: GDGameLayerFactory;

    private readonly width: number;

    private readonly height: number;

    private readonly scale: number;

    readonly instances: BasicArrayList;

    private sequence: number= 0;

public constructor (layout: number, name: string, objects: Object, layers: Object, instances: Object, width: number, height: number, scale: number){

            super();
        this.layout= layout;
    
this.name= name;
    
this.objects= objects;
    
this.layers= layers;
    
this.instances= instances;
    
this.width= width;
    
this.height= height;
    
this.scale= scale;
    
this.sequence= instances.size();
    
}


                //@Throws(Exception.constructor)
            
    createGrid(state: GDInstructionState, rows: number, columns: number, x: number, y: number, rowSpacing: number, columnSpacing: number, batch: string, layer: string, depth: number){

    let stepX: number = this.width +columnSpacing;;
    

    let stepY: number = this.height +rowSpacing;;
    

    let creation: number = 0;;
    




                        for (
    let row: number = 0;row < rows; row++)
        {




                        for (
    let column: number = 0;column < columns; column++)
        {

    let item: GDGameLayer = this.create(state, jr$d2i(x +column *stepX), jr$d2i(y +row *stepY), layer)!;;
    
state.variables.set(item.gdObject, "RowID", (row +1 | 0));
    
state.variables.set(item.gdObject, "ColumnID", (column +1 | 0));
    
state.variables.set(item.gdObject, "CreationID", (creation= creation +1 | 0));
    
state.variables.set(item.gdObject, "BatchID", batch);
    

                        if(depth != 0)
                        
                                    {
                                    item.gdObject!.zOrder= item.gdObject!.placementDepthBase +depth | 0;
    
item.moveDXYZ(0, 0, (item.gdObject!.zOrder -item.getZP() | 0));
    
state.updateDepth(item);
    

                                    }
                                
}

}

}


                //@Throws(Exception.constructor)
            
    fill(state: GDInstructionState, target: GDObject, rowSpacing: number, columnSpacing: number, layer: string, depth: number){

    let stepX: number = this.width +columnSpacing;;
    

    let stepY: number = this.height +rowSpacing;;
    

                        if(stepX <= 0 || stepY <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let columns: number = jr$d2i(Math.floor(target.width /stepX));;
    

    let rows: number = jr$d2i(Math.floor(target.height /stepY));;
    




                        for (
    let row: number = 0;row < rows; row++)
        {




                        for (
    let column: number = 0;column < columns; column++)
        {

    let item: GDGameLayer = this.create(state, (target.X() +jr$d2i(column *stepX) | 0), (target.Y() +jr$d2i(row *stepY) | 0), layer)!;;
    
item.gdObject!.zOrder= item.gdObject!.placementDepthBase +depth | 0;
    
item.moveDXYZ(0, 0, (item.gdObject!.zOrder -item.getZP() | 0));
    
state.updateDepth(item);
    
}

}

}


                //@Throws(Exception.constructor)
            
    public create(state: GDInstructionState, x: number, y: number, layer: string): GDGameLayer{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.createSized(state, x, y, layer, this.width, this.height, GDObject.NO_SHARED_FRAME);;
    
}


                //@Throws(Exception.constructor)
            
    createSized(state: GDInstructionState, x: number, y: number, layer: string, width: number, height: number, frame: GDWorldImage[]): GDGameLayer{

    let anyType: GDObject = this.objects.get(width, height, this.name)!;;
    
anyType!.sharedFrame= frame;
    
anyType!.set$overload2("", x, y, state.creationDepth(layer));
    
anyType!.gdLayerName= layer;
    
anyType!.placementDepthBase= state.layerDepthOffset(layer);
    

    let instance: GDGameLayer = this.layers.create(this.layout, this.name +"_extension_" +((this.sequence= this.sequence +1 | 0) - 1 | 0), anyType, this.scale, this.scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)!;;
    
instance.setAllBinaryGameLayerManager(state.layerManager);
    
instance.updateGDObject(0);
    
this.instances.add(instance);
    
state.layerManager!.insert(instance);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return instance;
    
}


}

