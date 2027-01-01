
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

import { GDProjectEditor } from '../../../../org/allbinary/game/canvas/GDProjectEditor.js';
//not GWT import const GDProjectEditor

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { AllBinaryGameLayerManager } from './AllBinaryGameLayerManager.js';
//sameFolderImports - not GWT import - same folder const AllBinaryGameLayerManager
import { GDCameraProjection } from './GDCameraProjection.js';
//sameFolderImports - not GWT import - same folder const GDCameraProjection
import { GDGameLayer } from './GDGameLayer.js';
//sameFolderImports - not GWT import - same folder const GDGameLayer

const jr$fround = globalThis.Math.fround;
// Render a camera snapshot into the bounds of an existing sprite at its own draw order. 
export class GDRenderView
            extends Object
         {
        

    public static readonly EMPTY: GDRenderView = new GDRenderView();

    private layers: AllBinaryGameLayerManager = AllBinaryGameLayerManager.getNullInstance()!;

    public left: number= 0;

    public top: number= 0;

    private width: number= 0;

    private height: number= 0;

    private excluded: string = "";

    private projectPart: string = "";

    public showProject(part: string, width: number, height: number){
this.width= width;
    
this.height= height;
    
this.projectPart= part;
    
}


    public capture(layers: AllBinaryGameLayerManager, left: number, top: number, width: number, height: number, excluded: string){
this.layers= layers;
    
this.left= left;
    
this.top= top;
    
this.width= width;
    
this.height= height;
    
this.excluded= excluded;
    
}


                //@Throws(Exception.constructor)
            
    public paint(graphics: Graphics, x: number, y: number, width: number, height: number): boolean{

                        if(this.projectPart!.length > 0)
                        
                                    {
                                    
    let color: number = graphics.getColor()!;;
    
GDProjectEditor.getInstance()!.paintPart(graphics, this.projectPart, x, y, this.width, this.height);
    
graphics.setColor(color);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                

                        if(this.width <= 0 || this.height <= 0 || width <= 0 || height <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

    let clipX: number = graphics.getClipX()!;;
    

    let clipY: number = graphics.getClipY()!;;
    

    let clipW: number = graphics.getClipWidth()!;;
    

    let clipH: number = graphics.getClipHeight()!;;
    

                        if(x >= (clipX +clipW | 0) || y >= (clipY +clipH | 0) || (x +width | 0) <= clipX || (y +height | 0) <= clipY)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                

    let projection: GDCameraProjection = GDCameraProjection.getInstance()!;;
    

    let saved: number = projection.clipViewport(graphics, x, y, width, height)!;;
    

    let mapped: boolean = false;;
    

 try { mapped= projection.viewport(graphics, x, y, jr$fround(jr$fround(width) /jr$fround(this.width)), jr$fround(jr$fround(height) /jr$fround(this.height)));
    

                        if(!mapped)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                




                        for (
    let i: number = this.layers.getSize() -1 | 0;i >= 0; i--)
        {

                        if(!(this.layers.getLayerAt(i) instanceof GDGameLayer))
                        
                                    {
                                    

                        continue

                                    }
                                

    let item: GDGameLayer = this.layers.getLayerAt(i) as GDGameLayer;;
    

                        if(!item.isVisible() || item.isDestroyed() || item.renderView != GDRenderView.EMPTY || (this.excluded === item.gdObject!.name))
                        
                                    {
                                    

                        continue

                                    }
                                
item.paintView(graphics, this.left, this.top, true);
    
}

 }
 finally { 
                        if(mapped)
                        
                                    {
                                    projection.transform(graphics, 1.0);
    

                                    }
                                
projection.restoreViewport(graphics, saved, clipX, clipY, clipW, clipH);
    
 }



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


}

