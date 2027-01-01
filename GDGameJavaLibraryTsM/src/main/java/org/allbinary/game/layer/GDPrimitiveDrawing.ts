
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2022 AllBinary 
                *   
                *  By agreeing to this license you and any business entity you represent are 
                *  legally bound to the AllBinary Open License Version 1 legal agreement. 
                *   
                *  You may obtain the AllBinary Open License Version 1 legal agreement from 
                *  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
                *   
                *  Created By: Travis Berthelot    
        */
        
        /* Generated Code Do Not Modify */

        


            import { Math } from '../../../../java/lang/Math.js';
        
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { Arrays } from '../../../../java/util/Arrays.js';
//not GWT import const Arrays

import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

import { Animation } from '../../../../org/allbinary/animation/Animation.js';
//not GWT import const Animation

import { ARectangleFilledAnimation } from '../../../../org/allbinary/animation/vector/ARectangleFilledAnimation.js';
//not GWT import const ARectangleFilledAnimation

import { BasicColor } from '../../../../org/allbinary/graphics/color/BasicColor.js';
//not GWT import const BasicColor

import { BasicColorFactory } from '../../../../org/allbinary/graphics/color/BasicColorFactory.js';
//not GWT import const BasicColorFactory

//not plain js import { LogUtil } 
const LogUtil = globalThis.org.allbinary.logic.communication.log.LogUtil;
type LogUtil<T = any, U = any> = typeof LogUtil extends abstract new (...args: any[]) => infer Instance ? Instance : typeof LogUtil;

//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
type BasicArrayList<T = any, U = any> = typeof BasicArrayList extends abstract new (...args: any[]) => infer Instance ? Instance : typeof BasicArrayList;

//not plain js import { BasicArrayListD } 
const BasicArrayListD = globalThis.org.allbinary.util.BasicArrayListD;
type BasicArrayListD<T = any, U = any> = typeof BasicArrayListD extends abstract new (...args: any[]) => infer Instance ? Instance : typeof BasicArrayListD;

//not plain js import { CircularIndexUtil } 
const CircularIndexUtil = globalThis.org.allbinary.util.CircularIndexUtil;
type CircularIndexUtil<T = any, U = any> = typeof CircularIndexUtil extends abstract new (...args: any[]) => infer Instance ? Instance : typeof CircularIndexUtil;

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //import { Stroke } from './Stroke.js';
//sameFolderImports - not GWT import - same folder const Stroke
//import { Band } from './Band.js';
//sameFolderImports - not GWT import - same folder const Band

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$div(a: number, b: number): number { if (b === 0) jr$zero(); return a / b | 0; }
const jr$imul = globalThis.Math.imul;
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }

