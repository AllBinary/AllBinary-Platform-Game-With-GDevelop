
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { Arrays } from '../../../../java/util/Arrays.js';
//not GWT import const Arrays

import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDWorldImage } from './GDWorldImage.js';
//sameFolderImports - not GWT import - same folder const GDWorldImage

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$div(a: number, b: number): number { if (b === 0) jr$zero(); return a / b | 0; }
const jr$imul = globalThis.Math.imul;
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$rem(a: number, b: number): number { if (b === 0) jr$zero(); return a % b | 0; }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Inverse-square samples in scene space. Render and collision share the same threshold contour. 
export class GDMarchingField
            extends Object
         {
        

    public static readonly EMPTY: GDMarchingField = new GDMarchingField(0, 0, 1, 1);

    static combine(old: number, value: number, operation: string): number{



        switch (operation) {
            case "Addition": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return old +value;
    
}
case "Subtraction": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return old -value;
    
}
case "Multiplication": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return old *value;
    
}
case "Minimum": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.min(old, value);;
    
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.max(old, value);;
    
}

        }       
        
    
}


    private cellWidth_: number= 0.0;

    private cellHeight_: number= 0.0;

    private threshold_: number = 1;

    private outside: boolean= false;

    private interpolated: boolean= false;

    private territoryBorder: number = 19;

    private values: number[][];

    private readonly width_: number;

    private readonly height_: number;

    private runs: number[] = [];

    private bounds: number[] = [];

    private dirty: boolean= false;

    private hitboxesDirty: boolean= false;

    private pixels: number[] = [];

    private fill: number= 0;

    private firstRow: number= 0;

    private lastRow: number= 0;

    public setFill(red: number, green: number, blue: number, alpha: number){
this.fill= (alpha<<24) | (red<<16) | (green<<8) | blue;
    
this.pixels= new Array(jr$imul(this.width_, this.height_)).fill(0);
    
this.dirty= true;
    
}


    public fillOpacity(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.fill>>>24;
    
}


    public setFillColor(color: number){

    let next: number = (this.fill&-16777216) | (color&0xffffff);;
    

                        if(this.fill != next && this != GDMarchingField.EMPTY)
                        
                                    {
                                    this.fill= next;
    
this.dirty= true;
    

                                    }
                                
}


    public setFillOpacity(opacity: number){

    let next: number = (this.fill&0xffffff) | (Math.max(0, Math.min(255, opacity))<<24);;
    

                        if(this.fill != next && this != GDMarchingField.EMPTY)
                        
                                    {
                                    this.fill= next;
    
this.dirty= true;
    

                                    }
                                
}


    public threshold(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.threshold_;
    
}


    public cellWidth(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.cellWidth_;
    
}


    public cellHeight(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.cellHeight_;
    
}


    public fillOutside(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.outside;
    
}


    public setInterpolated(value: boolean){
this.interpolated= value;
    
}


    public setThreshold(threshold: number){

                        if(this != GDMarchingField.EMPTY && this.threshold_ != threshold)
                        
                                    {
                                    this.threshold_= threshold;
    
this.dirty= true;
    
this.hitboxesDirty= true;
    

                                    }
                                
}


    public setFillOutside(value: boolean){

                        if(this != GDMarchingField.EMPTY && this.outside != value)
                        
                                    {
                                    this.outside= value;
    
this.dirty= true;
    

                                    }
                                
}


    public setCellSize(width: number, height: number){

                        if(this == GDMarchingField.EMPTY || width < 1 || height < 1 || Number.isNaN(width) || Number.isNaN(height))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(width != this.cellWidth_ || height != this.cellHeight_)
                        
                                    {
                                    this.cellWidth_= width;
    
this.cellHeight_= height;
    

                        if(this.interpolated)
                        
                                    {
                                    this.clear();
    

                                    }
                                
this.dirty= true;
    
this.hitboxesDirty= true;
    

                                    }
                                
}


    public valueAt(x: number, y: number): number{

    let column: number = jr$d2i(Math.floor(x /this.cellWidth_));;
    

    let row: number = jr$d2i(Math.floor(y /this.cellHeight_));;
    

                        if(row < 0 || column < 0 || row >= this.values.length || column >= this.values[0]!.length)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

                        if(!this.interpolated)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.values[row]![column]!;
    

                                    }
                                

                        if((row +1 | 0) >= this.rows() || (column +1 | 0) >= this.columns())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

    let gridX: number = x /this.cellWidth_;;
    

    let gridY: number = y /this.cellHeight_;;
    

    let weighted: number = 0;;
    

    let total: number = 0;;
    




                        for (
    let v: number = row;v <= (row +1 | 0); v= v +1 | 0)
        {




                        for (
    let u: number = column;u <= (column +1 | 0); u= u +1 | 0)
        {

    let distance: number = Math.hypot(u -gridX, v -gridY)!;;
    

                        if(distance == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.values[v]![u]!;
    

                                    }
                                
weighted += this.values[v]![u] /distance;
    
total += 1 /distance;
    
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return weighted /total;
    
}


    public contains(x: number, y: number): boolean{

                        if(this.interpolated && this.outside)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.valueAt(x, y) < this.threshold_;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.valueAt(x, y) > this.threshold_;
    
}


    public initializeTerritory(border: number){

                        if(this == GDMarchingField.EMPTY)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.territoryBorder= border;
    
this.clear();
    
this.stroke$overload1(0, 0, this.width_, 0, border, 1.5, false);
    
this.stroke$overload1(this.width_, 0, this.width_, this.height_, border, 1.5, false);
    
this.stroke$overload1(this.width_, this.height_, 0, this.height_, border, 1.5, false);
    
this.stroke$overload1(0, this.height_, 0, 0, border, 1.5, false);
    
this.draw();
    
this.updateHitboxes();
    
}


    public completion(): number{

    let start: number = this.territoryBorder *1.5;;
    

    let strideX: number = (this.width_ -2 *start) /9;;
    

    let strideY: number = (this.height_ -2 *start) /9;;
    

    let count: number = 0;;
    




                        for (
    let y: number = 0;y < 10; y++)
        {




                        for (
    let x: number = 0;x < 10; x++)
        {

                        if(this.valueAt(start +x *strideX, start +y *strideY) > 1)
                        
                                    {
                                    count= count +1 | 0;
    

                                    }
                                
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return count;
    
}


    private floodQueue: number[] = [];

    visit(x: number, y: number, threshold: number, fillValue: number, erase: boolean, count: number): number{

                        if(x < 0 || x >= this.columns() || y < 0 || y >= this.rows())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return count;
    

                                    }
                                

    let old: number = this.values[y]![x]!;;
    

                        if(old == fillValue || ((erase ? old <= threshold : old >= threshold)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return count;
    

                                    }
                                
this.values[y]![x]= fillValue;
    
this.floodQueue[count]= jr$imul(y, this.columns()) +x | 0;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return count +1 | 0;
    
}


    public flood(originX: number, originY: number, limit: number, thickness: number, cappingRatio: number, erase: boolean){

                        if(this == GDMarchingField.EMPTY)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let columns: number = this.columns()!;;
    

    let rows: number = this.rows()!;;
    

                        if(this.floodQueue!.length < jr$imul(rows, columns))
                        
                                    {
                                    this.floodQueue= new Array(jr$imul(rows, columns)).fill(0);
    

                                    }
                                

    let radius: number = thickness /this.cellWidth_;;
    

    let fillValue: number = (erase ? 0 : Math.max(limit, radius *radius *1024 *1024));;
    

    let count: number = this.visit(jr$l2i(jr$d2l(Math.round(originX /this.cellWidth_))), jr$l2i(jr$d2l(Math.round(originY /this.cellHeight_))), limit, fillValue, erase, 0)!;;
    

                        if(count == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                




                        for (
    let i: number = 0;i < count; i++)
        {

    let x: number = jr$rem(this.floodQueue[i], columns);;
    

    let y: number = jr$div(this.floodQueue[i], columns);;
    
count= this.visit((x -1 | 0), y, limit, fillValue, erase, count);
    
count= this.visit((x +1 | 0), y, limit, fillValue, erase, count);
    
count= this.visit(x, (y -1 | 0), limit, fillValue, erase, count);
    
count= this.visit(x, (y +1 | 0), limit, fillValue, erase, count);
    
}


                        if(cappingRatio > 0 && thickness > 0)
                        
                                    {
                                    



                        for (
    let i: number = 0;i < count; i++)
        {

    let x: number = jr$rem(this.floodQueue[i], columns);;
    

    let y: number = jr$div(this.floodQueue[i], columns);;
    

                        if((x > 0 && this.values[y]![x -1] != fillValue) || ((x +1 | 0) < columns && this.values[y]![x +1] != fillValue) || (y > 0 && this.values[y -1]![x] != fillValue) || ((y +1 | 0) < rows && this.values[y +1]![x] != fillValue))
                        
                                    {
                                    this.stroke$overload1(x *this.cellWidth_, y *this.cellHeight_, x *this.cellWidth_, y *this.cellHeight_, thickness, cappingRatio, erase);
    
this.values[y]![x]= fillValue;
    

                                    }
                                
}


                                    }
                                
this.dirty= true;
    
this.hitboxesDirty= true;
    
}


    public width(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.width_;
    
}


    public height(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.height_;
    
}


    public columns(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.values[0]!.length;
    
}


    public rows(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.values.length;
    
}


    public setGridValue(column: number, row: number, value: number){

                        if(this == GDMarchingField.EMPTY || column < 0 || row < 0 || column >= this.columns() || row >= this.rows())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.values[row]![column] != value)
                        
                                    {
                                    this.values[row]![column]= value;
    
this.dirty= true;
    
this.hitboxesDirty= true;
    

                                    }
                                
}


    public transform(coefficient: number, offset: number){

                        if(this == GDMarchingField.EMPTY)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        for (const row of this.values)
        {




                        for (
    let x: number = 0;x < row.length; x++)
        {
row[x]= (coefficient == 0 ? offset : coefficient *row[x] +offset);
    
}

}

this.dirty= true;
    
this.hitboxesDirty= true;
    
}


    public clamp(minimum: number, maximum: number){

                        if(this == GDMarchingField.EMPTY)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        for (const row of this.values)
        {




                        for (
    let x: number = 0;x < row.length; x++)
        {
row[x]= Math.max(minimum, Math.min(maximum, row[x]!));
    
}

}

this.dirty= true;
    
this.hitboxesDirty= true;
    
}


    public hill(centerX: number, centerY: number, height: number, radius: number, opacity: number, cappingRatio: number, operation: string){

                        if(this == GDMarchingField.EMPTY || radius <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let peak: number = Math.max(1, height)!;;
    

    let scale: number = Math.log(peak) *this.cellWidth_ *this.cellWidth_ /(radius *radius);;
    

    let reach: number = radius *cappingRatio;;
    

    let firstX: number = Math.max(0, jr$d2i(Math.floor((centerX -reach) /this.cellWidth_)))!;;
    

    let lastX: number = Math.min((this.columns() -1 | 0), jr$d2i(Math.ceil((centerX +reach) /this.cellWidth_)))!;;
    

    let firstY: number = Math.max(0, jr$d2i(Math.floor((centerY -reach) /this.cellHeight_)))!;;
    

    let lastY: number = Math.min((this.rows() -1 | 0), jr$d2i(Math.ceil((centerY +reach) /this.cellHeight_)))!;;
    




                        for (
    let y: number = firstY;y <= lastY; y= y +1 | 0)
        {

    let dy: number = y -centerY /this.cellHeight_;;
    




                        for (
    let x: number = firstX;x <= lastX; x= x +1 | 0)
        {

    let dx: number = x -centerX /this.cellWidth_;;
    

    let distanceSquared: number = Math.max(1.0 /(1024 *1024), dx *dx +dy *dy)!;;
    

    let strength: number = opacity *peak *Math.exp( -distanceSquared *scale);;
    
this.setGridValue(x, y, GDMarchingField.combine(this.values[y]![x]!, strength, operation));
    
}

}

}


    public normal(pointX: number, pointY: number, component: number): number{

                        if(pointX < 0 || pointY < 0 || pointX > this.width_ || pointY > this.height_)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

                        if(this.rows() < 3 || this.columns() < 3)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (component == 2 ? 1 : 0);
    

                                    }
                                

    let gridX: number = Math.max(1, Math.min((this.columns() -2 | 0), pointX /this.cellWidth_))!;;
    

    let gridY: number = Math.max(1, Math.min((this.rows() -2 | 0), pointY /this.cellHeight_))!;;
    

    let column: number = jr$d2i(gridX);;
    

    let row: number = jr$d2i(gridY);;
    

    let nx: number = 0;;
    

    let ny: number = 0;;
    

    let nz: number = 0;;
    




                        for (
    let y: number = row;y <= Math.ceil(gridY); y= y +1 | 0)
        {




                        for (
    let x: number = column;x <= Math.ceil(gridX); x= x +1 | 0)
        {

    let z: number = this.values[y]![x]!;;
    

    let left: number = this.values[y]![x -1] -z;;
    

    let right: number = this.values[y]![x +1] -z;;
    

    let top: number = this.values[y -1]![x] -z;;
    

    let bottom: number = this.values[y +1]![x] -z;;
    

    let l: number = 1 /Math.hypot(1, left);;
    

    let r: number = 1 /Math.hypot(1, right);;
    

    let t: number = 1 /Math.hypot(1, top);;
    

    let b: number = 1 /Math.hypot(1, bottom);;
    

    let distance: number = Math.hypot(gridX -x, gridY -y)!;;
    

    let weight: number = (distance == 0 ? 1 : 1 /distance);;
    
nx += (left *l -right *r) *(t +b) *weight;
    
ny += (top *t -bottom *b) *(l +r) *weight;
    
nz += (l +r) *(t +b) *weight;
    
}

}


    let length: number = Math.sqrt(nx *nx +ny *ny +nz *nz)!;;
    

                        if(length == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (component == 2 ? 1 : 0);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ((component == 0 ? nx : (component == 1 ? ny : nz))) /length;
    
}


    public merge(source: GDMarchingField, operation: string){

                        if(this == GDMarchingField.EMPTY || source == GDMarchingField.EMPTY)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let rows: number = Math.min(this.values.length, source.values.length)!;;
    

    let columns: number = Math.min(this.values[0]!.length, source.values[0]!.length)!;;
    




                        for (
    let row: number = 0;row < rows; row++)
        {

    let output: number[] = this.values[row]!;;
    

    let input: number[] = source.values[row]!;;
    




                        for (
    let column: number = 0;column < columns; column++)
        {

    let old: number = output[column]!;;
    

    let value: number = input[column]!;;
    
output[column]= GDMarchingField.combine(old, value, operation);
    

                        if(output[column] != old)
                        
                                    {
                                    this.dirty= true;
    
this.hitboxesDirty= true;
    

                                    }
                                
}

}

}


    public clear(){

    let columns: number = 1 +jr$d2i(Math.ceil(this.width_ /this.cellWidth_)) | 0;;
    

    let rows: number = 1 +jr$d2i(Math.ceil(this.height_ /this.cellHeight_)) | 0;;
    

                        if(this.values.length != rows || this.values[0]!.length != columns)
                        
                                    {
                                    this.values= new Array(rows).fill(null).map(() => new Array(columns).fill(0));
    

                                    }
                                
                        else {
                            
                        for (const row of this.values)
        {
Arrays.fill(row, 0.0);
    
}


                        }
                            
this.dirty= true;
    
this.hitboxesDirty= true;
    
}


public constructor (width: number, height: number, cellWidth: number, cellHeight: number){

            super();
        this.width_= width;
    
this.height_= height;
    
this.cellWidth_= Math.max(1, cellWidth);
    
this.cellHeight_= Math.max(1, cellHeight);
    
this.values= new Array((1 +jr$d2i(Math.ceil(height /this.cellHeight_)) | 0)).fill(null).map(() => new Array((1 +jr$d2i(Math.ceil(width /this.cellWidth_)) | 0)).fill(0));
    
}

stroke(...args: any[]): any {
   
   
    if (args.length === 8 && typeof args[0] === 'number' && typeof args[1] === 'number' && typeof args[2] === 'number' && typeof args[3] === 'number' && typeof args[4] === 'number' && typeof args[5] === 'number' && typeof args[6] === 'boolean' && typeof args[7] === 'boolean') return this.stroke$overload2(args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7]);
   
    if (args.length === 7 && typeof args[0] === 'number' && typeof args[1] === 'number' && typeof args[2] === 'number' && typeof args[3] === 'number' && typeof args[4] === 'number' && typeof args[5] === 'number' && typeof args[6] === 'boolean') return this.stroke$overload1(args[0], args[1], args[2], args[3], args[4], args[5], args[6]);
   
   throw new TypeError('No matching overload: stroke'); }
  
    public stroke$overload1(startX: number, startY: number, endX: number, endY: number, radius: number, cap: number, erase: boolean){
this.stroke$overload2(startX, startY, endX, endY, radius, cap, erase, false);
    
}


    public stroke$overload2(startX: number, startY: number, endX: number, endY: number, radius: number, cap: number, erase: boolean, additive: boolean){

                        if(radius <= 0 || this == GDMarchingField.EMPTY)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let dx: number = endX -startX;;
    

    let dy: number = endY -startY;;
    

    let length2: number = dx *dx +dy *dy;;
    

    let r2: number = radius *radius;;
    

    let reach: number = (cap <= 0 ? Infinity : cap *radius);;
    

    let firstX: number = Math.max(0, jr$d2i(Math.ceil((Math.min(startX, endX) -reach) /this.cellWidth_)))!;;
    

    let lastX: number = Math.min(this.values[0]!.length -1, jr$d2i(Math.floor((Math.max(startX, endX) +reach) /this.cellWidth_)))!;;
    

    let firstY: number = Math.max(0, jr$d2i(Math.ceil((Math.min(startY, endY) -reach) /this.cellHeight_)))!;;
    

    let lastY: number = Math.min(this.values.length -1, jr$d2i(Math.floor((Math.max(startY, endY) +reach) /this.cellHeight_)))!;;
    




                        for (
    let row: number = firstY;row <= lastY; row= row +1 | 0)
        {

    let y: number = row *this.cellHeight_ -startY;;
    




                        for (
    let col: number = firstX;col <= lastX; col= col +1 | 0)
        {

    let x: number = col *this.cellWidth_ -startX;;
    

    let t: number = (length2 == 0 ? 0 : Math.max(0, Math.min(1, (x *dx +y *dy) /length2)));;
    

    let a: number = x -t *dx;;
    

    let b: number = y -t *dy;;
    

    let d2: number = a *a +b *b;;
    

                        if(cap > 0 && d2 > cap *cap *r2)
                        
                                    {
                                    

                        continue

                                    }
                                

    let old: number = this.values[row]![col]!;;
    

    let strength: number = r2 /Math.max(d2, 0.000001);;
    

    let value: number = (erase ? Math.min(old, d2 /r2) : (additive ? old +strength : Math.max(old, strength)));;
    

                        if(old != value)
                        
                                    {
                                    this.values[row]![col]= value;
    
this.dirty= true;
    
this.hitboxesDirty= true;
    

                                    }
                                
}

}

}


    spans(vertical: boolean): number[]{

    let across: number = (vertical ? this.height_ : this.width_);;
    

    let along: number = (vertical ? this.width_ : this.height_);;
    

    let step: number = (vertical ? this.cellHeight_ : this.cellWidth_);;
    

    let stride: number = (vertical ? this.cellWidth_ : this.cellHeight_);;
    

    let axis: number = (vertical ? 1 : 0);;
    

    let cells: number = ((vertical ? this.values.length : this.values[0]!.length)) -1 | 0;;
    

    let strips: number = ((vertical ? this.values[0]!.length : this.values.length)) -1 | 0;;
    

    let inverse: boolean = !vertical && this.outside;;
    

    let result: number[] = new Array(128).fill(0);;
    

    let size: number = 0;;
    




                        for (
    let offset: number = 0;offset < along; offset= offset +2 | 0)
        {

    let index: number = jr$d2i(offset /stride);;
    

                        if(index >= strips)
                        
                                    {
                                    break;

                    

                                    }
                                

    let fraction: number = Math.min(1, (offset % stride +0.5) /stride)!;;
    

    let start: number =  -1;;
    

    let previous: number = 0;;
    

    let wasInside: boolean = false;;
    




                        for (
    let i: number = 0;i <= cells; i= i +1 | 0)
        {

    let lo: number = (vertical ? this.values[i]![index] : this.values[index]![i]);;
    

    let hi: number = (vertical ? this.values[i]![index +1] : this.values[index +1]![i]);;
    

    let value: number = lo +(hi -lo) *fraction;;
    

    let inside: boolean = inverse != (value >= this.threshold_);;
    

                        if(inside != wasInside || (inside && i == cells))
                        
                                    {
                                    
    let edge: number= 0;;
    

                        if(inside && wasInside)
                        
                                    {
                                    edge= across;
    

                                    }
                                
                             else 
                        if(i == 0)
                        
                                    {
                                    edge= 0;
    

                                    }
                                
                        else {
                            edge= Math.min(across, jr$l2i(jr$d2l(Math.round(((i -1 | 0) +(this.threshold_ -previous) /(value -previous)) *step))));
    

                        }
                            

                        if(inside &&  !wasInside)
                        
                                    {
                                    start= edge;
    

                                    }
                                
wasInside= inside;
    

                        if(!inside || i == cells)
                        
                                    {
                                    
                        if((size +4 | 0) > result.length)
                        
                                    {
                                    result= Arrays.copyOf(result, (result.length *2 | 0));
    

                                    }
                                

    let end: number = (inside ? across : edge);;
    

    let thickness: number = Math.min(2, (along -offset | 0))!;;
    

                        if(end == start)
                        
                                    {
                                    previous= value;
    


                        continue

                                    }
                                

                        if(size >= 4 && result[size -4 +axis] == start && result[size -2 +axis] == (end -start | 0) && (result[size -3 -axis] +result[size -1 -axis] | 0) == offset)
                        
                                    {
                                    result[size -1 -axis]= result[size -1 -axis] +thickness | 0;
    
previous= value;
    


                        continue

                                    }
                                
result[size++]= (vertical ? offset : start);
    
result[size++]= (vertical ? start : offset);
    
result[size++]= (vertical ? thickness : (end -start | 0));
    
result[size++]= (vertical ? (end -start | 0) : thickness);
    

                                    }
                                

                                    }
                                
previous= value;
    
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Arrays.copyOf(result, size);;
    
}


    public draw(){

                        if(this.dirty)
                        
                                    {
                                    this.runs= this.spans(false);
    

                        if(this.pixels.length > 0)
                        
                                    {
                                    Arrays.fill(this.pixels, 0);
    
this.firstRow= this.height_;
    
this.lastRow= 0;
    




                        for (
    let i: number = 0;i < this.runs.length; i= i +4 | 0)
        {

    let top: number = this.runs[i +1]!;;
    

    let bottom: number = top +this.runs[i +3] | 0;;
    
this.firstRow= Math.min(this.firstRow, top);
    
this.lastRow= Math.max(this.lastRow, bottom);
    




                        for (
    let y: number = top;y < bottom; y++)
        {

    let start: number = jr$imul(this.width_, y) +this.runs[i] | 0;;
    
Arrays.fill(this.pixels, start, (start +this.runs[i +2] | 0), this.fill);
    
}

}


                                    }
                                
this.dirty= false;
    

                                    }
                                
}


    public updateHitboxes(){

                        if(this.hitboxesDirty)
                        
                                    {
                                    this.bounds= this.spans(true);
    
this.hitboxesDirty= false;
    

                                    }
                                
}


    public hitboxes(): number[]{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.bounds;
    
}


    public paintFill(graphics: Graphics){

                        if(this.lastRow > this.firstRow)
                        
                                    {
                                    graphics.drawRGB(this.pixels, jr$imul(this.firstRow, this.width_), this.width_, 0, this.firstRow, this.width_, (this.lastRow -this.firstRow | 0), true);
    

                                    }
                                
}


    public paint(graphics: Graphics, image: GDWorldImage, x: number, y: number){

    let spans: number[] = this.runs;;
    




                        for (
    let i: number = 0;i < spans.length; i= i +4 | 0)
        {
image.region(graphics, x, y, spans[i]!, spans[i +1]!, spans[i +2]!, spans[i +3]!);
    
}

}


}

