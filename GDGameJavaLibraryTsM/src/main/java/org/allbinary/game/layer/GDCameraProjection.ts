
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

import { IndexedAnimation } from '../../../../org/allbinary/animation/IndexedAnimation.js';
//not GWT import const IndexedAnimation

//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
type BasicArrayList<T = any, U = any> = typeof BasicArrayList extends abstract new (...args: any[]) => infer Instance ? Instance : typeof BasicArrayList;

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDGameLayer } from './GDGameLayer.js';
//sameFolderImports - not GWT import - same folder const GDGameLayer

export class GDCameraProjection
            extends Object
         {
        

    private static instance: GDCameraProjection = new GDCameraProjection();

    public static getInstance(): GDCameraProjection{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDCameraProjection.instance;
    
}


    public static install(projection: GDCameraProjection){
GDCameraProjection.instance= projection;
    
}


    public prepareSprite(animation: IndexedAnimation){
}


    public beginOpacity(graphics: Graphics, fraction: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 1.0;
    
}


    public endOpacity(graphics: Graphics, previous: number){
}


                //@Throws(Exception.constructor)
            
    public textBackdrop(layer: GDGameLayer, resource: string){
}


    public labelButtons(buttons: BasicArrayList){
}


    public beginLighting(graphics: Graphics): Graphics{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return graphics;
    
}


    public finishLighting(screen: Graphics, scene: Graphics){
}


    public publishFrame(scene: Graphics){
}


    public readFrame(graphics: Graphics, pixels: number[], width: number, height: number): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}


    public clipViewport(graphics: Graphics, x: number, y: number, width: number, height: number): number{
graphics.clipRect(x, y, width, height);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    
}


    public restoreViewport(graphics: Graphics, saved: number, x: number, y: number, width: number, height: number){
graphics.setClip(x, y, width, height);
    
}


    public viewport(graphics: Graphics, x: number, y: number, scaleX: number, scaleY: number): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}


    public supportsSliderRotation(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}


    public rotateSlider(graphics: Graphics, zoom: number, angle: number, centerX: number, centerY: number){
}


    public supportsWidthScale(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}


    public scaleWidth(graphics: Graphics, widthScale: number, originX: number): Graphics{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return graphics;
    
}


    public reflect(graphics: Graphics, zoom: number, y: number, height: number){
this.transform(graphics, zoom);
    
}


    public transform(graphics: Graphics, zoom: number){
}


}

