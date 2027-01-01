
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
        
            import { System } from '../../../../java/lang/System.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

import { Image } from '../../../../javax/microedition/lcdui/Image.js';
//not GWT import const Image

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //import { Source } from './Source.js';
//sameFolderImports - not GWT import - same folder const Source

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$div(a: number, b: number): number { if (b === 0) jr$zero(); return a / b | 0; }
const jr$imul = globalThis.Math.imul;
function jr$lmul(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a * b + 0; if (jr$safe(c)) return c; } return jr$long(jr$big(a) * jr$big(b)); }
function jr$long(a: any): any { const b = (globalThis as any).BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$rem(a: number, b: number): number { if (b === 0) jr$zero(); return a % b | 0; }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Unscaled single-frame scene images, projected around the sprite center. 
export class GDWorldImage
            extends Object
         {
        

//inner= member=true isStatic=static
static Source = class Source
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


                //@Throws(Exception.constructor)
            
    public load(resource: string): Image{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Image.createImage("/" +resource);;
    
}


}
    private static loader = new GDWorldImage.Source();

    public static install(loader: Source){
GDWorldImage.loader= loader;
    
}


                //@Throws(Exception.constructor)
            
    public static load(resource: string): Image{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDWorldImage.loader.load(resource);;
    
}


    static panelCoordinate(position: number, span: number, sourceSpan: number, start: number, end: number, tiled: boolean): number{

    let first: number = Math.max(0, Math.min(start, Math.min(sourceSpan, span)))!;;
    

    let last: number = Math.max(0, Math.min(end, (Math.min(sourceSpan, span) -first | 0)))!;;
    

                        if(position < first)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return position;
    

                                    }
                                

                        if(position >= (span -last | 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return sourceSpan -(span -position) | 0;
    

                                    }
                                

    let center: number = sourceSpan -first -last | 0;;
    

                        if(center <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.min(first, (sourceSpan -1 | 0));;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return first +((tiled ? jr$rem((position -first) | 0, center) : jr$div(jr$imul((position -first), center), (span -first -last) | 0))) | 0;
    
}


    static tint(pixel: number, tint: number): number{

                        if(tint == -1)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return pixel;
    

                                    }
                                

    let alpha: number = ((pixel>>>24) *(tint>>>24) /255 | 0);;
    

    let red: number = ((pixel>>16&255) *(tint>>16&255) /255 | 0);;
    

    let green: number = ((pixel>>8&255) *(tint>>8&255) /255 | 0);;
    

    let blue: number = ((pixel&255) *(tint&255) /255 | 0);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return alpha<<24 | red<<16 | green<<8 | blue;
    
}


    private source: Image;

    private width: number;

    private height: number;

    private original: number[] = [];

    private suppliedFrame: boolean= false;
//@Synchronized //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.

    public setFrame(pixels: number[]){

                        if(pixels.length != jr$imul(this.width, this.height))
                        
                                    {
                                    


                            throw new IllegalArgumentException("Incorrect frame dimensions");
                    

                                    }
                                

                        if(this.original.length != pixels.length)
                        
                                    {
                                    this.original= new Array(pixels.length).fill(0);
    

                                    }
                                
System.arraycopy(pixels, 0, this.original, 0, pixels.length);
    
this.suppliedFrame= true;
    
this.lastAngle=  -1;
    
}


    private rotated: number[] = [];

    private lastWidth: number= 0;

    private lastHeight: number= 0;

    private lastAngle: number =  -1;

    public constructor(...args: any[]) {
        
        const index: number = args.length === 1 && typeof args[0] === 'string' ? 0 : args.length === 1 && args[0] instanceof Image ? 1 : args.length === 1 && (args[0] == null || typeof args[0] === 'string') ? 0 : args.length === 1 && (args[0] == null || args[0] instanceof Image) ? 1 : args.length === 1 ? 0 : -1;
    super();if(index === 0) {
            
            this.constructor$GDWorldImage$0(args[0]);
            
        }
        else if(index === 1) {
            
            this.constructor$GDWorldImage$1(args[0]);
            
        }
        
    }
    
    private constructor$GDWorldImage$0(resource: string): void {
        this.source= GDWorldImage.load(resource);
    
this.width= this.source.getWidth();
    
this.height= this.source.getHeight();
    

    }
    
    public getSource(): Image{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.source;
    
}


    private constructor$GDWorldImage$1(image: Image): void {
        this.source= image;
    
this.width= image.getWidth();
    
this.height= image.getHeight();
    

    }
    
    public filter(type: string, amount: number, color: number): GDWorldImage{

    let pixels: number[] = new Array(jr$imul(this.width, this.height)).fill(0);;
    

    let result: number[] = new Array(pixels.length).fill(0);;
    
this.source.getRGB(pixels, 0, this.width, 0, 0, this.width, this.height);
    

    let size: number = Math.max(1, Math.min(amount, Math.max(this.width, this.height)))!;;
    

    let pixelate: boolean = (type === "Pixelate")!;;
    




                        for (
    let y: number = 0;y < this.height; y++)
        {




                        for (
    let x: number = 0;x < this.width; x++)
        {

    let index: number = jr$imul(y, this.width) +x | 0;;
    

                        if(pixelate)
                        
                                    {
                                    
    let sx: number = Math.min((this.width -1 | 0), (jr$imul(jr$div(x, size), size) +(size /2 | 0) | 0))!;;
    

    let sy: number = Math.min((this.height -1 | 0), (jr$imul(jr$div(y, size), size) +(size /2 | 0) | 0))!;;
    
result[index]= pixels[jr$imul(sy, this.width) +sx]!;
    

                                    }
                                
                        else {
                            result[index]= pixels[index]!;
    

                        if((pixels[index]>>>24) > 0)
                        
                                    {
                                    

                        continue

                                    }
                                




                        for (
    let row: number = Math.max(0, (y -size | 0))!;row <= Math.min((this.height -1 | 0), (y +size | 0)); row= row +1 | 0)
        {




                        for (
    let col: number = Math.max(0, (x -size | 0))!;col <= Math.min((this.width -1 | 0), (x +size | 0)); col= col +1 | 0)
        {

                        if((jr$imul((col -x), (col -x)) +jr$imul((row -y), (row -y)) | 0) <= jr$imul(size, size) && (pixels[jr$imul(row, this.width) +col]>>>24) > 0)
                        
                                    {
                                    result[index]= color;
    
break;

                    

                                    }
                                
}


                        if(result[index] == color)
                        
                                    {
                                    break;

                    

                                    }
                                
}


                        }
                            
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return new GDWorldImage(Image.createRGBImage(result, this.width, this.height, true));
    
}


    private panelPixels: number[] = [];

    private panelWidth: number= 0;

    private panelHeight: number= 0;

    private panelBorders: number[] = [];

    private tiledPanel: boolean= false;

    public panel(graphics: Graphics, x: number, y: number, w: number, h: number, borders: number[], tiled: boolean){

                        if(w <= 0 || h <= 0 || jr$lmul(w, h) > 4194304)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.panelWidth != w || this.panelHeight != h || this.panelBorders != borders || this.tiledPanel != tiled)
                        
                                    {
                                    
                        if(this.original.length == 0)
                        
                                    {
                                    this.original= new Array(jr$imul(this.width, this.height)).fill(0);
    
this.source.getRGB(this.original, 0, this.width, 0, 0, this.width, this.height);
    

                                    }
                                

                        if(this.panelPixels!.length != jr$imul(w, h))
                        
                                    {
                                    this.panelPixels= new Array(jr$imul(w, h)).fill(0);
    

                                    }
                                




                        for (
    let row: number = 0;row < h; row++)
        {

    let sy: number = GDWorldImage.panelCoordinate(row, h, this.height, borders[1]!, borders[3]!, tiled)!;;
    




                        for (
    let col: number = 0;col < w; col++)
        {

    let sx: number = GDWorldImage.panelCoordinate(col, w, this.width, borders[0]!, borders[2]!, tiled)!;;
    
this.panelPixels[jr$imul(row, w) +col]= this.original[jr$imul(sy, this.width) +sx]!;
    
}

}

this.panelWidth= w;
    
this.panelHeight= h;
    
this.panelBorders= borders;
    
this.tiledPanel= tiled;
    

                                    }
                                
graphics.drawRGB(this.panelPixels, 0, w, x, y, w, h, true);
    
}


    private lastAlpha: number = 255;

    private translucent: Image[] = [];

    tileImage(opacity: number): Image{

                        if(opacity >= 255)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.source;
    

                                    }
                                

                        if(this.lastAlpha != opacity)
                        
                                    {
                                    
    let tinted: number[] = new Array(jr$imul(this.width, this.height)).fill(0);;
    
this.source.getRGB(tinted, 0, this.width, 0, 0, this.width, this.height);
    




                        for (
    let i: number = 0;i < tinted.length; i++)
        {

    let alpha: number = (((tinted[i]>>>24) *opacity | 0) /255 | 0);;
    
tinted[i]= (tinted[i]&0xffffff) | (alpha<<24);
    
}

this.translucent= [
Image.createRGBImage(tinted, this.width, this.height, true)
                                                ];
    
this.lastAlpha= opacity;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.translucent[0]!;
    
}


    private repeated: Image[] = [];

    repeatedTile(): Image{

                        if(this.repeated.length == 0)
                        
                                    {
                                    
    let width: number = jr$imul(jr$div(256, this.width), this.width);;
    

    let height: number = jr$imul(jr$div(256, this.height), this.height);;
    

    let sourcePixels: number[] = new Array(jr$imul(this.width, this.height)).fill(0);;
    
this.source.getRGB(sourcePixels, 0, this.width, 0, 0, this.width, this.height);
    

    let pixels: number[] = new Array(jr$imul(width, height)).fill(0);;
    




                        for (
    let y: number = 0;y < height; y++)
        {




                        for (
    let x: number = 0;x < width; x= x +this.width | 0)
        {
System.arraycopy(sourcePixels, jr$imul((jr$rem(y, this.height)), this.width), pixels, (jr$imul(y, width) +x | 0), this.width);
    
}

}

this.repeated= [
Image.createRGBImage(pixels, width, height, true)
                                                ];
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.repeated[0]!;
    
}


    public tile(graphics: Graphics, x: number, y: number, w: number, h: number, offsetX: number, offsetY: number, opacity: number){

                        if(opacity <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let repeat: boolean = !this.suppliedFrame && opacity >= 255 && this.width > 0 && this.height > 0 && this.width <= 128 && this.height <= 128 && jr$lmul(w, h) > jr$lmul(256, 256);;
    

    let tile: Image = (this.suppliedFrame ? this.source : (repeat ? this.repeatedTile() : this.tileImage(opacity)));;
    

    let tileWidth: number = tile.getWidth()!;;
    

    let tileHeight: number = tile.getHeight()!;;
    

    let left: number = Math.max(x, graphics.getClipX())!;;
    

    let top: number = Math.max(y, graphics.getClipY())!;;
    

    let right: number = Math.min((x +w | 0), (graphics.getClipX() +graphics.getClipWidth() | 0))!;;
    

    let bottom: number = Math.min((y +h | 0), (graphics.getClipY() +graphics.getClipHeight() | 0))!;;
    




                        for (
    let row: number = top;row < bottom; )
        {

    let sy: number = Math.floorMod((row -y +offsetY | 0), tileHeight)!;;
    

    let rows: number = Math.min((tileHeight -sy | 0), (bottom -row | 0))!;;
    




                        for (
    let col: number = left;col < right; )
        {

    let sx: number = Math.floorMod((col -x +offsetX | 0), tileWidth)!;;
    

    let columns: number = Math.min((tileWidth -sx | 0), (right -col | 0))!;;
    

                        if(this.suppliedFrame)
                        
                                    {
                                    graphics.drawRGB(this.original, (jr$imul(sy, tileWidth) +sx | 0), tileWidth, col, row, columns, rows, true);
    

                                    }
                                
                        else {
                            graphics.drawRegion(tile, sx, sy, columns, rows, 0, col, row, Graphics.LEFT | Graphics.TOP);
    

                        }
                            
col= col +columns | 0;
    
}

row= row +rows | 0;
    
}

}


    public region(graphics: Graphics, x: number, y: number, maskX: number, maskY: number, maskWidth: number, maskHeight: number){

    let left: number = Math.max(x, maskX)!;;
    

    let top: number = Math.max(y, maskY)!;;
    

    let right: number = Math.min((x +this.width | 0), (maskX +maskWidth | 0))!;;
    

    let bottom: number = Math.min((y +this.height | 0), (maskY +maskHeight | 0))!;;
    

                        if(left < right && top < bottom)
                        
                                    {
                                    graphics.drawRegion(this.source, (left -x | 0), (top -y | 0), (right -left | 0), (bottom -top | 0), 0, left, top, Graphics.LEFT | Graphics.TOP);
    

                                    }
                                
}


    private lastTint: number = -1;
draw(...args: any[]): any {
   
   
    if (args.length === 7 && typeof args[1] === 'number' && typeof args[2] === 'number' && typeof args[3] === 'number' && typeof args[4] === 'number' && typeof args[5] === 'number' && typeof args[6] === 'number') return this.draw$overload2(args[0], args[1], args[2], args[3], args[4], args[5], args[6]);
   
    if (args.length === 6 && typeof args[1] === 'number' && typeof args[2] === 'number' && typeof args[3] === 'number' && typeof args[4] === 'number' && typeof args[5] === 'number') return this.draw$overload1(args[0], args[1], args[2], args[3], args[4], args[5]);
   
   throw new TypeError('No matching overload: draw'); }
  
    public draw$overload1(graphics: Graphics, x: number, y: number, angle: number, w: number, h: number){
this.draw$overload2(graphics, x, y, angle, w, h, -1);
    
}

//@Synchronized //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.

    public draw$overload2(graphics: Graphics, x: number, y: number, angle: number, w: number, h: number, tint: number){

                        if(w <= 0 || h <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let heading: number = Math.floorMod(angle, 360)!;;
    

                        if(this.suppliedFrame && heading == 0 && w == this.width && h == this.height && tint == -1)
                        
                                    {
                                    graphics.drawRGB(this.original, 0, w, x, y, w, h, true);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(!this.suppliedFrame && ((tint == -1 && heading == 0 && w == this.width && h == this.height) || jr$lmul(w, h) > 1048576))
                        
                                    {
                                    
    let left: number = Math.max(x, graphics.getClipX())!;;
    

    let top: number = Math.max(y, graphics.getClipY())!;;
    

    let right: number = Math.min((x +this.width | 0), (graphics.getClipX() +graphics.getClipWidth() | 0))!;;
    

    let bottom: number = Math.min((y +this.height | 0), (graphics.getClipY() +graphics.getClipHeight() | 0))!;;
    

                        if(left < right && top < bottom)
                        
                                    {
                                    graphics.drawRegion(this.source, (left -x | 0), (top -y | 0), (right -left | 0), (bottom -top | 0), 0, left, top, Graphics.LEFT | Graphics.TOP);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let columns: number = (heading == 0 ? w : jr$d2i(Math.ceil(Math.hypot(w, h))));;
    

    let rows: number = (heading == 0 ? h : columns);;
    

    let drawX: number = x +((w -columns | 0) /2 | 0) | 0;;
    

    let drawY: number = y +((h -rows | 0) /2 | 0) | 0;;
    

                        if((drawX +columns | 0) <= graphics.getClipX() || (drawY +rows | 0) <= graphics.getClipY() || drawX >= (graphics.getClipX() +graphics.getClipWidth() | 0) || drawY >= (graphics.getClipY() +graphics.getClipHeight() | 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.original.length == 0)
                        
                                    {
                                    this.original= new Array(jr$imul(this.width, this.height)).fill(0);
    
this.source.getRGB(this.original, 0, this.width, 0, 0, this.width, this.height);
    

                                    }
                                

                        if(this.rotated.length != jr$imul(columns, rows))
                        
                                    {
                                    this.rotated= new Array(jr$imul(columns, rows)).fill(0);
    

                                    }
                                

                        if(this.lastAngle != heading || this.lastWidth != w || this.lastHeight != h || this.lastTint != tint)
                        
                                    {
                                    
    let cos: number = Math.cos(Math.toRadians(heading))!;;
    

    let sin: number = Math.sin(Math.toRadians(heading))!;;
    




                        for (
    let row: number = 0;row < rows; row++)
        {

    let dy: number = row +0.5 -rows *0.5;;
    




                        for (
    let col: number = 0;col < columns; col++)
        {

    let dx: number = col +0.5 -columns *0.5;;
    

    let sx: number = jr$d2i(Math.floor(this.width *0.5 +(cos *dx +sin *dy) *this.width /w));;
    

    let sy: number = jr$d2i(Math.floor(this.height *0.5 +( -sin *dx +cos *dy) *this.height /h));;
    
this.rotated[jr$imul(row, columns) +col]= (sx < 0 || sy < 0 || sx >= this.width || sy >= this.height ? 0 : GDWorldImage.tint(this.original[jr$imul(sy, this.width) +sx]!, tint));
    
}

}

this.lastWidth= w;
    
this.lastHeight= h;
    
this.lastAngle= heading;
    
this.lastTint= tint;
    

                                    }
                                
graphics.drawRGB(this.rotated, 0, columns, drawX, drawY, columns, rows, true);
    
}


}

