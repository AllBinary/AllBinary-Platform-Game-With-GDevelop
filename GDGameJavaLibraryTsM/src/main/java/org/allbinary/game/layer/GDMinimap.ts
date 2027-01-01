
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

//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
type BasicArrayList<T = any, U = any> = typeof BasicArrayList extends abstract new (...args: any[]) => infer Instance ? Instance : typeof BasicArrayList;

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDGameLayer } from './GDGameLayer.js';
//sameFolderImports - not GWT import - same folder const GDGameLayer
import { GDRichText } from './GDRichText.js';
//sameFolderImports - not GWT import - same folder const GDRichText

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
const jr$fround = globalThis.Math.fround;
const jr$imul = globalThis.Math.imul;
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
// Projects live layer positions into a fixed map or a player-relative radar. 
export class GDMinimap
            extends Object
         {
        

    public static readonly NONE: GDMinimap = new GDMinimap();

    private readonly dots: ArrayList<number[]> = new ArrayList();

    private pixels: number[] = [];

    private used: number= 0;

    private count: number= 0;

    private width: number= 0;

    private height: number= 0;

    private shiftX: number= 0;

    private shiftY: number= 0;

    private follow: boolean= false;

    private round: boolean= false;

    private rotate: boolean= false;

    private sweep: number= 0.0;

    private speed: number= 0.0;

    private focusX: number= 0.0;

    private focusY: number= 0.0;

    private angle: number= 0.0;

    private radiusX: number= 0.0;

    private radiusY: number= 0.0;

    private scaleX: number= 0.0;

    private scaleY: number= 0.0;

    begin(map: GDGameLayer, follow: boolean, round: boolean, rotate: boolean, padding: number, range: number, speed: number, left: number, top: number, areaWidth: number, areaHeight: number, shiftX: number, shiftY: number, elapsed: number){
this.used= 0;
    
this.width= map.gdObject!.width;
    
this.height= map.gdObject!.height;
    
this.shiftX= shiftX;
    
this.shiftY= shiftY;
    
this.follow= follow;
    
this.round= round;
    
this.rotate= rotate;
    
this.speed= speed;
    
this.sweep= (this.sweep +Number(elapsed) *speed *0.001) % 360;
    
this.focusX= left +areaWidth /2;
    
this.focusY= top +areaHeight /2;
    
this.angle= 0;
    
this.radiusX= Math.max(1, this.width /2.0 -padding);
    
this.radiusY= Math.max(1, this.height /2.0 -padding);
    
this.scaleX= this.radiusX /Math.max(1, (follow ? range : areaWidth /2));
    
this.scaleY= this.radiusY /Math.max(1, (follow ? range : areaHeight /2));
    
}


    public focus(candidates: BasicArrayList){

                        if(!this.follow || candidates.size() == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let target: GDGameLayer = candidates.get(0) as GDGameLayer;;
    
this.focusX= target.gdObject!.CenterX() +this.shiftX -target.viewOriginX | 0;
    
this.focusY= target.gdObject!.CenterY() +this.shiftY -target.viewOriginY | 0;
    

                        if(this.rotate)
                        
                                    {
                                    this.angle=  -target.gdObject!.Angle$overload2();
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    public mark(layers: BasicArrayList, color: string, shape: string, size: number, edge: boolean, rotateMarker: boolean){

    let rgb: number = GDRichText.rgb(color)!;;
    

    let cos: number = Math.cos(Math.toRadians(this.angle))!;;
    

    let sin: number = Math.sin(Math.toRadians(this.angle))!;;
    




                        for (
    let i: number = 0;i < layers.size(); i++)
        {

    let layer: GDGameLayer = layers.get(i) as GDGameLayer;;
    

                        if(layer.isDestroyed())
                        
                                    {
                                    

                        continue

                                    }
                                

    let dx: number = (layer.gdObject!.CenterX() +this.shiftX -layer.viewOriginX | 0) -this.focusX;;
    

    let dy: number = (layer.gdObject!.CenterY() +this.shiftY -layer.viewOriginY | 0) -this.focusY;;
    

    let x: number = (dx *cos -dy *sin) *this.scaleX;;
    

    let y: number = (dy *cos +dx *sin) *this.scaleY;;
    

    let distance: number = (this.round ? Math.hypot(x /this.radiusX, y /this.radiusY) : Math.max(Math.abs(x /this.radiusX), Math.abs(y /this.radiusY)));;
    

                        if(distance > 1)
                        
                                    {
                                    
                        if(!edge)
                        
                                    {
                                    

                        continue

                                    }
                                
x /= distance;
    
y /= distance;
    

                                    }
                                

                        if(this.used == this.dots.length)
                        
                                    {
                                    this.dots.add(new Array(6).fill(0));
    

                                    }
                                

    let dot: number[] = this.dots.get(((this.used= this.used +1 | 0) - 1 | 0))!;;
    
dot[0]= jr$l2i(jr$d2l(Math.round(x)));
    
dot[1]= jr$l2i(jr$d2l(Math.round(y)));
    
dot[2]= rgb;
    
dot[3]= Math.max(1, jr$l2i(jr$d2l(Math.round(size /2))));
    
dot[4]= (("Square" === shape) ? 4 : (("Triangle" === shape) ? 3 : (("Star" === shape) ? 10 : (("Diamond" === shape) ? 8 : 0))));
    
dot[5]= jr$d2i(this.angle) +((rotateMarker ? layer.gdObject!.Angle$overload2() : 0)) | 0;
    
}

}


    public finish(){
this.count= this.used;
    
}


    line(x1: number, y1: number, x2: number, y2: number, rgb: number){

    let length: number = Math.max(1, Math.max((Math.abs((x2 -x1 | 0)) | 0), (Math.abs((y2 -y1 | 0)) | 0)))!;;
    




                        for (
    let i: number = 0;i <= length; i= i +1 | 0)
        {

    let x: number = x1 +Math.round(jr$fround(jr$fround(jr$fround((x2 -x1) | 0) *jr$fround(i)) /jr$fround(length))) | 0;;
    

    let y: number = y1 +Math.round(jr$fround(jr$fround(jr$fround((y2 -y1) | 0) *jr$fround(i)) /jr$fround(length))) | 0;;
    

                        if(x >= 0 && x < this.width && y >= 0 && y < this.height)
                        
                                    {
                                    this.pixels[jr$imul(y, this.width) +x]= -16777216 | rgb;
    

                                    }
                                
}

}


    paint(graphics: Graphics, left: number, top: number){

                        if(this.width <= 0 || this.height <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.pixels.length != jr$imul(this.width, this.height))
                        
                                    {
                                    this.pixels= new Array(jr$imul(this.width, this.height)).fill(0);
    

                                    }
                                
                        else {
                            Arrays.fill(this.pixels, 0);
    

                        }
                            

    let cx: number = (this.width /2 | 0);;
    

    let cy: number = (this.height /2 | 0);;
    

                        if(this.speed != 0)
                        
                                    {
                                    this.line(cx, cy, (cx +jr$d2i(this.radiusX *Math.cos(Math.toRadians(this.sweep))) | 0), (cy +jr$d2i(this.radiusY *Math.sin(Math.toRadians(this.sweep))) | 0), 0x55bb99);
    

                                    }
                                




                        for (
    let i: number = 0;i < this.count; i++)
        {

    let dot: number[] = this.dots.get(i)!;;
    

    let x: number = cx +dot[0] | 0;;
    

    let y: number = cy +dot[1] | 0;;
    

    let r: number = dot[3]!;;
    

                        if(dot[4] == 0 || dot[4] == 4)
                        
                                    {
                                    



                        for (
    let row: number =  -r | 0;row <= r; row= row +1 | 0)
        {

    let extent: number = (dot[4] == 4 ? r : jr$d2i(Math.sqrt((jr$imul(r, r) -jr$imul(row, row) | 0))));;
    
this.line((x -extent | 0), (y +row | 0), (x +extent | 0), (y +row | 0), dot[2]!);
    
}


                                    }
                                
                        else {
                            
    let sides: number = (dot[4] == 8 ? 4 : dot[4]);;
    

    let previousX: number = x;;
    

    let previousY: number = y;;
    




                        for (
    let point: number = 0;point <= sides; point= point +1 | 0)
        {

    let angle: number = Math.toRadians(dot[5] +point *360.0 /sides)!;;
    

    let radius: number = (sides == 10 && point % 2 == 1 ? (r /2 | 0) : r);;
    

    let nextX: number = x +jr$l2i(jr$d2l(Math.round(radius *Math.cos(angle)))) | 0;;
    

    let nextY: number = y +jr$l2i(jr$d2l(Math.round(radius *Math.sin(angle)))) | 0;;
    

                        if(point > 0)
                        
                                    {
                                    this.line(previousX, previousY, nextX, nextY, dot[2]!);
    

                                    }
                                
previousX= nextX;
    
previousY= nextY;
    
}


                        }
                            
}

graphics.drawRGB(this.pixels, 0, this.width, left, top, this.width, this.height, true);
    
}


}

