
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { Arrays } from '../../../../java/util/Arrays.js';
//not GWT import const Arrays

import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

import { Image } from '../../../../javax/microedition/lcdui/Image.js';
//not GWT import const Image

//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
type BasicArrayList<T = any, U = any> = typeof BasicArrayList extends abstract new (...args: any[]) => infer Instance ? Instance : typeof BasicArrayList;

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDGameLayer } from './GDGameLayer.js';
//sameFolderImports - not GWT import - same folder const GDGameLayer
//import { Light } from './Light.js';
//sameFolderImports - not GWT import - same folder const Light
//import { Obstacle } from './Obstacle.js';
//sameFolderImports - not GWT import - same folder const Obstacle
import { GDCameraProjection } from './GDCameraProjection.js';
//sameFolderImports - not GWT import - same folder const GDCameraProjection
import { GDWorldImage } from './GDWorldImage.js';
//sameFolderImports - not GWT import - same folder const GDWorldImage

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$div(a: number, b: number): number { if (b === 0) jr$zero(); return a / b | 0; }
const jr$imul = globalThis.Math.imul;
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$rem(a: number, b: number): number { if (b === 0) jr$zero(); return a % b | 0; }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Additive colored lights with a polar depth buffer for polygon shadows. 
export class GDLightMap
            extends Object
         {
        

//inner= member=true isStatic=static
static Light = class Light
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    readonly layer: GDGameLayer;

    readonly textured: boolean;

    readonly radius: number;

    readonly tint: number[];

    readonly ray: number[];

    readonly reach: number[] = new Array(GDLightMap.RAYS).fill(0);

    readonly dx: number[] = new Array(GDLightMap.RAYS).fill(0);

    readonly dy: number[] = new Array(GDLightMap.RAYS).fill(0);

 constructor (layer: GDGameLayer, radius: number, red: number, green: number, blue: number, texture: string){

            super();
        this.layer= layer;
    
this.textured= !(texture.length === 0);
    
this.radius= radius;
    

    let side: number = radius *2 | 0;;
    
this.tint= new Array(jr$imul(side, side)).fill(0);
    
this.ray= new Array(jr$imul(side, side)).fill(0);
    

    let width: number = 1;;
    

    let height: number = 1;;
    

    let source: number[] = [ -1];;
    

                        if(!(texture.length === 0))
                        
                                    {
                                    
    let image: Image = GDWorldImage.load(texture)!;;
    
width= image.getWidth();
    
height= image.getHeight();
    
source= new Array(jr$imul(width, height)).fill(0);
    
image.getRGB(source, 0, width, 0, 0, width, height);
    

                                    }
                                




                        for (
    let i: number = 0;i < GDLightMap.RAYS; i++)
        {
this.dx[i]= Math.cos(i *GDLightMap.ANGLE);
    
this.dy[i]= Math.sin(i *GDLightMap.ANGLE);
    
}





                        for (
    let y: number = 0;y < side; y++)
        {




                        for (
    let x: number = 0;x < side; x++)
        {

    let index: number = jr$imul(y, side) +x | 0;;
    

    let distance: number = Math.hypot((x -radius | 0), (y -radius | 0))!;;
    

                        if(distance >= radius)
                        
                                    {
                                    

                        continue

                                    }
                                

    let angle: number = Math.atan2((y -radius | 0), (x -radius | 0))!;;
    
this.ray[index]= (jr$l2i(jr$d2l(Math.round(angle /GDLightMap.ANGLE)))&(GDLightMap.RAYS -1));
    

    let pixel: number = source[jr$imul((jr$div(jr$imul(y, height), side)), width) +jr$div(jr$imul(x, width), side)]!;;
    

    let strength: number = (1 -distance /radius) *(pixel>>>24) *(pixel&255) /65025.0;;
    
this.tint[index]= (jr$d2i(red *strength)<<16) | (jr$d2i(green *strength)<<8) | jr$d2i(blue *strength);
    
}

}

}


    shadow(points: number[]){

    let x: number = this.layer.getXP()!;;
    

    let y: number = this.layer.getYP()!;;
    




                        for (
    let i: number = 0;i < points.length; i= i +2 | 0)
        {

    let j: number = jr$rem((i +2) | 0, points.length);;
    

    let ax: number = points[i] -x;;
    

    let ay: number = points[i +1] -y;;
    

    let ex: number = points[j] -points[i];;
    

    let ey: number = points[j +1] -points[i +1];;
    

    let cross: number = ax *ey -ay *ex;;
    




                        for (
    let rayIndex: number = 0;rayIndex < GDLightMap.RAYS; rayIndex++)
        {

    let determinant: number = this.dx[rayIndex] *ey -this.dy[rayIndex] *ex;;
    

                        if(Math.abs(determinant) < 0.000001)
                        
                                    {
                                    

                        continue

                                    }
                                

    let distance: number = cross /determinant;;
    

                        if(distance < 0 || distance *distance >= this.reach[rayIndex])
                        
                                    {
                                    

                        continue

                                    }
                                

    let position: number = (ax *this.dy[rayIndex] -ay *this.dx[rayIndex]) /determinant;;
    

                        if(position >= 0 && position <= 1)
                        
                                    {
                                    this.reach[rayIndex]= distance *distance;
    

                                    }
                                
}

}

}


}
//inner= member=true isStatic=static
static Obstacle = class Obstacle
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    readonly layer: GDGameLayer;

    readonly vertices: number[];

    readonly world: number[];

    readonly width: number;

    readonly height: number;

 constructor (layer: GDGameLayer, width: number, height: number, vertices: number[]){

            super();
        this.layer= layer;
    
this.width= width;
    
this.height= height;
    
this.vertices= vertices;
    
this.world= new Array(vertices.length).fill(0);
    
}


    update(){

    let angle: number = Math.toRadians(this.layer.gdObject!.Angle$overload2())!;;
    

    let cos: number = Math.cos(angle)!;;
    

    let sin: number = Math.sin(angle)!;;
    

    let w: number = this.layer.gdObject!.width;;
    

    let h: number = this.layer.gdObject!.height;;
    




                        for (
    let i: number = 0;i < this.vertices.length; i= i +2 | 0)
        {

    let x: number = (this.vertices[i] /this.width -0.5) *w;;
    

    let y: number = (this.vertices[i +1] /this.height -0.5) *h;;
    
this.world[i]= this.layer.getXP() +w *0.5 +cos *x -sin *y;
    
this.world[i +1]= this.layer.getYP() +h *0.5 +sin *x +cos *y;
    
}

}


}
    public static readonly NONE: GDLightMap = new GDLightMap();

    private static readonly RAYS: number = 1024;

    private static readonly ANGLE: number = 2 *Math.PI /GDLightMap.RAYS;

    private readonly lights: ArrayList<Light> = new ArrayList();

    private readonly obstacles: ArrayList<Obstacle> = new ArrayList();

    private pixels: number[] = [];

    private colors: number[] = [];

    private width: number= 0;

    private height: number= 0;

    private ambient: number= 0;

    private ready: boolean= false;
