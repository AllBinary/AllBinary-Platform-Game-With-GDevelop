
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { IdentityHashMap } from '../../../../java/util/IdentityHashMap.js';
//not GWT import const IdentityHashMap

import { WeakHashMap } from '../../../../java/util/WeakHashMap.js';
//not GWT import const WeakHashMap

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

import { GDMutableGrid } from '../../../../org/allbinary/game/layer/GDMutableGrid.js';
//not GWT import const GDMutableGrid

import { GDPrimitiveDrawing } from '../../../../org/allbinary/game/layer/GDPrimitiveDrawing.js';
//not GWT import const GDPrimitiveDrawing

import { GDMarchingField } from '../../../../org/allbinary/game/layer/GDMarchingField.js';
//not GWT import const GDMarchingField

//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
type BasicArrayList<T = any, U = any> = typeof BasicArrayList extends abstract new (...args: any[]) => infer Instance ? Instance : typeof BasicArrayList;

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //import { Body } from './Body.js';
//sameFolderImports - not GWT import - same folder const Body
import { GDPlatformerTrajectory } from './GDPlatformerTrajectory.js';
//sameFolderImports - not GWT import - same folder const GDPlatformerTrajectory
import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
const jr$fround = globalThis.Math.fround;
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$lmax(a: any, b: any): any { return a >= b ? a : b; }
function jr$lmin(a: any, b: any): any { return a <= b ? a : b; }
function jr$long(a: any): any { const b = (globalThis as any).BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lsub(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a - b; if (jr$safe(c)) return c; } return jr$long(jr$big(a) - jr$big(b)); }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$seqi(a: any, b: any): boolean { return b != null && a.length === b.length && (a === b || a.toUpperCase().toLowerCase() === b.toUpperCase().toLowerCase()); }
// Rectangular GDevelop platforms and per-instance motion in scene coordinates. 
export class GDPlatformMotion
            extends Object
         {
        

//inner= member=true isStatic=static
static Body = class Body
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    private controls: string[] = [];

    vx: number= 0.0;

    vy: number= 0.0;

    remainderX: number= 0.0;

    remainderY: number= 0.0;

    grounded: boolean= false;

    footOrigin: boolean= false;

    graceMillis: number =  -1;

    remainingMillis: number= 0;

    initialStep: boolean = true;

    paused: boolean= false;

    canJump: boolean = true;

    jump: boolean= false;

    jumpHeld: boolean= false;

    touchJumpHeld: boolean= false;

    jumpSpeed: number= 0.0;

    customJumpSpeed: boolean= false;

    evaluator: boolean= false;

    customSustain: boolean= false;

    gravity: number = 1000;

    maxFall: number = 700;

    customGravity: boolean= false;

    customMaxFall: boolean= false;

    flightTime: number= 0.0;

    flightSpeed: number= 0.0;

    flightSustain: number= 0.0;

    sustainLeft: number= 0.0;

    sustainDuration: number= 0.0;

    diving: boolean= false;

    requestDive: boolean= false;

    dashHeld: boolean= false;

    dashing: boolean= false;

    dashReady: boolean = true;

    facing: number = 1;

    dashTime: number= 0.0;

    dashInitial: number= 0.0;

    dashAcceleration: number= 0.0;

    dashMax: number= 0.0;

    dashGravity: number= 0.0;

    minDuration: number= 0.0;

    maxDuration: number= 0.0;

    diveSpeed: number= 0.0;

    diveGravity: number= 0.0;

    diveLimit: number= 0.0;

    move: number= 0;

    speedLimit: number =  -1;

    maxSpeed: number= 0.0;

    ignoreControls: boolean= false;

    jumpThrough: boolean= false;

    climbing: boolean= false;

    grabLadder: boolean= false;

    climb: number= 0;

}
    private static readonly WHOLE_OBJECT: number[] = [];

    private readonly bodies: WeakHashMap<GDGameLayer, Body> = new WeakHashMap();

    private readonly bounds: IdentityHashMap<BasicArrayList, number[]> = new IdentityHashMap();

    private readonly surfaces: ArrayList<BasicArrayList> = new ArrayList();

    private readonly ladders: ArrayList<BasicArrayList> = new ArrayList();

    body(layer: GDGameLayer): Body{

                        if(!this.bodies.containsKey(layer))
                        
                                    {
                                    this.bodies.put(layer, new GDPlatformMotion.Body());
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.bodies.get(layer);;
    
}


    reset(){
this.surfaces.clear();
    
this.ladders.clear();
    
this.bodies.clear();
    
this.bounds.clear();
    
}


    public beginFrame(){
this.surfaces.clear();
    
this.ladders.clear();
    
}

addLadders(...args: any[]): any {
   
   
    if (args.length === 1) return this.addLadders$overload1(args[0]);
   
    if (args.length === 2) return this.addLadders$overload2(args[0], args[1]);
   
   throw new TypeError('No matching overload: addLadders'); }
  
    public addLadders$overload1(platforms: BasicArrayList){
this.ladders.add(platforms);
    
}


    public addLadders$overload2(platforms: BasicArrayList, rectangles: number[]){
this.addLadders$overload1(platforms);
    
this.bounds.put(platforms, rectangles);
    
}


                //@Throws(Exception.constructor)
            
    public addJumpThroughTiles(platforms: BasicArrayList, rectangles: number[]){
this.addSurfaces$overload2(platforms, rectangles);
    




                        for (
    let i: number = 0;i < platforms.size(); i++)
        {
this.jumpThrough(platforms.get(i) as GDGameLayer, true);
    
}

}


    onLadder(layer: GDGameLayer): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.body(layer)!.climbing;
    
}


                //@Throws(Exception.constructor)
            
    nearLadder(layer: GDGameLayer): boolean{

    let mid: number = layer.getXP() +(layer.gdObject!.width /2 | 0) | 0;;
    

                        for (const list of this.ladders)
        {




                        for (
    let i: number = 0;i < list.size(); i++)
        {

    let ladder: GDGameLayer = list.get(i) as GDGameLayer;;
    

                        if(ladder.isDestroyed())
                        
                                    {
                                    

                        continue

                                    }
                                

                        if(this.bounds.containsKey(list))
                        
                                    {
                                    
    let rectangles: number[] = this.bounds.get(list)!;;
    




                        for (
    let r: number = 0;r < rectangles.length; r= r +4 | 0)
        {

    let left: number = ladder.getXP() +rectangles[r] | 0;;
    

    let top: number = ladder.getYP() +rectangles[r +1] | 0;;
    

                        if(mid >= left && mid < (left +rectangles[r +2] | 0) && layer.getY2() > top && layer.getYP() < (top +rectangles[r +3] | 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                
}



                        continue

                                    }
                                

                        if(mid >= ladder.getXP() && mid < ladder.getX2() && layer.getY2() > ladder.getYP() && layer.getYP() < ladder.getY2())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}

addSurfaces(...args: any[]): any {
   
   
    if (args.length === 1) return this.addSurfaces$overload1(args[0]);
   
    if (args.length === 2) return this.addSurfaces$overload2(args[0], args[1]);
   
   throw new TypeError('No matching overload: addSurfaces'); }
  
    public addSurfaces$overload1(platforms: BasicArrayList){
this.surfaces.add(platforms);
    
}


    contains(target: GDGameLayer, x: number, y: number): boolean{

                        for (const list of this.bounds.keySet())
        {

                        if(!list.contains(target))
                        
                                    {
                                    

                        continue

                                    }
                                

    let rectangles: number[] = this.bounds.get(list)!;;
    




                        for (
    let r: number = 0;r < rectangles.length; r= r +4 | 0)
        {

    let left: number = target.getXP() +rectangles[r] | 0;;
    

    let top: number = target.getYP() +rectangles[r +1] | 0;;
    

                        if(x >= left && x < (left +rectangles[r +2] | 0) && y >= top && y < (top +rectangles[r +3] | 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return x >= target.getXP() && x < target.getX2() && y >= target.getYP() && y < target.getY2();
    
}


    public addSurfaces$overload2(platforms: BasicArrayList, rectangles: number[]){
this.addSurfaces$overload1(platforms);
    
this.bounds.put(platforms, rectangles);
    
}


    falling(layer: GDGameLayer): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.body(layer)!.vy > 0;
    
}


    grounded(layer: GDGameLayer): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.body(layer)!.grounded;
    
}


    public markFootOrigin(layer: GDGameLayer){
this.body(layer)!.footOrigin= true;
    
}


    canJump(layer: GDGameLayer): boolean{

    let body = this.body(layer)!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return !body.paused && (body.canJump || body.remainingMillis > 0);
    
}


    allowJump(layer: GDGameLayer){
this.body(layer)!.canJump= true;
    
}

jumpSpeed(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[1] === 'number') return this.jumpSpeed$overload2(args[0], args[1]);
   
    if (args.length === 1) return this.jumpSpeed$overload1(args[0]);
   
   throw new TypeError('No matching overload: jumpSpeed'); }
  
    jumpSpeed$overload1(layer: GDGameLayer): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.body(layer)!.jumpSpeed;
    
}


                //@Throws(Exception.constructor)
            
    public configureEvaluator(characters: BasicArrayList, gravity: number, maxFall: number, maxSpeed: number, sustain: number, height: number){




                        for (
    let index: number = 0;index < characters.size(); index++)
        {

    let layer: GDGameLayer = characters.get(index) as GDGameLayer;;
    

    let body = this.body(layer)!;;
    

                        if(body.evaluator)
                        
                                    {
                                    

                        continue

                                    }
                                
body.evaluator= true;
    
body.gravity= gravity;
    
body.maxFall= maxFall;
    
body.maxSpeed= maxSpeed;
    
this.setJumpSustain(layer, sustain);
    
this.jumpHeight(layer, height);
    
}

}

gravity(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[1] === 'number') return this.gravity$overload2(args[0], args[1]);
   
    if (args.length === 1) return this.gravity$overload1(args[0]);
   
   throw new TypeError('No matching overload: gravity'); }
  
    gravity$overload1(layer: GDGameLayer): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.body(layer)!.gravity;
    
}

maxFall(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[1] === 'number') return this.maxFall$overload2(args[0], args[1]);
   
    if (args.length === 1) return this.maxFall$overload1(args[0]);
   
   throw new TypeError('No matching overload: maxFall'); }
  
    maxFall$overload1(layer: GDGameLayer): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.body(layer)!.maxFall;
    
}

