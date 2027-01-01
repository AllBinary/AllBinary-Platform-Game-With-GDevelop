
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { HashMap } from '../../../../java/util/HashMap.js';
//not GWT import const HashMap

import { Random } from '../../../../java/util/Random.js';
//not GWT import const Random

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

import { GDObject } from '../../../../org/allbinary/game/layout/GDObject.js';
//not GWT import const GDObject

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDInstructionOperands } from './GDInstructionOperands.js';
//sameFolderImports - not GWT import - same folder const GDInstructionOperands
import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
import { GDInstruction } from './GDInstruction.js';
//sameFolderImports - not GWT import - same folder const GDInstruction
import { GDExtensionObjectList } from './GDExtensionObjectList.js';
//sameFolderImports - not GWT import - same folder const GDExtensionObjectList

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$div(a: number, b: number): number { if (b === 0) jr$zero(); return a / b | 0; }
const jr$imul = globalThis.Math.imul;
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$rem(a: number, b: number): number { if (b === 0) jr$zero(); return a % b | 0; }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$seqi(a: any, b: any): boolean { return b != null && a.length === b.length && (a === b || a.toUpperCase().toLowerCase() === b.toUpperCase().toLowerCase()); }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Event extension implemented with tile coordinates. Positive cells are one-based room IDs. 
export class GDDungeonGenerator
            extends Object
         {
        

    static readonly CORRIDOR: number =  -1;

    static readonly FLOOR: number =  -2;

    private static readonly MAX_CELLS: number = 65536;

    static enabled(value: string): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$seqi("yes", value) || jr$seqi("true", value) || ("1" === value);
    
}


                //@Throws(Exception.constructor)
            
    static generate(call: GDInstruction, cave: boolean, objects: HashMap<string, GDExtensionObjectList>, images: HashMap<string, string>): boolean{

    let tile: number = jr$d2i(call.n(1));;
    

    let width: number = jr$d2i(call.n(2));;
    

    let height: number = jr$d2i(call.n(3));;
    

                        if(tile <= 0 || width < 3 || height < 3 || width > jr$div(GDDungeonGenerator.MAX_CELLS, height) || tile > jr$div(2.147483647E9, Math.max(width, height)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

    let map: GDDungeonGenerator = new GDDungeonGenerator(width, height, call.state.instanceRandom);;
    

    let layer: string = GDInstructionOperands.unquote(call.p((cave ? 6 : 8)))!;;
    

    let clear: boolean = GDDungeonGenerator.enabled(call.p((cave ? 11 : 19)))!;;
    

    let floor: string = call.p(5)!;;
    

    let wall: string = call.p((cave ? 12 : 20))!;;
    

                        if(!objects.containsKey(floor) || (!cave &&  !objects.containsKey(call.p(6))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

                        if(cave)
                        
                                    {
                                    map.cave(call.n(8), jr$d2i(call.n(9)), jr$d2i(call.n(10)));
    

                                    }
                                
                        else {
                            map.rooms(jr$d2i(call.n(7)), jr$d2i(call.n(9)), jr$d2i(call.n(10)), jr$d2i(call.n(11)), jr$d2i(call.n(12)), jr$d2i(call.n(15)), jr$d2i(call.n(17)), GDDungeonGenerator.enabled(call.p(16)), jr$d2i(call.n(18)));
    

                        }
                            
call.variables.set(call.scene, "__DungeonGenerator.StepsTaken", map.steps);
    
call.variables.set(call.scene, "__DungeonGenerator.WalkerRestarts", map.restarts);
    

    let state: GDInstructionState = call.state;;
    

                        if(state.dungeonLayers!.add(layer))
                        
                                    {
                                    state.centerWorldView(layer, ((jr$imul(width, tile) -call.util.SceneWindowWidth() | 0) /2 | 0), ((jr$imul(height, tile) -call.util.SceneWindowHeight() | 0) /2 | 0));
    

    let preview: number = call.numericVariable(call.scene, "ZoomTarget")!;;
    

                        if(preview > 0)
                        
                                    {
                                    state.setCameraZoom(layer, preview);
    

                                    }
                                

                                    }
                                




                        for (
    let i: number = 0;i < map.rooms_.length; i++)
        {

    let bounds: number[] = map.rooms_.get(i)!;;
    

    let room: GDGameLayer = GDDungeonGenerator.place(state, objects.get(floor), images.get(floor), layer, jr$imul(tile, bounds[0]), jr$imul(tile, bounds[1]), jr$imul(tile, bounds[2]), jr$imul(tile, bounds[3]))!;;
    
state.variables.set(room.gdObject, "__DungeonGenerator.RoomID", (i +1 | 0));
    
state.variables.set(room.gdObject, "__DungeonGenerator.RoomWidth", bounds[2]!);
    
state.variables.set(room.gdObject, "__DungeonGenerator.RoomHeight", bounds[3]!);
    
state.variables.set(room.gdObject, "__DungeonGenerator.Visited", true);
    
}





                        for (
    let cell: number = 0;cell < map.tiles.length; cell++)
        {

    let kind: number = map.tiles[cell]!;;
    

                        if(kind > 0)
                        
                                    {
                                    

                        continue

                                    }
                                

    let name: string;;
    

                        if(kind == GDDungeonGenerator.FLOOR)
                        
                                    {
                                    name= floor;
    

                                    }
                                
                             else 
                        if(kind == GDDungeonGenerator.CORRIDOR)
                        
                                    {
                                    name= call.p(6);
    

                                    }
                                
                             else 
                        if(objects.containsKey(wall) && map.neighbors(cell) != 0)
                        
                                    {
                                    name= wall;
    

                                    }
                                
                             else 
                        if(!clear && objects.containsKey(call.p(4)))
                        
                                    {
                                    name= call.p(4);
    

                                    }
                                
                        else {
                            

                        continue

                        }
                            

    let item: GDGameLayer = GDDungeonGenerator.place(state, objects.get(name), images.get(name), layer, jr$imul(tile, (jr$rem(cell, width))), jr$imul(tile, (jr$div(cell, width))), tile, tile)!;;
    

                        if(kind == GDDungeonGenerator.CORRIDOR)
                        
                                    {
                                    state.variables.set(item.gdObject, "__DungeonGenerator.IsRoomEntrance", (map.entrance(cell) ? 1 : 0));
    

                                    }
                                
                             else 
                        if(kind == GDDungeonGenerator.FLOOR && GDDungeonGenerator.enabled(call.p(13)))
                        
                                    {
                                    state.variables.set(item.gdObject, "__DungeonGenerator.Neighbors", map.neighbors(cell));
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


                //@Throws(Exception.constructor)
            
    static place(state: GDInstructionState, factory: GDExtensionObjectList, image: string, layer: string, x: number, y: number, width: number, height: number): GDGameLayer{

    let item: GDGameLayer = factory.createSized(state, x, y, layer, width, height, ((image.length === 0) ? GDObject.NO_SHARED_FRAME : state.worldImage(image)))!;;
    
item.setTextGeometry(width, height);
    
item.viewZoom= state.cameraZoom(layer);
    
item.viewOriginX= state.cameraLeft(layer);
    
item.viewOriginY= state.cameraTop(layer);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return item;
    
}


    private readonly random: Random;

    readonly width: number;

    readonly height: number;

    readonly tiles: number[];

    readonly rooms_: ArrayList<number[]> = new ArrayList();

    steps: number= 0;

    restarts: number= 0;

 constructor (width: number, height: number, random: Random){

            super();
        
                        if(width < 3 || height < 3 || width > jr$div(GDDungeonGenerator.MAX_CELLS, height))
                        
                                    {
                                    


                            throw new IllegalArgumentException("Invalid dungeon grid");
                    

                                    }
                                
this.width= width;
    
this.height= height;
    
this.tiles= new Array(jr$imul(width, height)).fill(0);
    
this.random= random;
    
}


    range(min: number, max: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return min +this.random.nextInt(Math.max(1, (max -min +1 | 0))) | 0;
    
}


    free(x: number, y: number, w: number, h: number): boolean{




                        for (
    let row: number = y -1 | 0;row <= (y +h | 0); row= row +1 | 0)
        {




                        for (
    let col: number = x -1 | 0;col <= (x +w | 0); col= col +1 | 0)
        {

                        if(this.tiles[jr$imul(row, this.width) +col] != 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


    rooms(count: number, minW: number, maxW: number, minH: number, maxH: number, attempts: number, thickness: number, loop: boolean, extra: number){

                        if(minW > (this.width -2 | 0) || minH > (this.height -2 | 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                




                        for (
    let attempt: number = 0;attempt < attempts && this.rooms_.length < count; attempt= attempt +1 | 0)
        {

    let w: number = this.range(Math.max(1, minW), Math.min((this.width -2 | 0), maxW))!;;
    

    let h: number = this.range(Math.max(1, minH), Math.min((this.height -2 | 0), maxH))!;;
    

    let x: number = this.range(1, (this.width -w -1 | 0))!;;
    

    let y: number = this.range(1, (this.height -h -1 | 0))!;;
    

                        if(!this.free(x, y, w, h))
                        
                                    {
                                    

                        continue

                                    }
                                
this.rooms_.add([x,y,w,h]);
    




                        for (
    let row: number = y;row < (y +h | 0); row++)
        {




                        for (
    let col: number = x;col < (x +w | 0); col++)
        {
this.tiles[jr$imul(row, this.width) +col]= this.rooms_.length;
    
}

}

}


    let size: number = this.rooms_.length!;;
    

                        if(size < 2)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                




                        for (
    let i: number = 1;i < size; i++)
        {
this.join((i -1 | 0), i, thickness);
    
}


                        if(loop && size > 2)
                        
                                    {
                                    this.join((size -1 | 0), 0, thickness);
    

                                    }
                                




                        for (
    let i: number = 0;i < extra; i++)
        {

    let start: number = this.random.nextInt(size)!;;
    
this.join(start, jr$rem((start +this.range(1, (size -1 | 0))) | 0, size), thickness);
    
}

}


    join(from: number, to: number, thickness: number){

    let a: number[] = this.rooms_.get(from)!;;
    

    let b: number[] = this.rooms_.get(to)!;;
    

    let x: number = a[0] +(a[2] /2 | 0) | 0;;
    

    let y: number = a[1] +(a[3] /2 | 0) | 0;;
    

    let targetX: number = b[0] +(b[2] /2 | 0) | 0;;
    

    let targetY: number = b[1] +(b[3] /2 | 0) | 0;;
    

    let horizontal: boolean = this.random.nextBoolean()!;;
    

    let size: number = Math.max(1, Math.min(thickness, Math.min(this.width, this.height)))!;;
    

        while(x != targetX || y != targetY)
        {

                        if(x != targetX && (horizontal || y == targetY))
                        
                                    {
                                    x= x +((x < targetX ? 1 :  -1)) | 0;
    

                                    }
                                
                        else {
                            y= y +((y < targetY ? 1 :  -1)) | 0;
    

                        }
                            




                        for (
    let row: number = Math.max(1, (y -(size /2 | 0) | 0))!;row < Math.min((this.height -1 | 0), (y +((size +1 | 0) /2 | 0) | 0)); row++)
        {




                        for (
    let col: number = Math.max(1, (x -(size /2 | 0) | 0))!;col < Math.min((this.width -1 | 0), (x +((size +1 | 0) /2 | 0) | 0)); col++)
        {

    let cell: number = jr$imul(row, this.width) +col | 0;;
    

                        if(this.tiles[cell] == 0)
                        
                                    {
                                    this.tiles[cell]= GDDungeonGenerator.CORRIDOR;
    

                                    }
                                
}

}

this.steps= this.steps +1 | 0;
    
}

}


    cave(fraction: number, brush: number, border: number){

    let margin: number = Math.max(1, border)!;;
    

                        if(margin > ((Math.min(this.width, this.height) -1 | 0) /2 | 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let target: number = Math.min(jr$imul((this.width -2 *margin), (this.height -2 *margin)), jr$l2i(jr$d2l(Math.round(Math.min(1, fraction) *this.tiles.length))))!;;
    

    let frontier: number[] = new Array(this.tiles.length).fill(0);;
    

    let queued: boolean[] = new Array(this.tiles.length).fill(false);;
    

    let center: number = jr$imul((this.height /2 | 0), this.width) +(this.width /2 | 0) | 0;;
    

    let head: number = center;;
    
frontier[0]= head;
    
queued[head]= true;
    

    let active: number = 1;;
    

    let carved: number = 0;;
    

    let retraced: number = 0;;
    

    let directions: number[] = [1, -1,this.width,( -this.width | 0)];;
    

    let size: number = Math.max(1, Math.min(brush, Math.min(this.width, this.height)))!;;
    

        while(carved < target && active > 0)
        {

                        if(retraced >= (size *4 | 0))
                        
                                    {
                                    
    let index: number = this.random.nextInt(active)!;;
    
head= frontier[index]!;
    
frontier[index]= frontier[--active]!;
    

                        if(this.tiles[head] != 0)
                        
                                    {
                                    

                        continue

                                    }
                                
this.restarts= this.restarts +1 | 0;
    

                                    }
                                

    let previous: number = carved;;
    

    let x: number = jr$rem(head, this.width);;
    

    let y: number = jr$div(head, this.width);;
    




                        for (
    let row: number = Math.max(margin, (y -(size /2 | 0) | 0))!;row < Math.min((this.height -margin | 0), (y +((size +1 | 0) /2 | 0) | 0)); row++)
        {




                        for (
    let col: number = Math.max(margin, (x -(size /2 | 0) | 0))!;col < Math.min((this.width -margin | 0), (x +((size +1 | 0) /2 | 0) | 0)); col++)
        {

    let cell: number = jr$imul(row, this.width) +col | 0;;
    

                        if(this.tiles[cell] != 0)
                        
                                    {
                                    

                        continue

                                    }
                                
this.tiles[cell]= GDDungeonGenerator.FLOOR;
    
carved= carved +1 | 0;
    

                        for (const delta of directions)
        {

    let next: number = cell +delta | 0;;
    

    let nx: number = jr$rem(next, this.width);;
    

    let ny: number = jr$div(next, this.width);;
    

                        if(!queued[next]! && this.tiles[next] == 0 && nx >= margin && nx < (this.width -margin | 0) && ny >= margin && ny < (this.height -margin | 0))
                        
                                    {
                                    frontier[active++]= next;
    
queued[next]= true;
    

                                    }
                                
}

}

}

this.steps= this.steps +1 | 0;
    
retraced= (previous == carved ? (retraced +1 | 0) : 0);
    

    let next: number = head +directions[this.random.nextInt(4)] | 0;;
    

                        if(jr$rem(next, this.width) < margin || jr$rem(next, this.width) >= (this.width -margin | 0) || jr$div(next, this.width) < margin || jr$div(next, this.width) >= (this.height -margin | 0))
                        
                                    {
                                    head= center;
    
this.restarts= this.restarts +1 | 0;
    

                                    }
                                
                        else {
                            head= next;
    

                        }
                            
}

}


    neighbors(cell: number): number{

    let count: number = 0;;
    




                        for (
    let dy: number =  -1;dy <= 1; dy++)
        {




                        for (
    let dx: number =  -1;dx <= 1; dx++)
        {

    let x: number = jr$rem(cell, this.width) +dx | 0;;
    

    let y: number = jr$div(cell, this.width) +dy | 0;;
    

                        if((dx == 0 && dy == 0) || x < 0 || y < 0 || x >= this.width || y >= this.height)
                        
                                    {
                                    

                        continue

                                    }
                                

    let adjacent: number = this.tiles[jr$imul(y, this.width) +x]!;;
    

                        if(adjacent != 0)
                        
                                    {
                                    count= count +1 | 0;
    

                                    }
                                
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return count;
    
}


    entrance(cell: number): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.tiles[cell] == GDDungeonGenerator.CORRIDOR && (this.tiles[cell -1] > 0 || this.tiles[cell +1] > 0 || this.tiles[cell -this.width] > 0 || this.tiles[cell +this.width] > 0);
    
}


}