//@Synchronized //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.

    public reset(){
this.ready= false;
    
this.lights.clear();
    
this.obstacles.clear();
    
this.width= 0;
    
}


    public initialized(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.width > 0;
    
}


    public begin(width: number, height: number, red: number, green: number, blue: number){
this.width= width;
    
this.height= height;
    
this.ambient= (red<<16) | (green<<8) | blue;
    
this.pixels= new Array(jr$imul(width, height)).fill(0);
    
this.colors= new Array(jr$imul(width, height)).fill(0);
    
}


                //@Throws(Exception.constructor)
            
    public addLight(layers: BasicArrayList, radius: number, red: number, green: number, blue: number, texture: string){




                        for (
    let i: number = 0;i < layers.size(); i++)
        {

    let layer: GDGameLayer = layers.get(i) as GDGameLayer;;
    

                        if(this.lights.isEmpty())
                        
                                    {
                                    layer.lightMap= this;
    

                                    }
                                
this.lights.add(new GDLightMap.Light(layer, radius, red, green, blue, texture));
    
}

}


    public addObstacle(layers: BasicArrayList, width: number, height: number, points: number[]){




                        for (
    let i: number = 0;i < layers.size(); i++)
        {
this.obstacles.add(new GDLightMap.Obstacle(layers.get(i) as GDGameLayer, width, height, points));
    
}

}


    public finish(){
this.ready= true;
    
}