export class GDPrimitiveDrawing extends Animation {
        

//inner= member=true isStatic=static
static Stroke = class Stroke extends Animation {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    x1: number= 0;

    y1: number= 0;

    x2: number= 0;

    y2: number= 0;

    size: number= 0;

    fill: number= 0;

    outline: number= 0;

    thickness: number= 0;

    opacity: number= 0;

    circle: boolean= false;

    rectangle: boolean= false;

    outlineAlpha: number= 0;

    paintWithOutline(graphics: Graphics, ax: number, ay: number, bx: number, by: number){

    let sizeRadius: number = (this.rectangle ? 0 : ((this.circle ? this.size : this.size *0.5)));;
    

    let extent: number = jr$d2i(Math.ceil(sizeRadius)) +this.thickness | 0;;
    

    let minX: number = Math.min(ax, bx)!;;
    

    let minY: number = Math.min(ay, by)!;;
    

    let maxX: number = Math.max(ax, bx)!;;
    

    let maxY: number = Math.max(ay, by)!;;
    

    let left: number = Math.max(graphics.getClipX(), (minX -extent | 0))!;;
    

    let top: number = Math.max(graphics.getClipY(), (minY -extent | 0))!;;
    

    let right: number = Math.min((graphics.getClipX() +graphics.getClipWidth() | 0), (maxX +extent +1 | 0))!;;
    

    let bottom: number = Math.min((graphics.getClipY() +graphics.getClipHeight() | 0), (maxY +extent +1 | 0))!;;
    

    let width: number = right -left | 0;;
    

    let height: number = bottom -top | 0;;
    

                        if(width <= 0 || height <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.pixels.length < jr$imul(width, height))
                        
                                    {
                                    this.pixels= new Array(jr$imul(width, height)).fill(0);
    

                                    }
                                

    let inside: number = (this.fill < 0 ? 0 : (this.opacity<<24) | (this.fill&0xffffff));;
    

    let outside: number = (this.outline < 0 ? 0 : (this.outlineAlpha<<24) | (this.outline&0xffffff));;
    

    let dx: number = bx -ax | 0;;
    

    let dy: number = by -ay | 0;;
    

    let length: number = dx *dx +dy *dy;;
    

    let edge: number = sizeRadius +this.thickness;;
    

    let index: number = 0;;
    




                        for (
    let row: number = top;row < bottom; row++)
        {




                        for (
    let col: number = left;col < right; col++)
        {

                        if(this.rectangle)
                        
                                    {
                                    
    let distance: number = Math.max(Math.max((minX -col | 0), (col -maxX +1 | 0)), Math.max((minY -row | 0), (row -maxY +1 | 0)))!;;
    
this.pixels[index++]= (distance <= 0 ? inside : (distance <= this.thickness ? outside : 0));
    

                                    }
                                
                        else {
                            
    let s: number = (length == 0 ? 0 : Math.min(1, Math.max(0, ((col -ax | 0) *dx +(row -ay | 0) *dy) /length)));;
    

    let x: number = (col -ax | 0) -s *dx;;
    

    let y: number = (row -ay | 0) -s *dy;;
    

    let square: number = x *x +y *y;;
    
this.pixels[index++]= (square <= sizeRadius *sizeRadius ? inside : (square <= edge *edge ? outside : 0));
    

                        }
                            
}

}

graphics.drawRGB(this.pixels, 0, width, left, top, width, height, true);
    
}


    private pixels: number[] = [];

    paintFill(graphics: Graphics, ax: number, ay: number, bx: number, by: number){

                        if(this.opacity == 0 || this.fill < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let radius: number = (this.circle ? this.size : ((this.size +1 | 0) /2 | 0));;
    

    let left: number = Math.max(graphics.getClipX(), (Math.min(ax, bx) -radius | 0))!;;
    

    let top: number = Math.max(graphics.getClipY(), (Math.min(ay, by) -radius | 0))!;;
    

    let right: number = Math.min((graphics.getClipX() +graphics.getClipWidth() | 0), (Math.max(ax, bx) +radius +1 | 0))!;;
    

    let bottom: number = Math.min((graphics.getClipY() +graphics.getClipHeight() | 0), (Math.max(ay, by) +radius +1 | 0))!;;
    

    let width: number = right -left | 0;;
    

    let height: number = bottom -top | 0;;
    

                        if(width <= 0 || height <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.pixels.length < jr$imul(width, height))
                        
                                    {
                                    this.pixels= new Array(jr$imul(width, height)).fill(0);
    

                                    }
                                
Arrays.fill(this.pixels, 0, jr$imul(width, height), 0);
    
this.raster(this.pixels, left, top, width, height, (ax -this.x1 | 0), (ay -this.y1 | 0));
    
graphics.drawRGB(this.pixels, 0, width, left, top, width, height, true);
    
}


    raster(buffer: number[], minX: number, minY: number, width: number, height: number, originX: number, originY: number){

                        if(this.opacity == 0 || this.fill < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let ax: number = originX +this.x1 | 0;;
    

    let ay: number = originY +this.y1 | 0;;
    

    let bx: number = (this.circle ? ax : (originX +this.x2 | 0));;
    

    let by: number = (this.circle ? ay : (originY +this.y2 | 0));;
    

    let radius: number = (this.circle ? this.size : ((this.size +1 | 0) /2 | 0));;
    

    let left: number = Math.max(minX, (Math.min(ax, bx) -radius | 0))!;;
    

    let top: number = Math.max(minY, (Math.min(ay, by) -radius | 0))!;;
    

    let right: number = Math.min((minX +width | 0), (Math.max(ax, bx) +radius +1 | 0))!;;
    

    let bottom: number = Math.min((minY +height | 0), (Math.max(ay, by) +radius +1 | 0))!;;
    

    let color: number = (this.opacity<<24) | (this.fill&0xffffff);;
    

    let dx: number = bx -ax | 0;;
    

    let dy: number = by -ay | 0;;
    

    let length: number = dx *dx +dy *dy;;
    

    let extent: number = (this.circle ? this.size : this.size *0.5);;
    




                        for (
    let row: number = top;row < bottom; row++)
        {

    let index: number = jr$imul((row -minY), width) +left -minX | 0;;
    




                        for (
    let col: number = left;col < right; col++)
        {

    let t: number = (length == 0 ? 0 : Math.max(0, Math.min(1, ((col -ax | 0) *dx +(row -ay | 0) *dy) /length)));;
    

    let x: number = (col -ax | 0) -t *dx;;
    

    let y: number = (row -ay | 0) -t *dy;;
    

                        if(x *x +y *y <= extent *extent)
                        
                                    {
                                    buffer[index]= GDPrimitiveDrawing.over(color, buffer[index]!);
    

                                    }
                                
index= index +1 | 0;
    
}

}

}


    public paintXY(graphics: Graphics, x: number, y: number){

    let ax: number = x +this.x1 | 0;;
    

    let ay: number = y +this.y1 | 0;;
    

                        if(this.rectangle || this.outlineAlpha < 255)
                        
                                    {
                                    this.paintWithOutline(graphics, ax, ay, (this.circle ? ax : (x +this.x2 | 0)), (this.circle ? ay : (y +this.y2 | 0)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.opacity < 255)
                        
                                    {
                                    this.paintFill(graphics, ax, ay, (this.circle ? ax : (x +this.x2 | 0)), (this.circle ? ay : (y +this.y2 | 0)));
    

                                    }
                                

                        if(this.circle)
                        
                                    {
                                    
                        if(this.fill >= 0 && this.opacity == 255)
                        
                                    {
                                    graphics.setColor(-16777216 | this.fill);
    
graphics.fillArc((ax -this.size | 0), (ay -this.size | 0), (2 *this.size | 0), (2 *this.size | 0), 0, 360);
    

                                    }
                                

                        if(this.outline >= 0)
                        
                                    {
                                    graphics.setColor(-16777216 | this.outline);
    




                        for (
    let i: number = 0;i < this.thickness; i++)
        {

    let radius: number = this.size +i | 0;;
    
graphics.drawArc((ax -radius | 0), (ay -radius | 0), (2 *radius | 0), (2 *radius | 0), 0, 360);
    
}


                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let bx: number = x +this.x2 | 0;;
    

    let by: number = y +this.y2 | 0;;
    

    let horizontal: boolean = (Math.abs((bx -ax | 0)) | 0) >= (Math.abs((by -ay | 0)) | 0);;
    

    let first: number =  -((this.size /2 | 0));;
    




                        for (
    let index: number =  -this.thickness | 0;index < (this.size +this.thickness | 0); index++)
        {

                        if(index >= 0 && index < this.size && this.opacity < 255)
                        
                                    {
                                    

                        continue

                                    }
                                

    let color: number = (index < 0 || index >= this.size ? this.outline : this.fill);;
    

                        if(color < 0)
                        
                                    {
                                    

                        continue

                                    }
                                
graphics.setColor(-16777216 | color);
    

    let dx: number = (horizontal ? 0 : (first +index | 0));;
    

    let dy: number = (horizontal ? (first +index | 0) : 0);;
    
graphics.drawLine((ax +dx | 0), (ay +dy | 0), (bx +dx | 0), (by +dy | 0));
    
}

}


}// A filled strip between two sampled curves sharing ascending horizontal coordinates. 
//inner= member=true isStatic=static
static Band = class Band extends Animation {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    private readonly x: number[];

    private readonly upper: number[];

    private readonly lower: number[];

    private readonly fill: number;

    private readonly outline: number;

    private readonly thickness: number;

 constructor (x: number[], upper: number[], lower: number[], painter: GDPrimitiveDrawing){

            super();
        this.x= x;
    
this.upper= upper;
    
this.lower= lower;
    
this.fill= (painter.filled && painter.fillOpacity > 0 ? painter.fill :  -1);
    
this.outline= (painter.outlineOpacity > 0 ? painter.outline :  -1);
    
this.thickness= painter.outlineSize;
    
}


    public paintXY(graphics: Graphics, left: number, top: number){

                        if(this.fill >= 0)
                        
                                    {
                                    graphics.setColor(-16777216 | this.fill);
    

    let min: number = graphics.getClipX() -left | 0;;
    

    let max: number = min +graphics.getClipWidth() | 0;;
    




                        for (
    let i: number = 1;i < this.x.length; i++)
        {

    let start: number = this.x[i -1]!;;
    

    let width: number = this.x[i] -start | 0;;
    

    let end: number = Math.min(max, this.x[i]!)!;;
    




                        for (
    let column: number = Math.max(min, start)!;column < end; column++)
        {

    let fraction: number = (column -start | 0) /width;;
    

    let a: number = this.upper[i -1] +jr$l2i(jr$d2l(Math.round(fraction *(this.upper[i] -this.upper[i -1] | 0)))) | 0;;
    

    let b: number = this.lower[i -1] +jr$l2i(jr$d2l(Math.round(fraction *(this.lower[i] -this.lower[i -1] | 0)))) | 0;;
    
graphics.drawLine((left +column | 0), (top +a | 0), (left +column | 0), (top +b | 0));
    
}

}


                                    }
                                

                        if(this.outline < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
graphics.setColor(-16777216 | this.outline);
    




                        for (
    let offset: number = 0;offset < this.thickness; offset++)
        {




                        for (
    let i: number = 1;i < this.x.length; i++)
        {
graphics.drawLine((left +this.x[i -1] | 0), (top +this.upper[i -1] -offset | 0), (left +this.x[i] | 0), (top +this.upper[i] -offset | 0));
    
graphics.drawLine((left +this.x[i -1] | 0), (top +this.lower[i -1] +offset | 0), (left +this.x[i] | 0), (top +this.lower[i] +offset | 0));
    
}


    let last: number = this.x.length -1;;
    
graphics.drawLine((left +this.x[last] +offset | 0), (top +this.upper[last] | 0), (left +this.x[last] +offset | 0), (top +this.lower[last] | 0));
    
}

}


}
    static over(foreground: number, background: number): number{

    let front: number = foreground>>>24;;
    

    let back: number = (((background>>>24) *(255 -front) | 0) /255 | 0);;
    

                        if(back == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return foreground;
    

                                    }
                                

    let alpha: number = front +back | 0;;
    

    let result: number = alpha<<24;;
    




                        for (
    let shift: number = 0;shift <= 16; shift= shift +8 | 0)
        {

    let channel: number = jr$div(((foreground>>shift&255) *front +(background>>shift&255) *back) | 0, alpha);;
    
result= result | (channel<<shift);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return result;
    
}


    readonly logUtil: LogUtil = LogUtil.getInstance()!;

    public readonly animationListArray: BasicArrayList[] = 
                                                        [
                                                            new BasicArrayListD(),new BasicArrayListD(),new BasicArrayListD(),new BasicArrayListD(),new BasicArrayListD(),new BasicArrayListD(),new BasicArrayListD(),new BasicArrayListD(),new BasicArrayListD()
                                                        ];

    private readonly circularIndexUtil: CircularIndexUtil = CircularIndexUtil.createInstance(this.animationListArray!.length)!;

    public readonly colorAnimationInUseList: BasicArrayList = new BasicArrayListD();

    public readonly colorAnimationCacheList: BasicArrayList = new BasicArrayListD();

    public readonly aRetangleFilledAnimationInUseList: BasicArrayList = new BasicArrayListD();

    public readonly aRetangleFilledAnimationCacheList: BasicArrayList = new BasicArrayListD();

    public animationList: BasicArrayList = this.animationListArray[this.animationListArray!.length -1]!;

    private composite: number[] = [];

    paintStrokes(graphics: Graphics, list: BasicArrayList, start: number, x: number, y: number): number{

    let end: number = start;;
    

    let left: number = 2.147483647E9;;
    

    let top: number = 2.147483647E9;;
    

    let right: number = -2.147483648E9;;
    

    let bottom: number = -2.147483648E9;;
    

        while(end < list.size() && list.get(end) instanceof GDPrimitiveDrawing.Stroke)
        {

    let stroke = list.get(end) as Stroke;;
    

                        if(stroke.rectangle || stroke.outlineAlpha < 255 || (stroke.opacity == 255 && this.clearBetweenFrames) || stroke.thickness > 0 || stroke.fill < 0)
                        
                                    {
                                    break;

                    

                                    }
                                

    let radius: number = (stroke.circle ? stroke.size : ((stroke.size +1 | 0) /2 | 0));;
    

    let bx: number = (stroke.circle ? stroke.x1 : stroke.x2);;
    

    let by: number = (stroke.circle ? stroke.y1 : stroke.y2);;
    
left= Math.min(left, (x +Math.min(stroke.x1, bx) -radius | 0));
    
right= Math.max(right, (x +Math.max(stroke.x1, bx) +radius +1 | 0));
    
top= Math.min(top, (y +Math.min(stroke.y1, by) -radius | 0));
    
bottom= Math.max(bottom, (y +Math.max(stroke.y1, by) +radius +1 | 0));
    
end= end +1 | 0;
    
}


                        if(end <= (start +1 | 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return start;
    

                                    }
                                
left= Math.max(left, graphics.getClipX());
    
top= Math.max(top, graphics.getClipY());
    
right= Math.min(right, (graphics.getClipX() +graphics.getClipWidth() | 0));
    
bottom= Math.min(bottom, (graphics.getClipY() +graphics.getClipHeight() | 0));
    

    let width: number = right -left | 0;;
    

    let height: number = bottom -top | 0;;
    

                        if(width <= 0 || height <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return end;
    

                                    }
                                

                        if(this.composite.length < jr$imul(width, height))
                        
                                    {
                                    this.composite= new Array(jr$imul(width, height)).fill(0);
    

                                    }
                                
Arrays.fill(this.composite, 0, jr$imul(width, height), 0);
    




                        for (
    let i: number = start;i < end; i++)
        {

    let stroke = list.get(i) as Stroke;;
    
stroke.raster(this.composite, left, top, width, height, x, y);
    
}

graphics.drawRGB(this.composite, 0, width, left, top, width, height, true);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return end;
    
}


    private fill: number = 0xffffff;

    private outline: number= 0;

    clearBetweenFrames: boolean = true;

    private readonly strokes: ArrayList<Stroke> = new ArrayList();

    private strokeIndex: number= 0;

    private nextStroke: number= 0;

    public absolute: boolean= false;

    public filled: boolean = true;

    public fillOpacity: number = 255;

    public outlineSize: number = 1;

    public outlineOpacity: number = 255;

    public drawBand(x: number[], upper: number[], lower: number[]){

                        if(x.length < 2 || x.length != upper.length || x.length != lower.length)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.animationListArray[this.circularIndexUtil!.getIndex()]!.add(new GDPrimitiveDrawing.Band(x, upper, lower, this));
    
}


    public clearShapes(){
this.animationListArray[this.circularIndexUtil!.getIndex()]!.clear();
    
this.strokeIndex= this.nextStroke;
    
}


    public rectangle(x: number, y: number, x2: number, y2: number){
this.draw(false, x, y, x2, y2, 1);
    
this.strokes.get((this.strokeIndex -2 | 0))!.rectangle= true;
    
}


    public color(changeFill: boolean, value: number){

                        if(changeFill)
                        
                                    {
                                    this.fill= value;
    

                                    }
                                
                        else {
                            this.outline= value;
    

                        }
                            
}


    public draw(circle: boolean, x: number, y: number, endX: number, endY: number, size: number){

        while(this.strokes.length <= this.strokeIndex)
        {
this.strokes.add(new GDPrimitiveDrawing.Stroke());
    
}


    let stroke = this.strokes.get(this.strokeIndex)!;;
    
this.strokeIndex= this.strokeIndex +2 | 0;
    
stroke.circle= circle;
    
stroke.rectangle= false;
    
stroke.outlineAlpha= this.outlineOpacity;
    
stroke.x1= x;
    
stroke.y1= y;
    
stroke.x2= endX;
    
stroke.y2= endY;
    
stroke.size= Math.max(1, size);
    
stroke.fill= (this.filled ? this.fill :  -1);
    
stroke.opacity= this.fillOpacity;
    
stroke.outline= this.outline;
    
stroke.thickness= this.outlineSize;
    
this.animationListArray[this.circularIndexUtil!.getIndex()]!.add(stroke);
    
}


    public nextFrame(){

                        if(!this.clearBetweenFrames)
                        
                                    {
                                    this.animationList= this.animationListArray[this.circularIndexUtil!.getIndex()]!;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.nextStroke= this.nextStroke ^ 1;
    
this.strokeIndex= this.nextStroke;
    
this.animationList= this.animationListArray[this.circularIndexUtil!.getIndex()]!;
    
this.circularIndexUtil!.next();
    
this.animationListArray[this.circularIndexUtil!.getIndex()]!.clear();
    
this.colorAnimationCacheList!.addAllList(this.colorAnimationInUseList);
    
this.colorAnimationInUseList!.clear();
    
this.aRetangleFilledAnimationCacheList!.addAllList(this.aRetangleFilledAnimationInUseList);
    
this.aRetangleFilledAnimationInUseList!.clear();
    
}


    public addFillColor(basicColor: BasicColor){

                        if(this.colorAnimationCacheList!.size() == 0)
                        
                                    {
                                    
    let colorAnimation: Animation = new Animation();;
    
colorAnimation!.setBasicColorP(basicColor);
    
this.animationListArray[this.circularIndexUtil!.getIndex()]!.add(colorAnimation);
    
this.colorAnimationInUseList!.add(colorAnimation);
    

                                    }
                                
                        else {
                            
    let colorAnimation: Animation = this.colorAnimationCacheList!.removeAt((this.colorAnimationCacheList!.size() -1 | 0)) as Animation;;
    
colorAnimation!.setBasicColorP(basicColor);
    
this.animationListArray[this.circularIndexUtil!.getIndex()]!.add(colorAnimation);
    
this.colorAnimationInUseList!.add(colorAnimation);
    

                        }
                            
}


    public addFillRectangle(x: number, y: number, x2: number, y2: number){

                        if(this.aRetangleFilledAnimationCacheList!.size() == 0)
                        
                                    {
                                    
    let rectangleFilledAnimation: ARectangleFilledAnimation = new ARectangleFilledAnimation();;
    
rectangleFilledAnimation!.x= x;
    
rectangleFilledAnimation!.y= y;
    
rectangleFilledAnimation!.setWidth((x2 -x | 0));
    
rectangleFilledAnimation!.setHeight((y2 -y | 0));
    
this.animationListArray[this.circularIndexUtil!.getIndex()]!.add(rectangleFilledAnimation);
    
this.aRetangleFilledAnimationInUseList!.add(rectangleFilledAnimation);
    

                                    }
                                
                        else {
                            
    let rectangleFilledAnimation: ARectangleFilledAnimation = this.aRetangleFilledAnimationCacheList!.removeAt((this.aRetangleFilledAnimationCacheList!.size() -1 | 0)) as ARectangleFilledAnimation;;
    
rectangleFilledAnimation!.x= x;
    
rectangleFilledAnimation!.y= y;
    
rectangleFilledAnimation!.setWidth((x2 -x | 0));
    
rectangleFilledAnimation!.setHeight((y2 -y | 0));
    
this.animationListArray[this.circularIndexUtil!.getIndex()]!.add(rectangleFilledAnimation);
    
this.aRetangleFilledAnimationInUseList!.add(rectangleFilledAnimation);
    

                        }
                            
}


    public paintXY(graphics: Graphics, x: number, y: number){

    let animationList: BasicArrayList = this.animationList;;
    

    let size: number = animationList!.size()!;;
    




                        for (
    let index: number = 0;index < size; index++)
        {

                        if(animationList!.get(index) instanceof GDPrimitiveDrawing.Stroke)
                        
                                    {
                                    
    let end: number = this.paintStrokes(graphics, animationList, index, x, y)!;;
    

                        if(end > index)
                        
                                    {
                                    index= end -1 | 0;
    


                        continue

                                    }
                                

                                    }
                                
(animationList!.get(index) as Animation).paintXY(graphics, x, y);
    
}

}


    public paintThreedXYZ(graphics: Graphics, x: number, y: number, z: number){

    let animationList: BasicArrayList = this.animationList;;
    

    let size: number = animationList!.size()!;;
    

    let animation: Animation;;
    




                        for (
    let index: number = 0;index < size; index++)
        {
animation= animationList!.get(index) as Animation;
    
animation.paintThreedXYZ(graphics, x, y, z);
    
}

}


}

