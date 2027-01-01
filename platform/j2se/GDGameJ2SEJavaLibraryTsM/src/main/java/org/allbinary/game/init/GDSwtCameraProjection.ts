
        /* Generated Code Do Not Modify */

        


            import { Math } from '../../../../java/lang/Math.js';
        
            import { Integer } from '../../../../java/lang/Integer.js';
        
import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

import { Image } from '../../../../javax/microedition/lcdui/Image.js';
//not GWT import const Image

import { GDCameraProjection } from '../../../../org/allbinary/game/layer/GDCameraProjection.js';
//not GWT import const GDCameraProjection

import { GDUtil } from '../../../../org/allbinary/game/layout/GDUtil.js';
//not GWT import const GDUtil

import { Transform } from '../../../../org/eclipse/swt/graphics/Transform.js';
//not GWT import const Transform

import { ImageData } from '../../../../org/eclipse/swt/graphics/ImageData.js';
//not GWT import const ImageData

import { SwtMutableImage } from '../../../../org/microemu/device/swt/SwtMutableImage.js';
//not GWT import const SwtMutableImage

import { Display } from '../../../../org/eclipse/swt/widgets/Display.js';
//not GWT import const Display

import { SwtDisplayGraphics } from '../../../../org/microemu/device/swt/SwtDisplayGraphics.js';
//not GWT import const SwtDisplayGraphics

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //import { WidthGraphics } from './WidthGraphics.js';
//sameFolderImports - not GWT import - same folder const WidthGraphics

const jr$fround = globalThis.Math.fround;
const jr$imul = globalThis.Math.imul;

