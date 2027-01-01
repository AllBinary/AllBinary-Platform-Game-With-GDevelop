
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
        import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
// State for the RoomBasedCameraMovement extension in one scene. 
export class GDRoomCamera
            extends Object
         {
        

    static target(position: number, start: number, size: number, view: number, margin: number): number{

                        if(size +2 *margin <= view)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return start +size *0.5;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.max(start -margin +view *0.5, Math.min(position, (start +size | 0) +margin -view *0.5));;
    
}


    private readonly active: ArrayList<GDGameLayer> = new ArrayList();

    private centerX: number= 0.0;

    private centerY: number= 0.0;

    changed: boolean= false;

    moving: boolean= false;

    zooming: boolean= false;

    reset(){
this.active.clear();
    
this.changed= false;
    
this.moving= false;
    
this.zooming= false;
    
}


                //@Throws(Exception.constructor)
            
    follow(state: GDInstructionState, rooms: ArrayList<GDGameLayer>, trigger: GDObject, camera: string, speed: number, maxZoom: number, minZoom: number, margin: number, width: number, height: number){
this.changed= false;
    
this.moving= false;
    
this.zooming= false;
    

    let x: number = trigger.CenterX()!;;
    

    let y: number = trigger.CenterY()!;;
    

                        for (const layer of rooms)
        {

    let room: GDObject = layer.gdObject;;
    

                        if(layer.isDestroyed() || x < room.X() || x >= (room.X() +room.width | 0) || y < room.Y() || y >= (room.Y() +room.height | 0))
                        
                                    {
                                    

                        continue

                                    }
                                

                        if(this.active.isEmpty())
                        
                                    {
                                    this.centerX= state.cameraLeft(camera) +width *0.5;
    
this.centerY= state.cameraTop(camera) +height *0.5;
    

                                    }
                                
                             else 
                        if(this.active.get(0) != layer)
                        
                                    {
                                    this.changed= true;
    

                                    }
                                
this.active.clear();
    
this.active.add(layer);
    

    let goalX: number = GDRoomCamera.target(x, room.X(), room.width, width, margin)!;;
    

    let goalY: number = GDRoomCamera.target(y, room.Y(), room.height, height, margin)!;;
    

    let fit: number = Math.min(width /(room.width +2 *margin), height /(room.height +2 *margin))!;;
    

    let goalZoom: number = Math.max(minZoom, Math.min((maxZoom > 0 ? maxZoom : 1), fit))!;;
    

    let ratio: number = (speed > 0 ? speed : 0.1);;
    

    let zoom: number = state.cameraZoom(camera)!;;
    

    let nextZoom: number = Math.ceil((zoom +(goalZoom -zoom) *ratio) *1000) /1000;;
    

    let nextX: number = Math.ceil((this.centerX +(goalX -this.centerX) *ratio) *100) /100;;
    

    let nextY: number = Math.ceil((this.centerY +(goalY -this.centerY) *ratio) *100) /100;;
    
this.moving= nextX != this.centerX || nextY != this.centerY;
    
this.zooming= nextZoom != zoom;
    
this.centerX= nextX;
    
this.centerY= nextY;
    
state.easeView(camera, nextX -width *0.5, nextY -height *0.5, nextZoom, 1);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}

}


}

