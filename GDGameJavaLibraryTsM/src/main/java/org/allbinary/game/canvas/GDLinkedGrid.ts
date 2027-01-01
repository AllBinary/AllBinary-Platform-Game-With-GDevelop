
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { IdentityHashMap } from '../../../../java/util/IdentityHashMap.js';
//not GWT import const IdentityHashMap

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
type BasicArrayList<T = any, U = any> = typeof BasicArrayList extends abstract new (...args: any[]) => infer Instance ? Instance : typeof BasicArrayList;

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //import { Node } from './Node.js';
//sameFolderImports - not GWT import - same folder const Node
import { GDInstruction } from './GDInstruction.js';
//sameFolderImports - not GWT import - same folder const GDInstruction
//import { Motion } from './Motion.js';
//sameFolderImports - not GWT import - same folder const Motion
import { GDInstanceSelection } from './GDInstanceSelection.js';
//sameFolderImports - not GWT import - same folder const GDInstanceSelection

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$ladd(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a + b; if (jr$safe(c)) return c; } return jr$long(jr$big(a) + jr$big(b)); }
function jr$long(a: any): any { const b = (globalThis as any).BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lrem(a: any, b: any): any { if (b == 0) jr$zero(); return typeof a === 'number' && typeof b === 'number' ? a % b + 0 : jr$long(jr$big(a) % jr$big(b)); }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$seqi(a: any, b: any): boolean { return b != null && a.length === b.length && (a === b || a.toUpperCase().toLowerCase() === b.toUpperCase().toLowerCase()); }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// LinkTools searches expand from the targets through the caller's eligible objects. 
export class GDLinkedGrid
            extends Object
         {
        

//inner= member=true isStatic=static
static Node = class Node
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    readonly layer: GDGameLayer;

    readonly cost: number;

    readonly depth: number;

 constructor (layer: GDGameLayer, cost: number, depth: number){

            super();
        this.layer= layer;
    
this.cost= cost;
    
this.depth= depth;
    
}


}
//inner= member=true isStatic=static
static Motion = class Motion
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    private readonly path: ArrayList<number[]> = new ArrayList();

    private next: number= 0;

    private x: number= 0.0;

    private y: number= 0.0;

    private speed: number= 0.0;

    atNode: boolean= false;

    moving(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.next < this.path.length;
    
}


    arrived(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.atNode &&  !this.moving();
    
}


                //@Throws(Exception.constructor)
            
    route(data: GDInstruction, actor: GDGameLayer, terrain: ArrayList<GDGameLayer>, destinations: ArrayList<GDGameLayer>, costClass: string): boolean{
this.path.clear();
    
this.next= 0;
    
this.atNode= false;
    
this.speed= 0;
    
this.x= actor.gdObject!.X();
    
this.y= actor.gdObject!.Y();
    

    let toward: IdentityHashMap<GDGameLayer, GDGameLayer> = new IdentityHashMap();;
    

    let available: IdentityHashMap<GDGameLayer, Boolean> = new IdentityHashMap();;
    

                        for (const cell of terrain)
        {

                        if(!cell.isDestroyed())
                        
                                    {
                                    available.put(cell, true);
    

                                    }
                                
}


    let open: ArrayList<Node> = new ArrayList();;
    

                        for (const destination of destinations)
        {

                        if(!destination.isDestroyed())
                        
                                    {
                                    open.add(new GDLinkedGrid.Node(destination, 0, 0));
    
available.remove(destination);
    

                                    }
                                
}


    let field: string = "linktools_Cost." +costClass;;
    

        while(!open.isEmpty() &&  !toward.containsKey(actor))
        {

    let current = open.removeByIndex((open.length -1 | 0))!;;
    

    let linked: BasicArrayList = current.layer.linkedGDGameLayerList;;
    




                        for (
    let i: number = 0;i < linked.size(); i++)
        {

    let adjacent: GDGameLayer = linked.get(i) as GDGameLayer;;
    

                        if(adjacent == actor)
                        
                                    {
                                    toward.put(actor, current.layer);
    
break;

                    

                                    }
                                

                        if(available.remove(adjacent) == 
                                    null
                                )
                        
                                    {
                                    

                        continue

                                    }
                                

                        if(!(costClass.length === 0) &&  !data.variables.has(adjacent.gdObject, field))
                        
                                    {
                                    

                        continue

                                    }
                                

    let weight: number = ((costClass.length === 0) ? 1 : data.numericVariable(adjacent.gdObject, field));;
    
toward.put(adjacent, current.layer);
    
GDLinkedGrid.enqueue(open, new GDLinkedGrid.Node(adjacent, current.cost +weight, (current.depth +1 | 0)));
    
}

}


    let step: GDGameLayer = actor;;
    

        while(toward.containsKey(step))
        {

    let destination: GDGameLayer = toward.get(step)!;;
    

                        if(destination.gdObject!.X() != step.gdObject!.X() || destination.gdObject!.Y() != step.gdObject!.Y())
                        
                                    {
                                    this.path.add([destination.gdObject!.X(), destination.gdObject!.Y()]);
    

                                    }
                                
step= destination;
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.moving();;
    
}


                //@Throws(Exception.constructor)
            
    step(actor: GDGameLayer, millis: number, acceleration: number, maximum: number, rotate: boolean, rotationSpeed: number, offset: number){

                        if(!this.moving())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let dt: number = Number(millis) /1000.0;;
    
this.speed= Math.min(maximum, this.speed +acceleration *dt);
    

    let target: number[] = this.path.get(this.next)!;;
    

    let dx: number = target[0] -this.x;;
    

    let dy: number = target[1] -this.y;;
    

    let remaining: number = Math.hypot(dx, dy)!;;
    

    let travel: number = this.speed *dt;;
    
this.atNode= remaining <= travel;
    

                        if(this.atNode)
                        
                                    {
                                    this.x= target[0]!;
    
this.y= target[1]!;
    
this.next= this.next +1 | 0;
    

                        if(!this.moving())
                        
                                    {
                                    this.speed= 0;
    

                                    }
                                

                                    }
                                
                        else {
                            this.x += dx *travel /remaining;
    
this.y += dy *travel /remaining;
    

                        }
                            

                        if(rotate)
                        
                                    {
                                    
    let heading: number = Math.toDegrees(Math.atan2(dy, dx)) +offset;;
    

    let angle: number = actor.gdObject!.Angle$overload2()!;;
    

    let turn: number = Math.IEEEremainder(heading -angle, 360)!;;
    

    let maxTurn: number = rotationSpeed *dt;;
    
actor.gdObject!.setAngle$overload2((jr$l2i(jr$d2l(Math.round(angle +Math.max( -maxTurn, Math.min(maxTurn, turn))))) << 16 >> 16), actor);
    

                                    }
                                
actor.setPosition(jr$l2i(jr$d2l(Math.round(this.x))), jr$l2i(jr$d2l(Math.round(this.y))), actor.getZP());
    
actor.updateGDObject(0);
    
}


}
    static readonly DISTANCE: string = "__linkTools.weightSum";

    static enqueue(open: ArrayList<Node>, node: Node){

    let left: number = 0;;
    

    let right: number = open.length!;;
    

        while(left < right)
        {

    let middle: number = ((left +right | 0) /2 | 0);;
    

    let current = open.get(middle)!;;
    

                        if(current.cost < node.cost || (current.cost == node.cost && current.depth < node.depth))
                        
                                    {
                                    right= middle;
    

                                    }
                                
                        else {
                            left= middle +1 | 0;
    

                        }
                            
}

open.add(left, node);
    
}


                //@Throws(Exception.constructor)
            
    static pathAction(data: GDInstruction, operation: string): boolean{
data.collect(data.p(0), data.selection);
    

    let terrain: ArrayList<GDGameLayer> = new ArrayList();;
    

    let destinations: ArrayList<GDGameLayer> = new ArrayList();;
    

                        if((operation === "MoveTo"))
                        
                                    {
                                    data.collect(data.p(2), terrain);
    
data.collect(data.p(3), destinations);
    

                                    }
                                

    let result: boolean = false;;
    




                        for (
    data.selected= 0; data.selected < data.selection.size(); data.selected= data.selected +1 | 0)
        {

    let actor: GDGameLayer = data.selection.get(data.selected)!;;
    

                        if(actor.isDestroyed())
                        
                                    {
                                    

                        continue

                                    }
                                

                        if((operation === "MoveTo"))
                        
                                    {
                                    
    let motion = new GDLinkedGrid.Motion();;
    

                        if(motion.route(data, actor, terrain, destinations, data.text(data.p(4))))
                        
                                    {
                                    data.state.linkMotion!.put(actor, motion);
    
result= true;
    

                                    }
                                
                        else {
                            data.state.linkMotion!.remove(actor);
    

                        }
                            


                        continue

                                    }
                                

    let motion = data.state.linkMotion!.get(actor)!;;
    

                        if(motion == 
                                    null
                                )
                        
                                    {
                                    

                        continue

                                    }
                                

                        if((operation === "ForgetPath"))
                        
                                    {
                                    data.state.linkMotion!.remove(actor);
    
result= true;
    

                                    }
                                
                             else 
                        if((operation === "HasReachedNode") && motion.atNode || (operation === "HasReachedDestination") && motion.arrived() || (operation === "IsMoving") && motion.moving())
                        
                                    {
                                    result= true;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return result;
    
}


                //@Throws(Exception.constructor)
            
    static reach(data: GDInstruction, node: number, weighted: boolean): boolean{

    let matches: GDInstanceSelection = data.state.picks(node)!;;
    
matches.reset();
    

    let candidates: ArrayList<GDGameLayer> = new ArrayList();;
    
data.collectScene(data.p(1), candidates);
    

                        for (const layer of candidates)
        {
matches.consider(layer);
    
}

data.collect(data.p(1), candidates);
    

    let available: IdentityHashMap<GDGameLayer, Boolean> = new IdentityHashMap();;
    

                        for (const layer of candidates)
        {

                        if(!layer.isDestroyed())
                        
                                    {
                                    available.put(layer, true);
    

                                    }
                                
}


    let targets: ArrayList<GDGameLayer> = new ArrayList();;
    
data.collect(data.p(2), targets);
    

                        if(targets.isEmpty() || available.isEmpty())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

    let initial: string = (weighted ? data.text(data.p(3)) : "");;
    

    let limit: number = data.n((weighted ? 4 : 3))!;;
    

    let costClass: string = data.text(data.p((weighted ? 5 : 4)))!;;
    

    let maxDepth: number = (weighted ? data.n(6) : 2.147483647E9);;
    

    let skipFirst: boolean = weighted && (jr$seqi("yes", data.p(7)) || jr$seqi("true", data.p(7)));;
    

    let path: string = "linktools_Cost." +costClass;;
    

    let open: ArrayList<Node> = new ArrayList();;
    

                        for (const target of targets)
        {

                        if(target.isDestroyed())
                        
                                    {
                                    

                        continue

                                    }
                                

    let start: number = ((initial.length === 0) ? 0 : data.numericVariable(target.gdObject, initial));;
    
data.variables.set(target.gdObject, GDLinkedGrid.DISTANCE, start);
    
GDLinkedGrid.enqueue(open, new GDLinkedGrid.Node(target, start, 0));
    
}


    let found: boolean = false;;
    

        while(!open.isEmpty())
        {

    let current = open.removeByIndex((open.length -1 | 0))!;;
    

                        if(current.depth >= maxDepth)
                        
                                    {
                                    

                        continue

                                    }
                                

    let links: BasicArrayList = current.layer.linkedGDGameLayerList;;
    




                        for (
    let i: number = 0;i < links.size(); i++)
        {

    let next: GDGameLayer = links.get(i) as GDGameLayer;;
    

                        if(!available.containsKey(next))
                        
                                    {
                                    

                        continue

                                    }
                                

                        if(!(costClass.length === 0) &&  !data.variables.has(next.gdObject, path))
                        
                                    {
                                    

                        continue

                                    }
                                

    let terrain: number = ((costClass.length === 0) ? 1 : data.numericVariable(next.gdObject, path));;
    

    let cost: number = (terrain == 0 || weighted ? terrain : 1);;
    

                        if(current.cost +cost > limit)
                        
                                    {
                                    

                        continue

                                    }
                                

    let sum: number = (skipFirst && current.depth == 0 ? current.cost : current.cost +cost);;
    
available.remove(next);
    
matches.include(next);
    
found= true;
    
data.variables.set(next.gdObject, GDLinkedGrid.DISTANCE, sum);
    
GDLinkedGrid.enqueue(open, new GDLinkedGrid.Node(next, sum, (current.depth +1 | 0)));
    
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return found;
    
}


                //@Throws(Exception.constructor)
            
    static snap(data: GDInstruction): boolean{

    let width: number = data.n(2)!;;
    

    let height: number = data.n(3)!;;
    

                        if(!(width > 0 && height > 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

    let offsetX: number = data.n(4)!;;
    

    let offsetY: number = data.n(5)!;;
    
data.collect(data.p(1), data.selection);
    

                        for (const layer of data.selection)
        {

                        if(layer.isDestroyed())
                        
                                    {
                                    

                        continue

                                    }
                                

    let x: number = (layer.gdObject!.X() -offsetX) /width;;
    

    let y: number = (layer.gdObject!.Y() -offsetY) /height;;
    

    let col: number = jr$d2l(Math.round(2 *x));;
    

    let row: number = jr$d2l(Math.round(2 *y));;
    

                        if(jr$lrem((jr$ladd(col, row)), 2) != 0)
                        
                                    {
                                    
    let dx: number = x -Number(col) *0.5;;
    

    let dy: number = y -Number(row) *0.5;;
    

                        if(Math.abs(dx) > Math.abs(dy))
                        
                                    {
                                    col= jr$ladd(col, ((dx > 0 ? 1 :  -1)));
    

                                    }
                                
                        else {
                            row= jr$ladd(row, ((dy > 0 ? 1 :  -1)));
    

                        }
                            

                                    }
                                
layer.setPosition(jr$l2i(jr$d2l(Math.round(offsetX +Number(col) *0.5 *width))), jr$l2i(jr$d2l(Math.round(offsetY +Number(row) *0.5 *height))), layer.getZP());
    
layer.updateGDObject(0);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


                //@Throws(Exception.constructor)
            
    static linkIsometric(data: GDInstruction): boolean{

    let width: number = data.n(3)!;;
    

    let height: number = data.n(4)!;;
    

                        if(!(width > 0 && height > 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

    let diagonal: boolean = jr$seqi("yes", data.p(5)) || jr$seqi("true", data.p(5));;
    

    let neighbors: ArrayList<GDGameLayer> = new ArrayList();;
    
data.collect(data.p(1), data.selection);
    
data.collect(data.p(2), neighbors);
    

                        for (const source of data.selection)
        {

                        if(source.isDestroyed())
                        
                                    {
                                    

                        continue

                                    }
                                

                        for (const neighbor of neighbors)
        {

                        if(source == neighbor || neighbor.isDestroyed())
                        
                                    {
                                    

                        continue

                                    }
                                

    let x: number = Math.abs((source.gdObject!.X() -neighbor.gdObject!.X() | 0)) | 0;;
    

    let y: number = Math.abs((source.gdObject!.Y() -neighbor.gdObject!.Y() | 0)) | 0;;
    

                        if(GDLinkedGrid.inCell(x -width *0.5, y -height *0.5, width, height) || (diagonal && (GDLinkedGrid.inCell(x -width, y, width, height) || GDLinkedGrid.inCell(x, y -height, width, height))))
                        
                                    {
                                    GDInstruction.link(source, neighbor);
    

                                    }
                                
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


    static inCell(x: number, y: number, width: number, height: number): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.abs(x) /width +Math.abs(y) /height < 0.5;
    
}


private constructor (){

            super();
        }


}

