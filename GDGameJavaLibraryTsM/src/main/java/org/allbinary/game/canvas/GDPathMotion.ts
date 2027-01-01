
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
            //import { Double } from '../../../../java/lang/Double.js';
            const Double = (globalThis.java?.lang?.Double ?? class {}) as typeof globalThis.java.lang.Double;
        
import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { Collections } from '../../../../java/util/Collections.js';
//not GWT import const Collections

import { PriorityQueue } from '../../../../java/util/PriorityQueue.js';
//not GWT import const PriorityQueue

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
        //import { Navigation } from './Navigation.js';
//sameFolderImports - not GWT import - same folder const Navigation
//import { NavigationFactory } from './NavigationFactory.js';
//sameFolderImports - not GWT import - same folder const NavigationFactory
//import { GridNavigation } from './GridNavigation.js';
//sameFolderImports - not GWT import - same folder const GridNavigation
//import { GridNavigationFactory } from './GridNavigationFactory.js';
//sameFolderImports - not GWT import - same folder const GridNavigationFactory
import { Comparable } from './Comparable.js';
//sameFolderImports - not GWT import - same folder const Comparable
//import { Node } from './Node.js';
//sameFolderImports - not GWT import - same folder const Node
//import { Route } from './Route.js';
//sameFolderImports - not GWT import - same folder const Route
import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
//import { Obstacle } from './Obstacle.js';
//sameFolderImports - not GWT import - same folder const Obstacle

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$div(a: number, b: number): number { if (b === 0) jr$zero(); return a / b | 0; }
const jr$fround = globalThis.Math.fround;
const jr$imul = globalThis.Math.imul;
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$lmul(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a * b + 0; if (jr$safe(c)) return c; } return jr$long(jr$big(a) * jr$big(b)); }
function jr$long(a: any): any { const b = (globalThis as any).BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$null(): never { throw new TypeError('null'); }
function jr$num(a: any): any { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.doubleValue ? a.doubleValue() : a.longValue ? a.longValue() : a.valueOf(); }
function jr$rem(a: number, b: number): number { if (b === 0) jr$zero(); return a % b | 0; }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Optional mesh providers work in grid units and return XYZ triples with both endpoints. 
//inner= member=true isStatic=
export interface Navigation {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    findPath(startX: number, startY: number, endX: number, endY: number): number[];

}
//inner= member=true isStatic=
export interface NavigationFactory {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    bake(cells: string, columns: number, rows: number): Navigation;

}// Cell paths with rectangular obstacle costs, in layer coordinates. 
export class GDPathMotion
            extends Object
         {
        
// No mesh provider: the cells are searched here. 
//inner= member=true isStatic=static
static GridNavigation = class GridNavigation
            extends Object
         implements Navigation {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    public findPath(startX: number, startY: number, endX: number, endY: number): number[]{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return [];
    
}


}
//inner= member=true isStatic=static
static GridNavigationFactory = class GridNavigationFactory
            extends Object
         implements NavigationFactory {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    public bake(cells: string, columns: number, rows: number): Navigation{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDPathMotion.GRID;
    
}


}
//inner= member=true isStatic=static
static Obstacle = class Obstacle
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    readonly objects: BasicArrayList;

    readonly cost: number;

 constructor (objects: BasicArrayList, cost: number){

            super();
        this.objects= objects;
    
this.cost= cost;
    
}


}
//inner= member=true isStatic=static
static Node = class Node
            extends Object
         implements Comparable<Node> {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    readonly id: number;

    readonly score: number;

 constructor (id: number, score: number){

            super();
        this.id= id;
    
this.score= score;
    
}


    public compareTo(other: Node): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Double.compare(this.score, other.score);;
    
}


}
//inner= member=true isStatic=static
static Route = class Route
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    readonly points: ArrayList<number[]> = new ArrayList();

    x: number= 0.0;

    y: number= 0.0;

    speed: number= 0.0;

    angle: number= 0.0;

    heading: number= 0.0;

    targetX: number= 0;

    targetY: number= 0;

    next: number= 0;

    pending: boolean = true;

    failedRefresh: boolean= false;

 constructor (anyType: GDObject, x: number, y: number){

            super();
        this.x= anyType!.X();
    
this.y= anyType!.Y();
    
this.angle= anyType!.Angle$overload2();
    
this.targetX= x;
    
this.targetY= y;
    
}


}
    private static readonly GRID = new GDPathMotion.GridNavigation();

    private static factory = new GDPathMotion.GridNavigationFactory();

    public static registerNavigation(factory: NavigationFactory){
GDPathMotion.factory= factory;
    
}


    public static readonly EMPTY: GDPathMotion = new GDPathMotion();

    private provider = GDPathMotion.GRID;

    public movingAround(layer: GDGameLayer, angle: number, tolerance: number): boolean{

    let route = this.routes.get(layer)!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return route != 
                                    null
                                 && route.speed > 0 && Math.abs(Math.IEEEremainder(route.heading -angle, 360)) <= tolerance;
    
}


    public speed(layer: GDGameLayer): number{

    let route = this.routes.get(layer)!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (route == 
                                    null
                                 ? 0.0 : route.speed);
    
}


    public found(layer: GDGameLayer): boolean{

    let route = this.routes.get(layer)!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return route != 
                                    null
                                 &&  !route.pending &&  !route.failedRefresh &&  !route.points.isEmpty();
    
}


    public paint(layer: GDGameLayer, graphics: Graphics, x: number, y: number){

    let route = this.routes.get(layer)!;;
    

                        if(route == 
                                    null
                                 || route.pending)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let previous: number = graphics.getColor()!;;
    
graphics.setColor(0x4a4a4a);
    

    let startX: number = x +(layer.gdObject!.width /2 | 0) | 0;;
    

    let startY: number = y +(layer.gdObject!.height /2 | 0) | 0;;
    




                        for (
    let index: number = route.next;index < route.points.length; index++)
        {

    let node: number[] = route.points.get(index)!;;
    

    let nextX: number = x +node[0] -layer.gdObject!.X() +(layer.gdObject!.width /2 | 0) | 0;;
    

    let nextY: number = y +node[1] -layer.gdObject!.Y() +(layer.gdObject!.height /2 | 0) | 0;;
    
graphics.drawLine(startX, startY, nextX, nextY);
    
graphics.drawLine(startX, (startY +1 | 0), nextX, (nextY +1 | 0));
    
startX= nextX;
    
startY= nextY;
    
}

graphics.setColor(previous);
    
}


    private readonly obstacles_: ArrayList<Obstacle> = new ArrayList();

    private readonly speedLimits: WeakHashMap<GDGameLayer, Double> = new WeakHashMap();

    public limit(layer: GDGameLayer): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$num(this.speedLimits!.getOrDefault(layer, 0.0));
    
}


    public setSpeedLimit(layer: GDGameLayer, limit: number){
this.speedLimits!.put(layer, Math.max(0, limit));
    
}


    private readonly grids: WeakHashMap<GDGameLayer, number[]> = new WeakHashMap();

    private readonly routes: WeakHashMap<GDGameLayer, Route> = new WeakHashMap();

    private navigationCells: string = "";

    private originX: number= 0;

    private originY: number= 0;

    private columns: number= 0;

    private rows: number= 0;

    private cellWidth: number= 0;

    private cellHeight: number= 0;

    private navigationObstacles: string = "";

    containsObstacle(obstacle: GDGameLayer): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return !(this.navigationCells.length === 0) && this.navigationObstacles!.includes("|" +obstacle.gdObject!.name +"|");
    
}


                //@Throws(Exception.constructor)
            
    traversable(x: number, y: number): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.cost(x, y, 0, 0) > 0;
    
}


    public setNavigation(cells: string, x: number, y: number, width: number, height: number, cellWidth: number, cellHeight: number, obstacles: string){

                        if(this.columns == width && this.rows == height && this.originX == x && this.originY == y && this.cellWidth == cellWidth && this.cellHeight == cellHeight && (this.navigationCells === cells) && (this.navigationObstacles === obstacles))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(cells.length != jr$imul(width, height) || cellWidth < 1 || cellHeight < 1)
                        
                                    {
                                    


                            throw new IllegalArgumentException("Invalid scene navigation dimensions");
                    

                                    }
                                
this.provider= GDPathMotion.factory.bake(cells, width, height);
    
this.navigationCells= cells;
    
this.navigationObstacles= obstacles;
    
this.originX= x;
    
this.originY= y;
    
this.columns= width;
    
this.rows= height;
    
this.cellWidth= cellWidth;
    
this.cellHeight= cellHeight;
    
}


    public distanceSquared(layer: GDGameLayer): number{

    let route = this.routes.get(layer)!;;
    

                        if(route == 
                                    null
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

    let dx: number = layer.gdObject!.X() -route.targetX | 0;;
    

    let dy: number = layer.gdObject!.Y() -route.targetY | 0;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$d2i(dx *dx +dy *dy);
    
}


    public moving(layer: GDGameLayer): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.found(layer) && this.speed(layer) > 0;
    
}


    public reached(layer: GDGameLayer): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return !this.routes.containsKey(layer);
    
}


                //@Throws(Exception.constructor)
            
    public stepNavigation(layer: GDGameLayer, state: GDInstructionState, behavior: string, elapsed: number, speed: number, acceleration: number, rotate: boolean, rotation: number, offset: number, prefix: string, directions: number, directionOffset: number){

                        if(!state.enabled(layer, behavior))
                        
                                    {
                                    this.routes.remove(layer);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let width: number = Math.max(1, this.cellWidth)!;;
    

    let height: number = Math.max(1, this.cellHeight)!;;
    
this.step(layer, elapsed, width, height, true, speed, acceleration, rotate, rotation, offset, 0, this.originX, this.originY);
    

                        if(!this.moving(layer) || directions <= 0 || (prefix.length === 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let route = this.routes.get(layer)!;;
    

    let angle: number = route.heading -directionOffset;;
    

    let direction: number = Math.floorMod(jr$l2i(jr$d2l(Math.round(angle *directions /360.0))), directions)!;;
    

    let animation: string = layer.gdObject!.getAnimation(prefix +direction)!;;
    

                        if(layer.gdObject!.setAnimation(animation))
                        
                                    {
                                    layer.resetAnimation();
    

                                    }
                                
}


    public clear(){
this.provider= GDPathMotion.GRID;
    
this.navigationCells= "";
    
this.obstacles_.clear();
    
this.speedLimits!.clear();
    
this.grids.clear();
    
this.routes.clear();
    
}


    public beginFrame(){
this.obstacles_.clear();
    
}


    public obstacles(objects: BasicArrayList, blocked: boolean, cost: number){
this.obstacles_.add(new GDPathMotion.Obstacle(objects, (blocked ?  -1 : Math.max(1, cost))));
    
}


                //@Throws(Exception.constructor)
            
    public destination(layer: GDGameLayer, x: number, y: number){

    let previous = this.routes.get(layer)!;;
    

                        if(previous != 
                                    null
                                 && previous.targetX == x && previous.targetY == y)
                        
                                    {
                                    previous.failedRefresh= false;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let route = new GDPathMotion.Route(layer.gdObject, x, y);;
    

                        if(previous != 
                                    null
                                 && jr$d2l(Math.round(previous.x)) == layer.gdObject!.X() && jr$d2l(Math.round(previous.y)) == layer.gdObject!.Y())
                        
                                    {
                                    route.x= previous.x;
    
route.y= previous.y;
    
route.speed= previous.speed;
    
route.angle= previous.angle;
    
route.heading= previous.heading;
    

                                    }
                                
this.routes.put(layer, route);
    

    let grid: number[] = this.grids.get(layer)!;;
    

                        if(grid != 
                                    null
                                )
                        
                                    {
                                    this.plan(route, layer, grid[0]!, grid[1]!, grid[2] != 0, grid[3]!, grid[4]!, grid[5]!);
    

                        if(route.points.isEmpty() && previous != 
                                    null
                                 && previous.next < previous.points.length && jr$d2l(Math.round(previous.x)) == layer.gdObject!.X() && jr$d2l(Math.round(previous.y)) == layer.gdObject!.Y())
                        
                                    {
                                    previous.failedRefresh= true;
    
this.routes.put(layer, previous);
    

                                    }
                                

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    cellCost(costs: number[], index: number, x: number, y: number, borderX: number, borderY: number): number{

                        if(costs[index] == 0)
                        
                                    {
                                    costs[index]= this.cost(x, y, borderX, borderY);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return costs[index]!;
    
}


                //@Throws(Exception.constructor)
            
    cost(x: number, y: number, borderX: number, borderY: number): number{

                        if(!(this.navigationCells.length === 0))
                        
                                    {
                                    
    let col: number = Math.floorDiv((x -this.originX | 0), this.cellWidth)!;;
    

    let row: number = Math.floorDiv((y -this.originY | 0), this.cellHeight)!;;
    

                        if(col < 0 || row < 0 || col >= this.columns || row >= this.rows)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return  -1;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.navigationCells![(jr$imul(row, this.columns) +col | 0)] == '1' ?  -1 : 1);
    

                                    }
                                

    let rate: number = 1;;
    

                        for (const set of this.obstacles_)
        {




                        for (
    let i: number = 0;i < set.objects.size(); i++)
        {

    let obstacle: GDGameLayer = set.objects.get(i) as GDGameLayer;;
    

                        if(obstacle.isDestroyed())
                        
                                    {
                                    

                        continue

                                    }
                                

    let obj: GDObject = obstacle.gdObject;;
    

                        if(x >= (obj.X() -borderX | 0) && x < (obj.X() +obj.width +borderX | 0) && y >= (obj.Y() -borderY | 0) && y < (obj.Y() +obj.height +borderY | 0))
                        
                                    {
                                    
                        if(set.cost < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return  -1;
    

                                    }
                                
rate= Math.max(rate, set.cost);
    

                                    }
                                
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return rate;
    
}


                //@Throws(Exception.constructor)
            
    plan(route: Route, layer: GDGameLayer, width: number, height: number, diagonal: boolean, border: number, offsetX: number, offsetY: number){
route.pending= false;
    

    let obj: GDObject = layer.gdObject;;
    

                        if(this.provider != GDPathMotion.GRID)
                        
                                    {
                                    this.findRoute(obj.X(), obj.Y(), route.targetX, route.targetY, route.points);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let halfWidth: number = (layer.hasPathOrigin() ||  !(this.navigationCells.length === 0) ? 0 : (obj.width /2 | 0));;
    

    let halfHeight: number = (layer.hasPathOrigin() ||  !(this.navigationCells.length === 0) ? 0 : (obj.height /2 | 0));;
    

    let borderX: number = halfWidth +border | 0;;
    

    let borderY: number = halfHeight +border | 0;;
    

    let sx: number = Math.floorDiv((obj.X() +halfWidth -offsetX | 0), width)!;;
    

    let sy: number = Math.floorDiv((obj.Y() +halfHeight -offsetY | 0), height)!;;
    

    let tx: number = Math.floorDiv((route.targetX +halfWidth -offsetX | 0), width)!;;
    

    let ty: number = Math.floorDiv((route.targetY +halfHeight -offsetY | 0), height)!;;
    

                        if((sx != tx || sy != ty) && this.cost((offsetX +jr$imul(tx, width) +(width /2 | 0) | 0), (offsetY +jr$imul(ty, height) +(height /2 | 0) | 0), borderX, borderY) < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let left: number = Math.min(sx, tx) -32 | 0;;
    

    let top: number = Math.min(sy, ty) -32 | 0;;
    

    let cols: number = Math.abs((tx -sx | 0)) +65 | 0;;
    

    let rows: number = Math.abs((ty -sy | 0)) +65 | 0;;
    

                        if(cols < 1 || rows < 1 || jr$lmul(cols, rows) > 1000000)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let size: number = jr$imul(cols, rows);;
    

    let start: number = jr$imul((sy -top), cols) +sx -left | 0;;
    

    let end: number = jr$imul((ty -top), cols) +tx -left | 0;;
    

    let distances: number[] = new Array(size).fill(0);;
    

    let costs: number[] = new Array(size).fill(0);;
    

    let parent: number[] = new Array(size).fill(0);;
    

    let visited: boolean[] = new Array(size).fill(false);;
    

    let queue: PriorityQueue<Node> = new PriorityQueue();;
    
queue.add(new GDPathMotion.Node(start, 0));
    

        while(!queue.isEmpty())
        {

    let id: number = queue.remove()!.id;;
    

                        if(visited[id])
                        
                                    {
                                    

                        continue

                                    }
                                
visited[id]= true;
    

                        if(id == end)
                        
                                    {
                                    break;

                    

                                    }
                                

    let x: number = jr$rem(id, cols);;
    

    let y: number = jr$div(id, cols);;
    




                        for (
    let dy: number =  -1;dy <= 1; dy++)
        {




                        for (
    let dx: number =  -1;dx <= 1; dx++)
        {

                        if((!diagonal && jr$imul(dx, dy) != 0) || (x +dx | 0) < 0 || (x +dx | 0) >= cols || (y +dy | 0) < 0 || (y +dy | 0) >= rows)
                        
                                    {
                                    

                        continue

                                    }
                                

    let next: number = id +dx +jr$imul(dy, cols) | 0;;
    

                        if(visited[next])
                        
                                    {
                                    

                        continue

                                    }
                                

    let px: number = offsetX +jr$imul((x +dx +left), width) +(width /2 | 0) | 0;;
    

    let py: number = offsetY +jr$imul((y +dy +top), height) +(height /2 | 0) | 0;;
    

    let cost: number = this.cellCost(costs, next, px, py, borderX, borderY)!;;
    

                        if(cost < 0 || (jr$imul(dx, dy) != 0 && (this.cellCost(costs, (next -dx | 0), (px -jr$imul(dx, width) | 0), py, borderX, borderY) < 0 || this.cellCost(costs, (next -jr$imul(dy, cols) | 0), px, (py -jr$imul(dy, height) | 0), borderX, borderY) < 0)))
                        
                                    {
                                    

                        continue

                                    }
                                

    let d: number = distances[id] +Math.hypot(jr$imul(dx, width), jr$imul(dy, height)) *cost;;
    

                        if(distances[next] != 0 && distances[next] <= d)
                        
                                    {
                                    

                        continue

                                    }
                                
distances[next]= d;
    
parent[next]= id;
    
queue.add(new GDPathMotion.Node(next, d +Math.hypot(jr$imul((tx -x -dx -left), width), jr$imul((ty -y -dy -top), height))));
    
}

}

}


                        if(!visited[end]!)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
route.points.add([route.targetX,route.targetY]);
    

                        if(end != start)
                        
                                    {
                                    



                        for (
    let v: number = parent[end]!;v != start; v= parent[v]!)
        {
route.points.add([(offsetX +jr$imul((jr$rem(v, cols) +left), width) +(width /2 | 0) -halfWidth | 0),(offsetY +jr$imul((jr$div(v, cols) +top), height) +(height /2 | 0) -halfHeight | 0)]);
    
}


                                    }
                                
Collections.reverse(route.points);
    
}


                //@Throws(Exception.constructor)
            
    findRoute(x: number, y: number, tx: number, ty: number, points: ArrayList<number[]>){

                        if(!this.traversable(x, y) ||  !this.traversable(tx, ty))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let path: number[] = this.provider.findPath(jr$fround(jr$fround(Math.floorDiv((x -this.originX | 0), this.cellWidth)) +0.5), jr$fround(jr$fround(Math.floorDiv((y -this.originY | 0), this.cellHeight)) +0.5), jr$fround(jr$fround(Math.floorDiv((tx -this.originX | 0), this.cellWidth)) +0.5), jr$fround(jr$fround(Math.floorDiv((ty -this.originY | 0), this.cellHeight)) +0.5))!;;
    

                        if(path.length == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                




                        for (
    let i: number = 3;i < path.length -3; i= i +3 | 0)
        {
points.add([(this.originX +Math.round(jr$fround(path[i] *jr$fround(this.cellWidth))) | 0),(this.originY +Math.round(jr$fround(path[i +1] *jr$fround(this.cellHeight))) | 0)]);
    
}

points.add([tx,ty]);
    
}


                //@Throws(Exception.constructor)
            
    public step(layer: GDGameLayer, milliseconds: number, cellWidth: number, cellHeight: number, diagonal: boolean, speed: number, acceleration: number, rotate: boolean, rotationSpeed: number, offset: number, border: number, offsetX: number, offsetY: number){

    let route = this.routes.get(layer)!;;
    

                        if(!this.grids.containsKey(layer))
                        
                                    {
                                    this.grids.put(layer, [Math.max(1, cellWidth), Math.max(1, cellHeight), (diagonal ? 1 : 0),border,offsetX,offsetY]);
    

                                    }
                                

                        if(route == 
                                    null
                                 || milliseconds <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let obj: GDObject = layer.gdObject;;
    

                        if(route.pending)
                        
                                    {
                                    this.plan(route, layer, Math.max(1, cellWidth), Math.max(1, cellHeight), diagonal, border, offsetX, offsetY);
    

                                    }
                                

    let seconds: number = Number(milliseconds) *0.001;;
    

    let limitSpeed: number = jr$num(this.speedLimits!.getOrDefault(layer, speed));;
    
route.speed= (acceleration > 0 ? Math.min(limitSpeed, route.speed +acceleration *seconds) : limitSpeed);
    

    let remaining: number = route.speed *seconds;;
    

        while(route.next < route.points.length && remaining > 0)
        {

    let point: number[] = route.points.get(route.next)!;;
    

    let dx: number = point[0] -route.x;;
    

    let dy: number = point[1] -route.y;;
    

    let distance: number = Math.hypot(dx, dy)!;;
    

                        if(distance > 0)
                        
                                    {
                                    route.heading= Math.toDegrees(Math.atan2(dy, dx));
    

                                    }
                                

                        if(rotate && distance > 0)
                        
                                    {
                                    
    let turn: number = Math.IEEEremainder(route.heading +offset -route.angle, 360)!;;
    

    let limit: number = rotationSpeed *seconds;;
    
route.angle += Math.max( -limit, Math.min(turn, limit));
    
obj.setAngle$overload2((jr$l2i(jr$d2l(Math.round(route.angle))) << 16 >> 16), layer);
    

                                    }
                                

                        if(distance <= remaining)
                        
                                    {
                                    route.x= point[0]!;
    
route.y= point[1]!;
    
remaining -= distance;
    
route.next= route.next +1 | 0;
    

                                    }
                                
                        else {
                            route.x += dx *remaining /distance;
    
route.y += dy *remaining /distance;
    
break;

                    

                        }
                            
}


                        if(!route.points.isEmpty())
                        
                                    {
                                    obj.setX$overload2(jr$l2i(jr$d2l(Math.round(route.x))));
    
obj.setY$overload2(jr$l2i(jr$d2l(Math.round(route.y))));
    
layer.updatePosition();
    

                                    }
                                

                        if(route.next >= route.points.length)
                        
                                    {
                                    this.routes.remove(layer);
    

                                    }
                                
}


}

