
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
            import { Integer } from '../../../../java/lang/Integer.js';
        
            //import { Double } from '../../../../java/lang/Double.js';
            const Double = (globalThis.java?.lang?.Double ?? class {}) as typeof globalThis.java.lang.Double;
        
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { IdentityHashMap } from '../../../../java/util/IdentityHashMap.js';
//not GWT import const IdentityHashMap

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

import { GDObject } from '../../../../org/allbinary/game/layout/GDObject.js';
//not GWT import const GDObject

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //import { Body } from './Body.js';
//sameFolderImports - not GWT import - same folder const Body
import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
//import { Profile } from './Profile.js';
//sameFolderImports - not GWT import - same folder const Profile

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$lmin(a: any, b: any): any { return a <= b ? a : b; }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
// Fixed-step ground and air motion on a Tiled polygon profile. 
export class GDHedgehogMotion
            extends Object
         {
        

//inner= member=true isStatic=static
static Body = class Body
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    x: number= 0.0;

    y: number= 0.0;

    vx: number= 0.0;

    vy: number= 0.0;

    grounded: boolean= false;

    placed: boolean= false;

    left: boolean= false;

    right: boolean= false;

    jump: boolean= false;

    previousJump: boolean= false;

 constructor (layer: GDGameLayer){

            super();
        this.x= layer.getXP();
    
this.y= layer.getYP();
    
}


}
//inner= member=true isStatic=static
static Profile = class Profile
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    private readonly edges: ArrayList<number[]> = new ArrayList();

public constructor (encoded: string){

            super();
        
    let index: number = 0;;
    

        while(index < encoded.length)
        {

    let edge: number[] = new Array(4).fill(0);;
    




                        for (
    let i: number = 0;i < edge.length; i++)
        {

    let end: number = encoded.indexOf(',', index)!;;
    
edge[i]= Integer.parseInt(encoded.substring(index, end));
    
index= end +1 | 0;
    
}

this.edges.add(edge);
    
}

}


    support(x: number, bottom: number, above: number, below: number): number{

    let nearest: number = Infinity;;
    




                        for (
    let i: number = 0;i < this.edges.length; i++)
        {

    let edge: number[] = this.edges.get(i)!;;
    

                        if(x < edge[0] || x >= edge[2])
                        
                                    {
                                    

                        continue

                                    }
                                

    let y: number = edge[1] +(x -edge[0]) *(edge[3] -edge[1] | 0) /(edge[2] -edge[0] | 0);;
    

                        if(bottom -above <= y && y <= bottom +below)
                        
                                    {
                                    nearest= Math.min(nearest, y);
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return nearest;
    
}


}
    static approach(value: number, target: number, change: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (value < target ? Math.min(target, value +change) : Math.max(target, value -change));
    
}


    private readonly bodies: IdentityHashMap<GDGameLayer, Body> = new IdentityHashMap();

    body(layer: GDGameLayer): Body{

                        if(!this.bodies.containsKey(layer))
                        
                                    {
                                    this.bodies.put(layer, new GDHedgehogMotion.Body(layer));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.bodies.get(layer);;
    
}


    reset(){
this.bodies.clear();
    
}


    control(layer: GDGameLayer, control: string){

    let body = this.body(layer)!;;
    

                        if(("Left" === control))
                        
                                    {
                                    body.left= true;
    

                                    }
                                
                             else 
                        if(("Right" === control))
                        
                                    {
                                    body.right= true;
    

                                    }
                                
                             else 
                        if(("Jump" === control))
                        
                                    {
                                    body.jump= true;
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    public step(layer: GDGameLayer, state: GDInstructionState, profile: Profile, milliseconds: number, name: string, controls: boolean, gravity: number, jump: number, maxSpeed: number, fallLimit: number, acceleration: number, airAcceleration: number, friction: number, braking: number, jumpReducer: number, originToFoot: number, sensor: number){

    let body = this.body(layer)!;;
    

    let anyType: GDObject = layer.gdObject;;
    

    let foot: number = anyType!.height;;
    

                        if(controls)
                        
                                    {
                                    body.left= !!(body.left | state.held("Left"));
    
body.right= !!(body.right | state.held("Right"));
    
body.jump= !!(body.jump | state.held("Space"));
    

                                    }
                                

                        if(jr$d2l(Math.round(body.x)) != layer.getXP() || jr$d2l(Math.round(body.y)) != layer.getYP())
                        
                                    {
                                    body.x= layer.getXP();
    
body.y= layer.getYP();
    
body.grounded= false;
    

                                    }
                                

                        if(!body.placed)
                        
                                    {
                                    body.y -= foot -originToFoot;
    
body.placed= true;
    

                                    }
                                

    let direction: number = ((body.right ? 1 : 0)) -((body.left ? 1 : 0)) | 0;;
    

                        if(!body.jump && body.previousJump && body.vy <   -jump *jumpReducer)
                        
                                    {
                                    body.vy=  -jump *jumpReducer;
    

                                    }
                                

    let steps: number = Math.max(1, jr$d2i(Math.ceil(Number(jr$lmin(100, milliseconds)) /8.0)))!;;
    

    let dt: number = Number(jr$lmin(100, milliseconds)) *0.001 /steps;;
    




                        for (
    let i: number = 0;i < steps; i++)
        {

    let bottom: number = body.y +foot;;
    

    let rate: number = (body.grounded ? ((direction == 0 ? friction : ((body.vx *direction < 0 ? braking : acceleration)))) : airAcceleration);;
    

                        if(direction != 0 || body.grounded)
                        
                                    {
                                    body.vx= GDHedgehogMotion.approach(body.vx, direction *maxSpeed, rate *dt);
    

                                    }
                                

                        if(body.grounded && body.jump &&  !body.previousJump)
                        
                                    {
                                    body.vy=  -jump;
    
body.grounded= false;
    

                                    }
                                

    let dx: number = body.vx *dt;;
    
body.x += dx;
    
body.vy= Math.min(fallLimit, body.vy +gravity *dt);
    

    let dy: number = body.vy *dt;;
    

    let snap: number = (body.grounded ? Math.max(3, Math.abs(dx) +1) : 1);;
    

    let surface: number = profile.support(body.x +sensor, bottom, snap, Math.max(snap, dy))!;;
    

                        if(body.vy >= 0 && Double.isFinite(surface))
                        
                                    {
                                    body.y= surface -foot;
    
body.vy= 0;
    
body.grounded= true;
    

                                    }
                                
                        else {
                            body.grounded= false;
    
body.y += dy;
    

                        }
                            
}

anyType!.setX$overload2(jr$l2i(jr$d2l(Math.round(body.x))));
    
anyType!.setY$overload2(jr$l2i(jr$d2l(Math.round(body.y))));
    
layer.updatePosition();
    

    let prefix: string = "__behavior." +name +".";;
    
state.variables.set(anyType, prefix +"GroundSpeed", body.vx);
    
state.variables.set(anyType, prefix +"SpeedX", body.vx);
    
state.variables.set(anyType, prefix +"SpeedY", body.vy);
    
state.variables.set(anyType, prefix +"IsOnFloor", body.grounded);
    
state.variables.set(anyType, prefix +"IsJumping", !body.grounded && body.vy < 0);
    
state.variables.set(anyType, prefix +"IsLeftKeyPressed", body.left);
    
state.variables.set(anyType, prefix +"IsRightKeyPressed", body.right);
    
body.previousJump= body.jump;
    
body.left= false;
    
body.right= false;
    
body.jump= false;
    
}


}