export class GDSwtCameraProjection extends GDCameraProjection {
        

//inner= member=true isStatic=static
static WidthGraphics = class WidthGraphics extends SwtDisplayGraphics {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    private readonly scale: number;

    private readonly origin: number;

 constructor (graphics: SwtDisplayGraphics, scale: number, origin: number){
            super(graphics.g, graphics.getImage());
                    

                            //For kotlin this is before the body of the constructor.
                    
this.scale= scale;
    
this.origin= origin;
    
}


    public drawImage(image: Image, x: number, y: number, anchor: number){

    let sourceWidth: number = image.getWidth()!;;
    

    let height: number = image.getHeight()!;;
    

    let width: number = Math.round(jr$fround(jr$fround(sourceWidth) *this.scale))!;;
    

                        if(width <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let left: number = this.origin +Math.round(jr$fround(jr$fround((x -this.origin) | 0) *this.scale)) | 0;;
    

    let dx: number = ((anchor&Graphics.RIGHT) != 0 ? width : ((anchor&Graphics.HCENTER) != 0 ? (width /2 | 0) : 0));;
    

    let dy: number = ((anchor&Graphics.BOTTOM) != 0 ? height : ((anchor&Graphics.VCENTER) != 0 ? (height /2 | 0) : 0));;
    
this.g.drawImage$overload1(image.getImage() as org.eclipse.swt.graphics.Image, 0, 0, sourceWidth, height, (left -dx | 0), (y -dy | 0), width, height);
    
}


}
    public readFrame(graphics: Graphics, pixels: number[], width: number, height: number): boolean{

                        if(!(graphics instanceof SwtDisplayGraphics))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

    let display: SwtDisplayGraphics = graphics as SwtDisplayGraphics;;
    

                        if(!(display.getImage() instanceof SwtMutableImage))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

    let image: SwtMutableImage = display.getImage() as SwtMutableImage;;
    

                        if(image.getWidth() < width || image.getHeight() < height)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

    let data: ImageData = (image.getImage() as org.eclipse.swt.graphics.Image).getImageData()!;;
    

                        if(!data.palette.isDirect)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                




                        for (
    let y: number = 0;y < height; y++)
        {
data.getPixels(0, y, width, pixels, jr$imul(y, width));
    
}


    let red: number = data.palette.redMask;;
    

    let green: number = data.palette.greenMask;;
    

    let blue: number = data.palette.blueMask;;
    

                        if(red != 0xff0000 || green != 0xff00 || blue != 0xff)
                        
                                    {
                                    
    let r: number = Integer.numberOfTrailingZeros(red)!;;
    

    let g: number = Integer.numberOfTrailingZeros(green)!;;
    

    let b: number = Integer.numberOfTrailingZeros(blue)!;;
    




                        for (
    let i: number = 0;i < jr$imul(width, height); i++)
        {

    let pixel: number = pixels[i]!;;
    
pixels[i]= (((pixel&red)>>>r)<<16) | (((pixel&green)>>>g)<<8) | ((pixel&blue)>>>b);
    
}


                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


    public viewport(graphics: Graphics, x: number, y: number, scaleX: number, scaleY: number): boolean{

                        if(!(graphics instanceof SwtDisplayGraphics))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

    let transform: Transform = new Transform(Display.getDefault());;
    

 try { transform.setElements(scaleX, 0, 0, scaleY, jr$fround(x), jr$fround(y));
    
(graphics as SwtDisplayGraphics).g.setTransform(transform);
    
 }
 finally { transform.dispose();
    
 }



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


    public supportsSliderRotation(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


    public rotateSlider(graphics: Graphics, zoom: number, angle: number, centerX: number, centerY: number){

                        if(!(graphics instanceof SwtDisplayGraphics))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let matrix: Transform = new Transform(Display.getDefault());;
    

 try { 
    let swt: SwtDisplayGraphics = graphics as SwtDisplayGraphics;;
    

    let util: GDUtil = GDUtil.getInstance()!;;
    

    let scale: number = jr$fround(zoom);;
    
matrix.setElements(scale, 0, 0, scale, jr$fround(jr$fround(util.SceneWindowWidth()) *(jr$fround(1 -scale))) /2, jr$fround(jr$fround(util.SceneWindowHeight()) *(jr$fround(1 -scale))) /2);
    
matrix.translate(jr$fround(centerX), jr$fround(centerY));
    
matrix.rotate(jr$fround(angle));
    
matrix.translate(jr$fround(( -centerX | 0)), jr$fround(( -centerY | 0)));
    
swt.g.setTransform(matrix);
    
 }
 finally { matrix.dispose();
    
 }
}


    public supportsWidthScale(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


    public scaleWidth(graphics: Graphics, widthScale: number, originX: number): Graphics{

                        if(!(graphics instanceof SwtDisplayGraphics))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return graphics;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return new GDSwtCameraProjection.WidthGraphics(graphics as SwtDisplayGraphics, widthScale, originX);
    
}


    public reflect(graphics: Graphics, zoom: number, y: number, height: number){

                        if(!(graphics instanceof SwtDisplayGraphics))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let matrix: Transform = new Transform(Display.getDefault());;
    

 try { 
    let util: GDUtil = GDUtil.getInstance()!;;
    

    let scale: number = jr$fround(zoom);;
    
matrix.setElements(scale, 0, 0,  -scale, jr$fround(jr$fround(util.SceneWindowWidth()) *(jr$fround(1 -scale))) /2, jr$fround(jr$fround(jr$fround(util.SceneWindowHeight()) *(jr$fround(1 -scale))) /2 +jr$fround(jr$fround((2 *y +height) | 0) *scale)));
    
(graphics as SwtDisplayGraphics).g.setTransform(matrix);
    
 }
 finally { matrix.dispose();
    
 }
}


    public transform(graphics: Graphics, zoom: number){

                        if(!(graphics instanceof SwtDisplayGraphics))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let matrix: Transform = new Transform(Display.getDefault());;
    

 try { 
    let util: GDUtil = GDUtil.getInstance()!;;
    

    let scale: number = jr$fround(zoom);;
    
matrix.setElements(scale, 0, 0, scale, jr$fround(jr$fround(util.SceneWindowWidth()) *(jr$fround(1 -scale))) /2, jr$fround(jr$fround(util.SceneWindowHeight()) *(jr$fround(1 -scale))) /2);
    
(graphics as SwtDisplayGraphics).g.setTransform(matrix);
    
 }
 finally { matrix.dispose();
    
 }
}


}

