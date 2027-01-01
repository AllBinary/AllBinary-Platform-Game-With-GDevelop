
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { HashSet } from '../../../../java/util/HashSet.js';
//not GWT import const HashSet

import { WeakHashMap } from '../../../../java/util/WeakHashMap.js';
//not GWT import const WeakHashMap

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

import { GDObject } from '../../../../org/allbinary/game/layout/GDObject.js';
//not GWT import const GDObject

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
//import { CameraTransition } from './CameraTransition.js';
//sameFolderImports - not GWT import - same folder const CameraTransition
import { GDSceneGlobals } from './GDSceneGlobals.js';
//sameFolderImports - not GWT import - same folder const GDSceneGlobals
import { GDInstructionVariables } from './GDInstructionVariables.js';
//sameFolderImports - not GWT import - same folder const GDInstructionVariables
//import { SceneTransition } from './SceneTransition.js';
//sameFolderImports - not GWT import - same folder const SceneTransition
//import { Transition } from './Transition.js';
//sameFolderImports - not GWT import - same folder const Transition
//import { VariableTransition } from './VariableTransition.js';
//sameFolderImports - not GWT import - same folder const VariableTransition

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
const jr$fround = globalThis.Math.fround;
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$ladd(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a + b; if (jr$safe(c)) return c; } return jr$long(jr$big(a) + jr$big(b)); }
function jr$long(a: any): any { const b = (globalThis as any).BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lsub(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a - b; if (jr$safe(c)) return c; } return jr$long(jr$big(a) - jr$big(b)); }
function jr$null(): never { throw new TypeError('null'); }
function jr$num(a: any): any { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.doubleValue ? a.doubleValue() : a.longValue ? a.longValue() : a.valueOf(); }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
// Updates position relative to the layer's current position, including camera scrolling. 
export class GDPositionTweens
            extends Object
         {
        

//inner= member=true isStatic=static
static CameraTransition = class CameraTransition
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    readonly state: GDInstructionState;

    readonly name: string;

    readonly layer: string;

    readonly easing: string;

    readonly fromX: number;

    readonly fromY: number;

    readonly toX: number;

    readonly toY: number;

    readonly start: number;

    readonly duration: number;

 constructor (state: GDInstructionState, name: string, layer: string, x: number, y: number, easing: string, duration: number){

            super();
        this.state= state;
    
this.name= name;
    
this.layer= layer;
    
this.easing= easing;
    
this.fromX= state.cameraLeft(layer);
    
this.fromY= state.cameraTop(layer);
    
this.toX= x;
    
this.toY= y;
    
this.start= state.sceneTime();
    
this.duration= duration;
    
}


    update(now: number): boolean{

    let t: number = (this.duration <= 0 ? 1 : Math.max(0, Math.min(1, Number(jr$lsub(now, this.start)) /Number(this.duration))));;
    

    let progress: number = (t >= 1 ? 1 : GDPositionTweens.eased(t, this.easing));;
    
this.state.centerWorldView(this.layer, jr$l2i(jr$d2l(Math.round(this.fromX +(this.toX -this.fromX) *progress))), jr$l2i(jr$d2l(Math.round(this.fromY +(this.toY -this.fromY) *progress))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return t >= 1;
    
}


}
//inner= member=true isStatic=static
static SceneTransition = class SceneTransition
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    private readonly scene: GDSceneGlobals;

    private readonly variables: GDInstructionVariables;

    private readonly name: string;

    private readonly path: string;

    private readonly easing: string;

    private readonly initial: number;

    private readonly target: number;

    private readonly start: number;

    private readonly duration: number;

 constructor (scene: GDSceneGlobals, variables: GDInstructionVariables, name: string, path: string, target: number, easing: string, start: number, duration: number){

            super();
        this.scene= scene;
    
this.variables= variables;
    
this.name= name;
    
this.path= path;
    
this.target= target;
    
this.easing= easing;
    
this.start= start;
    
this.duration= duration;
    

    let value: any = variables.get(scene, path)!;;
    
this.initial= (((value: any) => typeof value === 'number' || typeof value === 'bigint' || value instanceof globalThis.Object && typeof value.doubleValue === 'function')(value) ? jr$num(value as Number) : 0);
    
}


                //@Throws(Exception.constructor)
            
    update(now: number): boolean{

    let t: number = (this.duration <= 0 ? 1 : Math.min(1, Math.max(0, Number(jr$lsub(now, this.start)) /Number(this.duration))));;
    

    let value: number = (t >= 1 ? this.target : this.initial +(this.target -this.initial) *GDPositionTweens.eased(t, this.easing));;
    
this.variables.set(this.scene, this.path, value);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return t >= 1;
    
}


}
//inner= member=true isStatic=static
static Transition = class Transition
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    readonly layer: GDGameLayer;

    readonly owner: GDObject;

    readonly name: string;

    readonly horizontal: boolean;

    distance: number= 0.0;

    angular: boolean= false;

    resizing: boolean= false;

    scaling: boolean= false;

    initialScaleX: number= 0.0;

    initialScaleY: number= 0.0;

    initialSize: number= 0;

    alpha: boolean= false;

    initialOpacity: number= 0.0;

    initialAngle: number= 0;

    readonly easing: string;

    readonly start: number;

    readonly duration: number;

    readonly destroy: boolean;

    advanced: number= 0;

    otherDistance: number= 0.0;

    otherAdvanced: number= 0;

 constructor (layer: GDGameLayer, name: string, horizontal: boolean, target: number, easing: string, start: number, duration: number, destroy: boolean){

            super();
        this.layer= layer;
    
this.owner= layer.gdObject;
    
this.name= name;
    
this.horizontal= horizontal;
    
this.distance= target -((horizontal ? layer.getXP() : layer.getYP()));
    
this.easing= easing;
    
this.start= start;
    
this.duration= duration;
    
this.destroy= destroy;
    
}


    progress(now: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.duration <= 0 ? 1.0 : Math.max(0, Math.min(1, Number(jr$lsub(now, this.start)) /Number(this.duration))));
    
}


                //@Throws(Exception.constructor)
            
    update(now: number): boolean{

                        if(this.layer.gdObject != this.owner || this.layer.isDestroyed())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                

    let t: number = this.progress(now)!;;
    
this.apply(GDPositionTweens.eased(t, this.easing));
    

                        if(t >= 1 && this.destroy)
                        
                                    {
                                    this.layer.setDestroyed(true);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return t >= 1;
    
}


                //@Throws(Exception.constructor)
            
    apply(progress: number){

    let amount: number = jr$l2i(jr$d2l(Math.round(this.distance *progress)));;
    

    let delta: number = amount -this.advanced | 0;;
    
this.advanced= amount;
    

    let otherAmount: number = jr$l2i(jr$d2l(Math.round(this.otherDistance *progress)));;
    

    let otherDelta: number = otherAmount -this.otherAdvanced | 0;;
    
this.otherAdvanced= otherAmount;
    

                        if(this.scaling)
                        
                                    {
                                    this.owner.scaleX= jr$fround(this.initialScaleX +this.distance *progress);
    
this.owner.scaleY= jr$fround(this.initialScaleY +this.otherDistance *progress);
    
this.layer.updateGDObject(0);
    

                                    }
                                
                             else 
                        if(this.resizing)
                        
                                    {
                                    
    let dimension: number = Math.max(0, (this.initialSize +amount | 0))!;;
    
this.layer.gdObject!.updateSize((this.horizontal ? dimension : this.layer.gdObject!.width), (this.horizontal ? this.layer.gdObject!.height : dimension));
    
this.layer.updateSize();
    

                                    }
                                
                             else 
                        if(this.alpha)
                        
                                    {
                                    this.layer.gdObject!.opacity= jr$fround(this.initialOpacity +this.distance *progress);
    
this.layer.updateGDObject(0);
    

                                    }
                                
                             else 
                        if(this.angular)
                        
                                    {
                                    
                        if(delta != 0)
                        
                                    {
                                    this.layer.gdObject!.setAngle$overload2(((this.initialAngle +amount) << 16 >> 16), this.layer);
    

                                    }
                                

                                    }
                                
                             else 
                        if(delta != 0 || otherDelta != 0)
                        
                                    {
                                    this.layer.setPosition((this.layer.getXP() +((this.horizontal ? delta : otherDelta)) | 0), (this.layer.getYP() +((this.horizontal ? otherDelta : delta)) | 0), this.layer.getZP());
    
this.layer.updateGDObject(0);
    

                                    }
                                
}


}
//inner= member=true isStatic=static
static VariableTransition = class VariableTransition extends GDPositionTweens.Transition {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    private readonly variables: GDInstructionVariables;

    private readonly path: string;

    private readonly initial: number;

    private readonly target: number;

 constructor (layer: GDGameLayer, name: string, path: string, variables: GDInstructionVariables, target: number, easing: string, start: number, duration: number, destroy: boolean){
            super(layer, name, true, layer.getXP(), easing, start, duration, destroy);
                    

                            //For kotlin this is before the body of the constructor.
                    
this.variables= variables;
    
this.path= path;
    
this.target= target;
    

    let value: any = variables.get(this.owner, path)!;;
    
this.initial= (((value: any) => typeof value === 'number' || typeof value === 'bigint' || value instanceof globalThis.Object && typeof value.doubleValue === 'function')(value) ? jr$num(value as Number) : 0.0);
    
}


                //@Throws(Exception.constructor)
            
    apply(progress: number){
this.variables.set(this.owner, this.path, (progress == 1.0 ? this.target : this.initial +(this.target -this.initial) *progress));
    
}


}
    static eased(t: number, easing: string): number{

    let progress: number= 0.0;;
    

                        if(("swingFrom" === easing) || ("easeInBack" === easing))
                        
                                    {
                                    progress= t *t *(2.70158 *t -1.70158);
    

                                    }
                                
                             else 
                        if(("swingTo" === easing) || ("easeOutBack" === easing))
                        
                                    {
                                    
    let u: number = t -1;;
    
progress= u *u *(2.70158 *u +1.70158) +1;
    

                                    }
                                
                             else 
                        if(("bouncePast" === easing))
                        
                                    {
                                    
    let center: number = (t < 1 /2.75 ? 0 : (t < 2 /2.75 ? 1.5 : (t < 2.5 /2.75 ? 2.25 : 2.625)));;
    

    let distance: number = 2.75 *t -center;;
    
progress= (center == 0 ? distance *distance : ((center == 1.5 ? 1.25 : (center == 2.25 ? 1.0625 : 1.015625))) -distance *distance);
    

                                    }
                                
                             else 
                        if(("easeOutQuad" === easing))
                        
                                    {
                                    progress= t *(2 -t);
    

                                    }
                                
                             else 
                        if(("easeInOutQuad" === easing))
                        
                                    {
                                    progress= (t < 0.5 ? 2 *t *t : 1 -2 *(1 -t) *(1 -t));
    

                                    }
                                
                             else 
                        if(("easeInOutCubic" === easing))
                        
                                    {
                                    progress= (t < 0.5 ? 4 *t *t *t : 1 -4 *(1 -t) *(1 -t) *(1 -t));
    

                                    }
                                
                             else 
                        if(("easeInOutSine" === easing))
                        
                                    {
                                    progress= (1 -Math.cos(t *Math.PI)) /2;
    

                                    }
                                
                             else 
                        if(("easeOutSine" === easing))
                        
                                    {
                                    progress= Math.sin(t *Math.PI /2);
    

                                    }
                                
                             else 
                        if(("easeOutExpo" === easing))
                        
                                    {
                                    progress= (t >= 1 ? 1 : 1 -Math.pow(2,  -10 *t));
    

                                    }
                                
                             else 
                        if(("easeOutCubic" === easing))
                        
                                    {
                                    
    let inverse: number = 1 -t;;
    
progress= 1 -inverse *inverse *inverse;
    

                                    }
                                
                             else 
                        if(("easeInCirc" === easing))
                        
                                    {
                                    progress= 1 -Math.sqrt(Math.max(0, 1 -t *t));
    

                                    }
                                
                             else 
                        if(("easeInCubic" === easing))
                        
                                    {
                                    progress= t *t *t;
    

                                    }
                                
                        else {
                            progress= t;
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return progress;
    
}


    private readonly lockObject: any = {};

    private readonly active: ArrayList<Transition> = new ArrayList();

    private readonly sceneTransitions: ArrayList<SceneTransition> = new ArrayList();

    private readonly cameraTransitions: ArrayList<CameraTransition> = new ArrayList();

    startCamera(state: GDInstructionState, name: string, layer: string, x: number, y: number, easing: string, duration: number){

        
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 

        //mutex.withLock
        




                        for (
    let i: number = this.cameraTransitions!.length -1 | 0;i >= 0; i--)
        {

    let prior = this.cameraTransitions!.get(i)!;;
    

                        if((prior.name === name) || (prior.layer === layer))
                        
                                    {
                                    this.cameraTransitions!.removeByIndex(i);
    

                                    }
                                
}


    let camera = new GDPositionTweens.CameraTransition(state, name, layer, x, y, easing, duration);;
    

                        if(!camera.update(camera.start))
                        
                                    {
                                    this.cameraTransitions!.add(camera);
    

                                    }
                                


}


                //@Throws(Exception.constructor)
            
    startSceneVariable(scene: GDSceneGlobals, variables: GDInstructionVariables, name: string, path: string, target: number, easing: string, start: number, duration: number){

        
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 

        //mutex.withLock
        




                        for (
    let index: number = this.sceneTransitions!.length -1 | 0;index >= 0; index--)
        {

                        if((this.sceneTransitions!.get(index)!.name === name))
                        
                                    {
                                    this.sceneTransitions!.removeByIndex(index);
    

                                    }
                                
}


    let transition = new GDPositionTweens.SceneTransition(scene, variables, name, path, target, easing, start, duration);;
    

                        if(!transition.update(start))
                        
                                    {
                                    this.sceneTransitions!.add(transition);
    

                                    }
                                


}


                //@Throws(Exception.constructor)
            
    startVariable(layer: GDGameLayer, name: string, path: string, variables: GDInstructionVariables, target: number, easing: string, start: number, duration: number, destroy: boolean){
this.schedule(new GDPositionTweens.VariableTransition(layer, name, path, variables, target, easing, start, duration, destroy));
    
}


                //@Throws(Exception.constructor)
            
    stop(layer: GDGameLayer, name: string, finish: boolean){

        
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 

        //mutex.withLock
        




                        for (
    let index: number = this.active.length -1 | 0;index >= 0; index--)
        {

    let item = this.active.get(index)!;;
    

                        if(item.layer == layer && (item.name === name))
                        
                                    {
                                    this.active.removeByIndex(index);
    

                        if(finish && item.update(jr$ladd(item.start, item.duration)))
                        
                                    {
                                    this.complete(item);
    

                                    }
                                

                                    }
                                
}



}


    private readonly completed: WeakHashMap<GDObject, HashSet> = new WeakHashMap();

    clear(){

        
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 

        //mutex.withLock
        
this.active.clear();
    
this.sceneTransitions!.clear();
    
this.cameraTransitions!.clear();
    
this.completed.clear();
    


}


    finished(layer: GDGameLayer, name: string): boolean{

        
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 

        //mutex.withLock
        



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.completed.containsKey(layer.gdObject) && this.completed.get(layer.gdObject)!.contains(name);
    


}


                //@Throws(Exception.constructor)
            
    complete(transition: Transition){

                        if(transition.layer.gdObject != transition.owner || transition.layer.isDestroyed())
                        
                                    {
                                    this.completed.remove(transition.owner);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(!this.completed.containsKey(transition.layer.gdObject))
                        
                                    {
                                    this.completed.put(transition.layer.gdObject, new HashSet());
    

                                    }
                                
this.completed.get(transition.layer.gdObject)!.add(transition.name);
    
}


    progress(layer: GDGameLayer, name: string, now: number): number{

        
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 

        //mutex.withLock
        

                        for (const item of this.active)
        {

                        if(item.layer == layer && item.owner == layer.gdObject && (item.name === name))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return item.progress(now);;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.finished(layer, name) ? 1.0 : 0.0);
    


}


    playing(layer: GDGameLayer, name: string): boolean{

        
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 

        //mutex.withLock
        

                        for (const item of this.active)
        {

                        if(item.layer == layer && item.owner == layer.gdObject && (item.name === name))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    


}


                //@Throws(Exception.constructor)
            
    start(layer: GDGameLayer, name: string, horizontal: boolean, target: number, easing: string, now: number, duration: number, destroy: boolean){
this.schedule(new GDPositionTweens.Transition(layer, name, horizontal, target, easing, now, duration, destroy));
    
}


                //@Throws(Exception.constructor)
            
    startSize(layer: GDGameLayer, name: string, width: boolean, target: number, easing: string, now: number, duration: number, destroy: boolean){

    let item = new GDPositionTweens.Transition(layer, name, width, target, easing, now, duration, destroy);;
    
item.resizing= true;
    
item.initialSize= (width ? layer.gdObject!.width : layer.gdObject!.height);
    
item.distance= target -item.initialSize;
    
this.schedule(item);
    
}


                //@Throws(Exception.constructor)
            
    startOpacity(layer: GDGameLayer, name: string, target: number, easing: string, now: number, duration: number, destroy: boolean){

    let transition = new GDPositionTweens.Transition(layer, name, true, layer.getXP(), easing, now, duration, destroy);;
    
transition.alpha= true;
    
transition.initialOpacity= layer.gdObject!.opacity;
    
transition.distance= Math.max(0, Math.min(255, target)) -transition.initialOpacity;
    
this.schedule(transition);
    
}


                //@Throws(Exception.constructor)
            
    startScale(layer: GDGameLayer, name: string, x: number, y: number, easing: string, now: number, duration: number, destroy: boolean){

    let transition = new GDPositionTweens.Transition(layer, name, true, layer.getXP(), easing, now, duration, destroy);;
    
transition.scaling= true;
    
transition.initialScaleX= layer.gdObject!.scaleX;
    
transition.initialScaleY= layer.gdObject!.scaleY;
    
transition.distance= x -transition.initialScaleX;
    
transition.otherDistance= y -transition.initialScaleY;
    
layer.setScalable();
    
this.schedule(transition);
    
}


                //@Throws(Exception.constructor)
            
    startAngle(layer: GDGameLayer, name: string, target: number, easing: string, now: number, duration: number, destroy: boolean){

    let transition = new GDPositionTweens.Transition(layer, name, true, layer.getXP(), easing, now, duration, destroy);;
    
transition.angular= true;
    
transition.initialAngle= layer.gdObject!.Angle$overload2();
    
transition.distance= target -transition.initialAngle;
    
this.schedule(transition);
    
}


                //@Throws(Exception.constructor)
            
    startPosition(layer: GDGameLayer, name: string, x: number, y: number, easing: string, now: number, duration: number, destroy: boolean){

    let transition = new GDPositionTweens.Transition(layer, name, true, x, easing, now, duration, destroy);;
    
transition.otherDistance= y -layer.getYP();
    
this.schedule(transition);
    
}


                //@Throws(Exception.constructor)
            
    schedule(next: Transition){

        
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 

        //mutex.withLock
        




                        for (
    let index: number = this.active.length -1 | 0;index >= 0; index--)
        {

    let item = this.active.get(index)!;;
    

                        if(item.layer == next.layer && (item.name === next.name))
                        
                                    {
                                    this.active.removeByIndex(index);
    

                                    }
                                
}


                        if(this.completed.containsKey(next.layer.gdObject))
                        
                                    {
                                    this.completed.get(next.layer.gdObject)!.remove(next.name);
    

                                    }
                                

                        if(next.update(next.start))
                        
                                    {
                                    this.complete(next);
    

                                    }
                                
                        else {
                            this.active.add(next);
    

                        }
                            


}


                //@Throws(Exception.constructor)
            
    update(now: number){

        
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 

        //mutex.withLock
        




                        for (
    let index: number = this.cameraTransitions!.length -1 | 0;index >= 0; index--)
        {

                        if(this.cameraTransitions!.get(index)!.update(now))
                        
                                    {
                                    this.cameraTransitions!.removeByIndex(index);
    

                                    }
                                
}





                        for (
    let index: number = this.sceneTransitions!.length -1 | 0;index >= 0; index--)
        {

                        if(this.sceneTransitions!.get(index)!.update(now))
                        
                                    {
                                    this.sceneTransitions!.removeByIndex(index);
    

                                    }
                                
}





                        for (
    let index: number = this.active.length -1 | 0;index >= 0; index--)
        {

    let transition = this.active.get(index)!;;
    

                        if(transition.update(now))
                        
                                    {
                                    this.active.removeByIndex(index);
    
this.complete(transition);
    

                                    }
                                
}



}


}