sustain(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[1] === 'number') return this.sustain$overload2(args[0], args[1]);
   
    if (args.length === 1) return this.sustain$overload1(args[0]);
   
   throw new TypeError('No matching overload: sustain'); }
  
    sustain$overload1(layer: GDGameLayer): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.body(layer)!.sustainDuration;
    
}


    gravity$overload2(layer: GDGameLayer, value: number){

    let body = this.body(layer)!;;
    
body.gravity= Math.max(0, value);
    
body.customGravity= true;
    
}


    maxFall$overload2(layer: GDGameLayer, value: number){

    let body = this.body(layer)!;;
    
body.maxFall= Math.max(0, value);
    
body.customMaxFall= true;
    
}


    sustain$overload2(layer: GDGameLayer, value: number){

    let body = this.body(layer)!;;
    
body.sustainDuration= Math.max(0, value);
    
body.customSustain= true;
    
}


    jumpHeight(layer: GDGameLayer, height: number){

    let body = this.body(layer)!;;
    
this.jumpSpeed$overload2(layer, GDPlatformerTrajectory.speedForHeight(height, body.sustainDuration, body.gravity, body.maxFall));
    
}


    drawJump(layer: GDGameLayer, painter: GDPrimitiveDrawing){

    let body = this.body(layer)!;;
    

    let frequency: number = 30;;
    

    let samples: number = 3 *frequency;;
    

    let x: number[] = new Array(samples).fill(0);;
    

    let held: number[] = new Array(samples).fill(0);;
    

    let released: number[] = new Array(samples).fill(0);;
    

    let speed: number = this.maximumSpeed(layer)!;;
    




                        for (
    let index: number = 0;index < samples; index++)
        {

    let time: number = index /frequency;;
    
x[index]= jr$l2i(jr$d2l(Math.round(speed *time)));
    
held[index]= jr$l2i(jr$d2l(Math.round(GDPlatformerTrajectory.jumpY(time, body.sustainDuration, body.jumpSpeed, body.gravity, body.maxFall))));
    
released[index]= jr$l2i(jr$d2l(Math.round(GDPlatformerTrajectory.jumpY(time, 0, body.jumpSpeed, body.gravity, body.maxFall))));
    
}

painter.drawBand(x, held, released);
    
}


    evaluateJump(layer: GDGameLayer, property: string, value: number, sustain: number): number{

    let body = this.body(layer)!;;
    

    let speed: number = body.jumpSpeed;;
    

                        if((property === "JumpY"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDPlatformerTrajectory.jumpY(value, sustain, speed, body.gravity, body.maxFall);;
    

                                    }
                                

                        if((property === "JumpPeakTime") || (property === "JumpPeakY"))
                        
                                    {
                                    
    let peak: number = GDPlatformerTrajectory.peakTime(sustain, speed, body.gravity, body.maxFall)!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ((property === "JumpPeakTime") ? peak : GDPlatformerTrajectory.jumpY(peak, sustain, speed, body.gravity, body.maxFall));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDPlatformerTrajectory.crossingTime(value, (property === "JumpDownTime"), sustain, speed, body.gravity, body.maxFall);;
    
}


    jumpSpeed$overload2(layer: GDGameLayer, value: number){

    let body = this.body(layer)!;;
    
body.jumpSpeed= Math.max(0, value);
    
body.customJumpSpeed= true;
    
}


    public coyoteTime(layer: GDGameLayer, seconds: number){

    let body = this.body(layer)!;;
    

                        if(body.initialStep)
                        
                                    {
                                    body.canJump= false;
    

                                    }
                                
body.graceMillis= jr$lmax(0, jr$d2l(Math.round(seconds *1000)));
    
}


    canCoyoteJump(layer: GDGameLayer): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.body(layer)!.remainingMillis > 0;
    
}


    jumping(layer: GDGameLayer): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return !this.onLadder(layer) && this.body(layer)!.vy < 0;
    
}


    hasBodies(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return !this.bodies.isEmpty();
    
}


    usesLayerBounds(layer: GDGameLayer): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.bodies.containsKey(layer) && this.body(layer)!.maxSpeed > 0;
    
}


    horizontalSpeed(layer: GDGameLayer): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.body(layer)!.vx;
    
}


    moving(layer: GDGameLayer): boolean{

    let body = this.body(layer)!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return body.vx != 0 || body.vy != 0 || body.move != 0;
    
}


    movingEvenALittle(layer: GDGameLayer): boolean{

    let body = this.body(layer)!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return body.vx != 0 || body.vy != 0;
    
}


    setMaximumSpeed(layer: GDGameLayer, value: number){
this.body(layer)!.speedLimit= Math.max(0, value);
    
}


    maximumSpeed(layer: GDGameLayer): number{

    let body = this.body(layer)!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (body.speedLimit >= 0 ? body.speedLimit : body.maxSpeed);
    
}


    ignoreControls(layer: GDGameLayer, ignore: boolean){
this.body(layer)!.ignoreControls= ignore;
    
}


    jumpThrough(layer: GDGameLayer, jumpThrough: boolean){
this.body(layer)!.jumpThrough= jumpThrough;
    
}


    active(layer: GDGameLayer, active: boolean){
this.body(layer)!.paused= !active;
    
}


    public configureDive(layer: GDGameLayer, speed: number, gravity: number, limit: number){

    let body = this.body(layer)!;;
    
body.diveSpeed= speed;
    
body.diveGravity= gravity;
    
body.diveLimit= limit;
    
}


    public configureDash(layer: GDGameLayer, initial: number, acceleration: number, maximum: number, gravity: number, minimumTime: number, maximumTime: number){

    let body = this.body(layer)!;;
    
body.dashInitial= initial;
    
body.dashAcceleration= acceleration;
    
body.dashMax= maximum;
    
body.dashGravity= gravity;
    
body.minDuration= minimumTime;
    
body.maxDuration= maximumTime;
    
}


    dash(layer: GDGameLayer){
this.body(layer)!.dashHeld= true;
    
}


    dive(layer: GDGameLayer){

    let body = this.body(layer)!;;
    

                        if(!body.paused &&  !body.grounded &&  !body.diving && body.vy != 0)
                        
                                    {
                                    body.requestDive= true;
    

                                    }
                                
}


    public setJumpSustain(layer: GDGameLayer, seconds: number){

    let body = this.body(layer)!;;
    

                        if(!body.customSustain)
                        
                                    {
                                    body.sustainDuration= Math.max(0, seconds);
    

                                    }
                                
}


    mapControls(layer: GDGameLayer, up: string, left: string, down: string, right: string, jump: string){
this.body(layer)!.controls= [
up,left,down,right,jump
                                                ];
    
}


    public remappedControls(layer: GDGameLayer, state: GDInstructionState, defaults: boolean){

    let body = this.body(layer)!;;
    

                        if(body.controls.length == 0)
                        
                                    {
                                    
                        if(defaults)
                        
                                    {
                                    this.defaultControls(layer, state);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(body.ignoreControls || body.paused)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(state.held(body.controls[0]!))
                        
                                    {
                                    this.control(layer, "Up");
    

                                    }
                                

                        if(state.held(body.controls[1]!))
                        
                                    {
                                    this.control(layer, "Left");
    

                                    }
                                

                        if(state.held(body.controls[2]!))
                        
                                    {
                                    this.control(layer, "Down");
    

                                    }
                                

                        if(state.held(body.controls[3]!))
                        
                                    {
                                    this.control(layer, "Right");
    

                                    }
                                
body.jumpHeld= state.held(body.controls[4]!);
    

                        if(state.justPressed(body.controls[4]!))
                        
                                    {
                                    this.control(layer, "Jump");
    

                                    }
                                
}


    public defaultControls(layer: GDGameLayer, state: GDInstructionState){

    let body = this.body(layer)!;;
    

                        if(body.ignoreControls || body.paused)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(!this.ladders.isEmpty())
                        
                                    {
                                    
                        if(state.held("Up"))
                        
                                    {
                                    this.control(layer, "Up");
    

                                    }
                                

                        if(state.held("Down"))
                        
                                    {
                                    this.control(layer, "Down");
    

                                    }
                                

                                    }
                                

                        if(state.held("Left"))
                        
                                    {
                                    this.control(layer, "Left");
    

                                    }
                                

                        if(state.held("Right"))
                        
                                    {
                                    this.control(layer, "Right");
    

                                    }
                                
body.jumpHeld= state.held("Space") || state.held("Up") || state.held("LShift");
    

                        if(state.justPressed("Space") || state.justPressed("Up") || state.justPressed("LShift"))
                        
                                    {
                                    this.control(layer, "Jump");
    

                                    }
                                
}


    public touchControls(layer: GDGameLayer, state: GDInstructionState, mapper: string, sticks: BasicArrayList, buttons: BasicArrayList){

    let body = this.body(layer)!;;
    

                        if(body.paused ||  !state.enabled(layer, mapper))
                        
                                    {
                                    body.touchJumpHeld= false;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                




                        for (
    let i: number = 0;i < sticks.size(); i++)
        {

    let stick: GDGameLayer = sticks.get(i) as GDGameLayer;;
    

                        if(state.joystick(stick, false) <= 0.2)
                        
                                    {
                                    

                        continue

                                    }
                                

    let direction: number = state.joystick(stick, true)!;;
    

    let angle: number = Math.abs(direction)!;;
    

                        if(angle < 67.5)
                        
                                    {
                                    this.control(layer, "Right");
    

                                    }
                                

                        if(angle > 112.5)
                        
                                    {
                                    this.control(layer, "Left");
    

                                    }
                                

                        if(!this.ladders.isEmpty() && angle > 22.5 && angle < 157.5)
                        
                                    {
                                    this.control(layer, (direction < 0 ? "Up" : "Down"));
    

                                    }
                                
break;

                    
}


    let pressed: boolean = state.pressingAny(buttons)!;;
    

                        if(pressed &&  !body.touchJumpHeld)
                        
                                    {
                                    this.control(layer, "Jump");
    

                                    }
                                
body.touchJumpHeld= pressed;
    
body.jumpHeld= !!(body.jumpHeld | pressed);
    
}


    control(layer: GDGameLayer, command: string){

    let body = this.body(layer)!;;
    

                        if(jr$seqi("Jump", command))
                        
                                    {
                                    body.jump= true;
    
body.jumpHeld= true;
    

                                    }
                                

                        if(jr$seqi("Ladder", command))
                        
                                    {
                                    body.grabLadder= true;
    

                                    }
                                

                        if(jr$seqi("Up", command))
                        
                                    {
                                    body.climb=  -1;
    

                                    }
                                

                        if(jr$seqi("Down", command))
                        
                                    {
                                    body.climb= 1;
    

                                    }
                                

                        if(jr$seqi("Right", command))
                        
                                    {
                                    body.move= body.move +1 | 0;
    

                                    }
                                

                        if(jr$seqi("Left", command))
                        
                                    {
                                    body.move= body.move -1 | 0;
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    public step(layer: GDGameLayer, elapsed: number, gravity: number, maxFall: number, jump: number, maxSpeed: number, acceleration: number, deceleration: number){

                        if(elapsed <= 0 || layer.isDestroyed())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let body = this.body(layer)!;;
    

                        if(!body.customJumpSpeed)
                        
                                    {
                                    body.jumpSpeed= jump;
    

                                    }
                                

                        if(!body.customGravity)
                        
                                    {
                                    body.gravity= gravity;
    

                                    }
                                

                        if(!body.customMaxFall)
                        
                                    {
                                    body.maxFall= maxFall;
    

                                    }
                                

                        if(body.paused)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
body.maxSpeed= maxSpeed;
    

    let limit: number = this.maximumSpeed(layer)!;;
    

    let seconds: number = Number(jr$lmin(elapsed, 100)) /1000.0;;
    

                        if(body.remainingMillis > 0)
                        
                                    {
                                    body.remainingMillis= jr$lmax(0, jr$lsub(body.remainingMillis, elapsed));
    

                                    }
                                

    let ladder: boolean = (!this.ladders.isEmpty() && (body.climbing || body.grabLadder || body.climb != 0)) && this.nearLadder(layer);;
    
body.climbing= ladder && (!body.jump || body.climb != 0);
    
body.grabLadder= false;
    

                        if(body.climbing)
                        
                                    {
                                    body.jump= false;
    
body.canJump= true;
    
body.sustainLeft= 0;
    

                                    }
                                

    let takingOff: boolean = (body.canJump || body.remainingMillis > 0) && body.jump;;
    

                        if(takingOff)
                        
                                    {
                                    body.remainingMillis= 0;
    
body.vy=  -body.jumpSpeed;
    

                        if(body.evaluator)
                        
                                    {
                                    body.flightTime= 0;
    
body.flightSpeed= body.jumpSpeed;
    
body.flightSustain= body.sustainDuration;
    

                                    }
                                
body.sustainLeft= body.sustainDuration;
    
body.canJump= false;
    

                                    }
                                
body.jump= false;
    

                        if(!body.dashing && body.move != 0)
                        
                                    {
                                    body.facing= (body.move < 0 ?  -1 : 1);
    

                                    }
                                

                        if(body.dashHeld && body.dashReady && body.maxDuration > 0)
                        
                                    {
                                    body.dashReady= false;
    
body.dashing= true;
    
body.dashTime= 0;
    
body.vx= body.facing *body.dashInitial;
    
body.vy= 0;
    
body.remainderY= 0;
    

                                    }
                                

                        if(body.dashing && (body.requestDive || body.dashTime >= body.maxDuration || (!body.dashHeld && body.dashTime >= body.minDuration)))
                        
                                    {
                                    body.dashing= false;
    

                                    }
                                

                        if(!body.dashHeld && body.grounded &&  !body.dashing)
                        
                                    {
                                    body.dashReady= true;
    

                                    }
                                
body.dashHeld= false;
    

                        if(body.dashing)
                        
                                    {
                                    body.dashTime += seconds;
    
body.vx= body.facing *Math.min(body.dashMax, Math.abs(body.vx) +body.dashAcceleration *seconds);
    

                                    }
                                
                             else 
                        if(body.move != 0)
                        
                                    {
                                    body.vx= Math.max( -limit, Math.min(limit, body.vx +Math.signum(jr$fround(body.move)) *acceleration *seconds));
    

                                    }
                                
                        else {
                            body.vx= Math.signum(body.vx) *Math.max(0, Math.abs(body.vx) -deceleration *seconds);
    

                        }
                            
body.move= 0;
    

                        if(body.requestDive && body.diveLimit > 0)
                        
                                    {
                                    body.diving= true;
    
body.remainingMillis= 0;
    
body.canJump= false;
    
body.vy= body.diveSpeed;
    
body.remainderY= 0;
    

                                    }
                                
body.requestDive= false;
    

                        if(!body.jumpHeld && body.evaluator)
                        
                                    {
                                    body.flightSustain= Math.min(body.flightTime, body.flightSustain);
    

                                    }
                                

                        if(!body.jumpHeld || body.vy >= 0 || body.dashing || body.diving)
                        
                                    {
                                    body.sustainLeft= 0;
    

                                    }
                                
body.jumpHeld= false;
    

    let sustained: number = Math.min(seconds, body.sustainLeft)!;;
    
body.sustainLeft -= sustained;
    
body.remainderX += body.vx *seconds;
    

                        if(body.evaluator && body.flightSpeed > 0 &&  !body.diving &&  !body.dashing &&  !body.climbing)
                        
                                    {
                                    
    let before: number = GDPlatformerTrajectory.jumpY(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall)!;;
    
body.flightTime += seconds;
    

    let after: number = GDPlatformerTrajectory.jumpY(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall)!;;
    
body.vy= (after -before) /seconds;
    
body.remainderY += after -before;
    

                                    }
                                
                        else {
                            body.flightSpeed= 0;
    
body.vy= (body.diving ? Math.min(body.diveLimit, body.vy +body.diveGravity *seconds) : Math.min(body.maxFall, body.vy +((body.dashing ? body.dashGravity : body.gravity)) *(seconds -sustained)));
    

                        if(body.climbing)
                        
                                    {
                                    body.vy= body.climb *limit;
    

                                    }
                                
body.remainderY += body.vy *seconds;
    

                        }
                            
body.climb= 0;
    

    let dx: number = jr$d2i(body.remainderX);;
    

    let dy: number = jr$d2i(body.remainderY);;
    
body.remainderX -= dx;
    
body.remainderY -= dy;
    

    let x: number = layer.getXP() +dx | 0;;
    

    let y: number = layer.getYP() +dy | 0;;
    

    let height: number = layer.getY2() -layer.getYP() | 0;;
    

    let wasGrounded: boolean = body.grounded;;
    
body.grounded= false;
    

                        for (const platforms of this.surfaces)
        {

    let fixed: number[] = this.bounds.getOrDefault(platforms, GDPlatformMotion.WHOLE_OBJECT)!;;
    




                        for (
    let i: number = 0;i < platforms.size(); i++)
        {

    let platform: GDGameLayer = platforms.get(i) as GDGameLayer;;
    

                        if(platform == layer || platform.isDestroyed())
                        
                                    {
                                    

                        continue

                                    }
                                

    let field: boolean = platform.field != GDMarchingField.EMPTY;;
    

    let grid: boolean = platform.grid != GDMutableGrid.EMPTY;;
    

    let rectangles: number[] = (field ? platform.field.hitboxes() : (grid ? platform.grid.bounds : fixed));;
    

    let whole: boolean = rectangles.length == 0;;
    

                        if((field || grid) && whole)
                        
                                    {
                                    

                        continue

                                    }
                                




                        for (
    let r: number = 0;r < Math.max(4, rectangles.length); r= r +4 | 0)
        {

    let left: number = ((field ? 0 : platform.getXP())) +((whole ? 0 : rectangles[r])) | 0;;
    

    let right: number = (whole ? platform.getX2() : (left +rectangles[r +2] | 0));;
    

                        if(x >= right || (layer.getX2() +dx | 0) <= left)
                        
                                    {
                                    

                        continue

                                    }
                                

    let top: number = ((field ? 0 : platform.getYP())) +((whole ? 0 : rectangles[r +1])) | 0;;
    

    let bottom: number = (whole ? platform.getY2() : (top +rectangles[r +3] | 0));;
    

    let footAtTop: boolean = body.initialStep && body.footOrigin && layer.getYP() == top;;
    

    let startsOnFloor: boolean = (body.initialStep || grid) &&  !this.body(platform)!.jumpThrough && (footAtTop || (layer.getYP() +(height /2 | 0) | 0) <= top) && layer.getY2() > top;;
    

                        if(body.vy >= 0 && (layer.getY2() <= top || startsOnFloor) && (y +height | 0) >= top)
                        
                                    {
                                    y= top -height | 0;
    
body.flightSpeed= 0;
    
body.grounded= true;
    
body.diving= false;
    
body.canJump= true;
    
body.vy= 0;
    
body.remainderY= 0;
    

                                    }
                                
                             else 
                        if(!this.body(platform)!.jumpThrough && body.vy < 0 && layer.getYP() >= bottom && y <= bottom)
                        
                                    {
                                    y= bottom;
    
body.flightSpeed= 0;
    
body.vy= 0;
    
body.remainderY= 0;
    

                                    }
                                
}

}

}


                        if(body.grounded)
                        
                                    {
                                    body.remainingMillis= 0;
    

                                    }
                                
                             else 
                        if(wasGrounded &&  !takingOff && body.graceMillis >= 0)
                        
                                    {
                                    body.canJump= false;
    
body.remainingMillis= body.graceMillis;
    

                                    }
                                
body.initialStep= false;
    
layer.setPosition(x, y, layer.getZP());
    
layer.updateGDObject(elapsed);
    
}


}