//@Synchronized //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.

    public paint(graphics: Graphics){

                        if(!this.ready || this.width == 0 ||  !GDCameraProjection.getInstance()!.readFrame(graphics, this.pixels, this.width, this.height))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
Arrays.fill(this.colors, this.ambient);
    

                        for (const obstacle of this.obstacles)
        {
obstacle.update();
    
}


                        for (const light of this.lights)
        {

                        if(!light.layer.isVisible() ||  !light.layer.sceneLayerVisible)
                        
                                    {
                                    

                        continue

                                    }
                                

    let radius: number = light.radius;;
    
Arrays.fill(light.reach, jr$imul(radius, radius));
    

                        for (const obstacle of this.obstacles)
        {

                        if(obstacle.layer.isVisible() && obstacle.layer.sceneLayerVisible)
                        
                                    {
                                    light.shadow(obstacle.world);
    

                                    }
                                
}


    let cx: number = light.layer.getXP()!;;
    

    let cy: number = light.layer.getYP()!;;
    

    let angle: number = (light.textured ? light.layer.gdObject!.Angle$overload2() : 0);;
    

    let cos: number = Math.cos(Math.toRadians(angle))!;;
    

    let sin: number = Math.sin(Math.toRadians(angle))!;;
    

    let right: number = Math.min((cx +radius | 0), this.width)!;;
    

    let bottom: number = Math.min((cy +radius | 0), this.height)!;;
    

    let left: number = Math.max(0, (cx -radius | 0))!;;
    




                        for (
    let y: number = Math.max(0, (cy -radius | 0))!;y < bottom; y++)
        {

    let dy: number = y -cy | 0;;
    

    let index: number = jr$imul(y, this.width) +left | 0;;
    

    let sample: number = jr$imul((dy +radius), radius) *2 +left -cx +radius | 0;;
    




                        for (
    let x: number = left;x < right; x++, index= index +1 | 0, sample= sample +1 | 0)
        {

    let dx: number = x -cx | 0;;
    

    let rgb: number= 0;;
    

                        if(angle == 0)
                        
                                    {
                                    rgb= light.tint[sample]!;
    

                                    }
                                
                        else {
                            
    let u: number = radius +jr$l2i(jr$d2l(Math.round(dx *cos +dy *sin))) | 0;;
    

    let v: number = radius +jr$l2i(jr$d2l(Math.round(dy *cos -dx *sin))) | 0;;
    

                        if(u < 0 || v < 0 || u >= (radius *2 | 0) || v >= (radius *2 | 0))
                        
                                    {
                                    

                        continue

                                    }
                                
rgb= light.tint[jr$imul(v, radius) *2 +u]!;
    

                        }
                            

                        if(rgb == 0 || (jr$imul(dx, dx) +jr$imul(dy, dy) | 0) > light.reach[light.ray[sample]])
                        
                                    {
                                    

                        continue

                                    }
                                

    let old: number = this.colors[index]!;;
    
this.colors[index]= (Math.min(255, (old>>16) +(rgb>>16))<<16) | (Math.min(255, ((old>>8)&255) +((rgb>>8)&255))<<8) | Math.min(255, (old&255) +(rgb&255));
    
}

}

}





                        for (
    let index: number = 0;index < this.pixels.length; index++)
        {

    let pixel: number = this.pixels[index]!;;
    

    let color: number = this.colors[index]!;;
    
this.pixels[index]= -16777216 | ((((pixel>>16&255) *(color>>16) /255 | 0))<<16) | ((((pixel>>8&255) *(color>>8&255) /255 | 0))<<8) | ((pixel&255) *(color&255) /255 | 0);
    
}

graphics.drawRGB(this.pixels, 0, this.width, 0, 0, this.width, this.height, false);
    
}


}

