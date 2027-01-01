
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
        
            import { System } from '../../../../java/lang/System.js';
        
            import { Integer } from '../../../../java/lang/Integer.js';
        
import { Arrays } from '../../../../java/util/Arrays.js';
//not GWT import const Arrays

import { Image } from '../../../../javax/microedition/lcdui/Image.js';
//not GWT import const Image

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDWorldImage } from './GDWorldImage.js';
//sameFolderImports - not GWT import - same folder const GDWorldImage
import { GDGameLayer } from './GDGameLayer.js';
//sameFolderImports - not GWT import - same folder const GDGameLayer

function jr$div(a: number, b: number): number { if (b === 0) jr$zero(); return a / b | 0; }
const jr$imul = globalThis.Math.imul;
function jr$regex(a: string, flags: string, isWhole?: boolean): RegExp { const m = /^\(\?([ims]+)\)/.exec(a); const b = m ? a.substring(m[0]!.length) : a; return new RegExp(isWhole ? '^(?:' + b + ')$' : b, flags + (m ? m[1] : '')); }
function jr$rem(a: number, b: number): number { if (b === 0) jr$zero(); return a % b | 0; }
function jr$split(a: any, b: string, limit: number = 0): string[] { const c = jr$regex(b, 'g'); const d: string[] = []; let start = 0; let m; while ((limit <= 0 || d.length < limit - 1) && (m = c.exec(a)) !== null) { if (m[0]!.length === 0) { c.lastIndex++; if (m.index === 0 || m.index >= a.length) continue; } d.push(a.substring(start, m.index)); start = m.index + m[0]!.length; } if (d.length === 0) return [a]; d.push(a.substring(start)); if (limit === 0) while (d.length > 0 && d[d.length - 1] === '') d.pop(); return d; }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// One editable square-tile layer, with shared visual and platform state. 
export class GDMutableGrid
            extends Object
         {
        

    public static readonly EMPTY: GDMutableGrid = new GDMutableGrid();

    private columns: number= 0;

    private rows: number= 0;

    private size: number= 0;

    private stride: number= 0;

    private ids: number[] = [];

    private source: number[] = [];

    private picture: number[] = [];

    private solid: boolean[] = [];

    public bounds: number[] = [];

    public constructor(...args: any[]) {
        super();if(args.length === 0) {
            
            this.constructor$GDMutableGrid$0();
            
        }
        else if(args.length === 7) {
            
            this.constructor$GDMutableGrid$1(args[0], args[1], args[2], args[3], args[4], args[5], args[6]);
            
        }
        
    }
    
    private constructor$GDMutableGrid$0(): void {
        
    }
    
    private constructor$GDMutableGrid$1(map: GDGameLayer, resource: string, columns: number, rows: number, size: number, cells: string, collision: string): void {
        this.columns= columns;
    
this.rows= rows;
    
this.size= size;
    

    let image: Image = GDWorldImage.load(resource)!;;
    
this.stride= image.getWidth();
    
this.source= new Array(jr$imul(this.stride, image.getHeight())).fill(0);
    
image.getRGB(this.source, 0, this.stride, 0, 0, this.stride, image.getHeight());
    
this.solid= new Array(jr$imul(jr$div(this.stride, size), (jr$div(image.getHeight(), size)))).fill(false);
    

                        for (const token of jr$split(collision, ","))
        {

                        if(!(token.trim().length === 0))
                        
                                    {
                                    this.solid[Integer.parseInt(token.trim())]= true;
    

                                    }
                                
}

this.picture= new Array(jr$imul(jr$imul(jr$imul(columns, rows), size), size)).fill(0);
    

    let tokens: string[] = jr$split(cells, ",")!;;
    

                        if(tokens.length != jr$imul(columns, rows))
                        
                                    {
                                    


                            throw new IllegalArgumentException("Bad grid length");
                    

                                    }
                                
this.ids= new Array(tokens.length).fill(0);
    




                        for (
    let i: number = 0;i < this.ids.length; i++)
        {
this.ids[i]= Integer.parseInt(tokens[i]!);
    
this.copyCell(i);
    
}

this.rebuild(map);
    

    }
    
    copyCell(at: number){

    let id: number = this.ids[at]!;;
    

    let across: number = jr$div(this.stride, this.size);;
    

    let from: number = jr$imul((jr$imul(jr$div(id, across), this.stride) +jr$rem(id, across)), this.size);;
    

    let width: number = jr$imul(this.columns, this.size);;
    

    let to: number = jr$imul((jr$imul(jr$div(at, this.columns), width) +jr$rem(at, this.columns)), this.size);;
    




                        for (
    let y: number = 0;y < this.size; y++)
        {

                        if(id < 0)
                        
                                    {
                                    Arrays.fill(this.picture, (to +jr$imul(y, width) | 0), (to +jr$imul(y, width) +this.size | 0), 0);
    

                                    }
                                
                        else {
                            System.arraycopy(this.source, (from +jr$imul(y, this.stride) | 0), this.picture, (to +jr$imul(y, width) | 0), this.size);
    

                        }
                            
}

}


    rebuild(map: GDGameLayer){
map.worldImage[0]!.setFrame(this.picture);
    

    let rectangles: number[] = new Array((this.ids.length *4 | 0)).fill(0);;
    

    let used: number = 0;;
    




                        for (
    let i: number = 0;i < this.ids.length; i++)
        {

    let id: number = this.ids[i]!;;
    

                        if(id < 0 ||  !this.solid[id]!)
                        
                                    {
                                    

                        continue

                                    }
                                

    let x: number = jr$rem(i, this.columns);;
    

    let y: number = jr$div(i, this.columns);;
    

    let left: number = jr$div(jr$imul(x, map.gdObject!.width), this.columns);;
    

    let top: number = jr$div(jr$imul(y, map.gdObject!.height), this.rows);;
    
rectangles[used++]= left;
    
rectangles[used++]= top;
    
rectangles[used++]= jr$div(jr$imul((x +1), map.gdObject!.width), this.columns) -left | 0;
    
rectangles[used++]= jr$div(jr$imul((y +1), map.gdObject!.height), this.rows) -top | 0;
    
}

this.bounds= Arrays.copyOf(rectangles, used);
    
map.tileSurfaces= Arrays.copyOf(this.bounds, this.bounds.length);
    




                        for (
    let r: number = 0;r < used; r= r +4 | 0)
        {
map.tileSurfaces[r +2]= map.tileSurfaces[r +2] +map.tileSurfaces[r] | 0;
    
map.tileSurfaces[r +3]= map.tileSurfaces[r +3] +map.tileSurfaces[r +1] | 0;
    
}

}


    public at(map: GDGameLayer, cursor: GDGameLayer): number{

    let x: number = cursor.gdObject!.CenterX() -map.gdObject!.X() | 0;;
    

    let y: number = cursor.gdObject!.CenterY() -map.gdObject!.Y() | 0;;
    

                        if(x < 0 || y < 0 || x >= map.gdObject!.width || y >= map.gdObject!.height)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return  -1;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$imul((jr$div(jr$imul(y, this.rows), map.gdObject!.height)), this.columns) +jr$div(jr$imul(x, this.columns), map.gdObject!.width) | 0;
    
}


    public id(cell: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (cell < 0 || cell >= this.ids.length ?  -1 : this.ids[cell]);
    
}


    public set(map: GDGameLayer, cell: number, value: number){

                        if(cell < 0 || cell >= this.ids.length || value <   -1 || value >= this.solid.length || this.ids[cell] == value)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.ids[cell]= value;
    
this.copyCell(cell);
    
this.rebuild(map);
    
}


                //@Throws(Exception.constructor)
            
    public snap(map: GDGameLayer, cursor: GDGameLayer, cell: number){

                        if(cell < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let x: number = map.gdObject!.X() +jr$div(jr$imul((2 *(jr$rem(cell, this.columns)) +1), map.gdObject!.width), (2 *this.columns) | 0) | 0;;
    

    let y: number = map.gdObject!.Y() +jr$div(jr$imul((2 *(jr$div(cell, this.columns)) +1), map.gdObject!.height), (2 *this.rows) | 0) | 0;;
    
cursor.setPosition((x -(cursor.gdObject!.width /2 | 0) | 0), (y -(cursor.gdObject!.height /2 | 0) | 0), cursor.getZP());
    
cursor.updateGDObject(0);
    
}


}

