
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
            import { Long } from '../../../../java/lang/Long.js';
        
import { IdentityHashMap } from '../../../../java/util/IdentityHashMap.js';
//not GWT import const IdentityHashMap

import { WeakHashMap } from '../../../../java/util/WeakHashMap.js';
//not GWT import const WeakHashMap

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

import { GDObject } from '../../../../org/allbinary/game/layout/GDObject.js';
//not GWT import const GDObject

//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
type BasicArrayList<T = any, U = any> = typeof BasicArrayList extends abstract new (...args: any[]) => infer Instance ? Instance : typeof BasicArrayList;

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //import { Bird } from './Bird.js';
//sameFolderImports - not GWT import - same folder const Bird

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$lmax(a: any, b: any): any { return a >= b ? a : b; }
function jr$null(): never { throw new TypeError('null'); }
function jr$num(a: any): any { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.doubleValue ? a.doubleValue() : a.longValue ? a.longValue() : a.valueOf(); }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
// Integrates one flock per object collection. All steering uses the same pre-step positions. 
export class GDFlock
            extends Object
         {
        

//inner= member=true isStatic=static
static Bird = class Bird
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    x: number= 0.0;

    y: number= 0.0;

    vx: number= 0.0;

    vy: number= 0.0;

    ax: number= 0.0;

    ay: number= 0.0;

    requestX: number= 0.0;

    requestY: number= 0.0;

    speed: number = 360;

    acceleration: number = 360;

    cohesion: number = 1;

    separation: number = 10;

    alignment: number = 1;

    cohesionRadius: number = 64;

    separationRadius: number = 32;

    alignmentRadius: number = 48;

    rotate: boolean = true;

    configured: boolean= false;

    changed: number= 0;

    point(dx: number, dy: number, weight: number){

    let length: number = Math.hypot(dx, dy)!;;
    

                        if(length > 0)
                        
                                    {
                                    this.requestX += weight *dx /length;
    
this.requestY += weight *dy /length;
    

                                    }
                                
}


    steer(neighbors: Bird[], size: number){

    let separateX: number = 0;;
    

    let separateY: number = 0;;
    

    let alignX: number = 0;;
    

    let alignY: number = 0;;
    

    let gatherX: number = 0;;
    

    let gatherY: number = 0;;
    

    let close: number = this.separationRadius *this.separationRadius;;
    

    let parallel: number = this.alignmentRadius *this.alignmentRadius;;
    

    let gather: number = this.cohesionRadius *this.cohesionRadius;;
    




                        for (
    let i: number = 0;i < size; i++)
        {

    let other = neighbors[i]!;;
    

                        if(other == this)
                        
                                    {
                                    

                        continue

                                    }
                                

    let dx: number = other.x -this.x;;
    

    let dy: number = other.y -this.y;;
    

    let distance: number = dx *dx +dy *dy;;
    

                        if(distance < close && distance > 0)
                        
                                    {
                                    separateX -= dx /distance;
    
separateY -= dy /distance;
    

                                    }
                                

                        if(distance < parallel)
                        
                                    {
                                    alignX += other.vx;
    
alignY += other.vy;
    

                                    }
                                

                        if(distance < gather)
                        
                                    {
                                    gatherX += dx;
    
gatherY += dy;
    

                                    }
                                
}

this.point(separateX, separateY, this.separation);
    
this.point(alignX, alignY, this.alignment);
    
this.point(gatherX, gatherY, this.cohesion);
    

    let desired: number = Math.hypot(this.requestX, this.requestY)!;;
    

    let factor: number = (desired > 0 ? this.speed /desired : 0);;
    
this.ax= this.requestX *factor -this.vx;
    
this.ay= this.requestY *factor -this.vy;
    

    let length: number = Math.hypot(this.ax, this.ay)!;;
    

                        if(length > this.acceleration)
                        
                                    {
                                    this.ax *= this.acceleration /length;
    
this.ay *= this.acceleration /length;
    

                                    }
                                
this.requestX= 0;
    
this.requestY= 0;
    
}


                //@Throws(Exception.constructor)
            
    move(layer: GDGameLayer, seconds: number){

    let oldX: number = this.vx;;
    

    let oldY: number = this.vy;;
    
this.vx += this.ax *seconds;
    
this.vy += this.ay *seconds;
    

    let length: number = Math.hypot(this.vx, this.vy)!;;
    

                        if(length > this.speed)
                        
                                    {
                                    this.vx *= this.speed /length;
    
this.vy *= this.speed /length;
    

                                    }
                                
this.x += (oldX +this.vx) *seconds *0.5;
    
this.y += (oldY +this.vy) *seconds *0.5;
    

    let anyType: GDObject = layer.gdObject;;
    
anyType!.setX$overload2(jr$l2i(jr$d2l(Math.round(this.x))));
    
anyType!.setY$overload2(jr$l2i(jr$d2l(Math.round(this.y))));
    

                        if(this.rotate && length > 0)
                        
                                    {
                                    
    let heading: number = (Math.floorMod(jr$l2i(jr$d2l(Math.round(Math.toDegrees(Math.atan2(this.vy, this.vx))))), 360) << 16 >> 16);;
    

                        if(layer.worldImage!.length > 0)
                        
                                    {
                                    anyType!.setAngle$overload1(heading);
    

                                    }
                                
                        else {
                            anyType!.setAngle$overload2(heading, layer);
    

                        }
                            

                                    }
                                
layer.updatePosition();
    
}


}
    static settingMask(key: string): number{



        switch (key) {
            case "MaxSpeed": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 1;
    
}
case "MaxAcceleration": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 2;
    
}
case "AlignmentWeight": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 4;
    
}
case "SeparationWeight": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 8;
    
}
case "CohesionWeight": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 16;
    
}
case "AlignmentRadius": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 32;
    
}
case "SeparationRadius": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 64;
    
}
case "CohesionRadius": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 128;
    
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    
}

        }       
        
    
}


    static apply(bird: Bird, key: string, value: number){



        switch (key) {
            case "MaxSpeed": {bird.speed= Math.max(0, value);
    
break;

                    
}
case "MaxAcceleration": {bird.acceleration= Math.max(0, value);
    
break;

                    
}
case "AlignmentWeight": {bird.alignment= value;
    
break;

                    
}
case "SeparationWeight": {bird.separation= value;
    
break;

                    
}
case "CohesionWeight": {bird.cohesion= value;
    
break;

                    
}
case "AlignmentRadius": {bird.alignmentRadius= Math.max(0, value);
    
break;

                    
}
case "SeparationRadius": {bird.separationRadius= Math.max(0, value);
    
break;

                    
}
case "CohesionRadius": {bird.cohesionRadius= Math.max(0, value);
    
break;

                    
}

        }       
        
    
}


    private readonly flock: WeakHashMap<GDGameLayer, Bird> = new WeakHashMap();

    private readonly stepped: IdentityHashMap<BasicArrayList, Long> = new IdentityHashMap();

    private birds: Bird[] = [];

    bird(layer: GDGameLayer): Bird{

                        if(!this.flock.containsKey(layer))
                        
                                    {
                                    
    let bird = new GDFlock.Bird();;
    
bird.x= layer.getXP();
    
bird.y= layer.getYP();
    
this.flock.put(layer, bird);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.flock.get(layer);;
    
}


    set(layer: GDGameLayer, key: string, value: number){

    let bird = this.bird(layer)!;;
    
bird.changed= bird.changed | GDFlock.settingMask(key);
    
GDFlock.apply(bird, key, value);
    
}


    public needsConfiguration(layer: GDGameLayer): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return !this.bird(layer)!.configured;
    
}


    public initial(layer: GDGameLayer, key: string, value: number){

    let bird = this.bird(layer)!;;
    

                        if((bird.changed&GDFlock.settingMask(key)) == 0)
                        
                                    {
                                    GDFlock.apply(bird, key, value);
    

                                    }
                                
}

seek(...args: any[]): any {
   
   
    if (args.length === 4 && typeof args[1] === 'number' && typeof args[2] === 'number' && typeof args[3] === 'number') return this.seek$overload2(args[0], args[1], args[2], args[3]);
   
    if (args.length === 3 && typeof args[2] === 'number') return this.seek$overload1(args[0], args[1], args[2]);
   
   throw new TypeError('No matching overload: seek'); }
  
    seek$overload1(layer: GDGameLayer, target: GDGameLayer, weight: number){
this.seek$overload2(layer, target.gdObject!.CenterX(), target.gdObject!.CenterY(), weight);
    
}


    seek$overload2(layer: GDGameLayer, x: number, y: number, weight: number){
this.bird(layer)!.point(x -layer.gdObject!.CenterX(), y -layer.gdObject!.CenterY(), weight);
    
}


    avoid(layer: GDGameLayer, x: number, y: number, radius: number, weight: number){

    let bird = this.bird(layer)!;;
    

    let speed: number = Math.hypot(bird.vx, bird.vy)!;;
    

                        if(speed == 0 || radius <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let dx: number = x -layer.gdObject!.CenterX();;
    

    let dy: number = y -layer.gdObject!.CenterY();;
    

    let distance: number = (bird.vy *dx -bird.vx *dy) /speed;;
    

                        if(distance > 0 && distance < radius)
                        
                                    {
                                    bird.point( -dy, dx, weight);
    

                                    }
                                
                             else 
                        if(distance < 0 && distance >   -radius)
                        
                                    {
                                    bird.point(dy,  -dx, weight);
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    public step(layers: BasicArrayList, frame: number, elapsed: number, rotate: boolean){

                        if(this.stepped.containsKey(layers) && jr$num(this.stepped.get(layers)) == frame)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.stepped.put(layers, frame);
    

    let size: number = layers.size()!;;
    

                        if(this.birds.length < size)
                        
                                    {
                                    this.birds= new Array(size).fill(null);
    

                                    }
                                




                        for (
    let i: number = 0;i < size; i++)
        {

    let layer: GDGameLayer = layers.get(i) as GDGameLayer;;
    

    let bird = this.bird(layer)!;;
    

                        if(layer.getXP() != jr$d2l(Math.round(bird.x)))
                        
                                    {
                                    bird.x= layer.getXP();
    

                                    }
                                

                        if(layer.getYP() != jr$d2l(Math.round(bird.y)))
                        
                                    {
                                    bird.y= layer.getYP();
    

                                    }
                                
bird.rotate= rotate;
    
bird.configured= true;
    
this.birds[i]= bird;
    
}





                        for (
    let i: number = 0;i < size; i++)
        {
this.birds[i]!.steer(this.birds, size);
    
}


    let seconds: number = Number(jr$lmax(0, elapsed)) *0.001;;
    




                        for (
    let i: number = 0;i < size; i++)
        {
this.birds[i]!.move(layers.get(i) as GDGameLayer, seconds);
    
}

}


    remove(layer: GDGameLayer){
this.flock.remove(layer);
    
}


    clear(){
this.flock.clear();
    
this.stepped.clear();
    
this.birds= [];
    
}


}

