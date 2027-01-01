
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
            import { Integer } from '../../../../java/lang/Integer.js';
        
import { HashMap } from '../../../../java/util/HashMap.js';
//not GWT import const HashMap

import { Arrays } from '../../../../java/util/Arrays.js';
//not GWT import const Arrays

import { Image } from '../../../../javax/microedition/lcdui/Image.js';
//not GWT import const Image

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDWorldImage } from './GDWorldImage.js';
//sameFolderImports - not GWT import - same folder const GDWorldImage
//import { MapData } from './MapData.js';
//sameFolderImports - not GWT import - same folder const MapData

function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
const jr$imul = globalThis.Math.imul;
function jr$regex(a: string, flags: string, isWhole?: boolean): RegExp { const m = /^\(\?([ims]+)\)/.exec(a); const b = m ? a.substring(m[0]!.length) : a; return new RegExp(isWhole ? '^(?:' + b + ')$' : b, flags + (m ? m[1] : '')); }
function jr$split(a: any, b: string, limit: number = 0): string[] { const c = jr$regex(b, 'g'); const d: string[] = []; let start = 0; let m; while ((limit <= 0 || d.length < limit - 1) && (m = c.exec(a)) !== null) { if (m[0]!.length === 0) { c.lastIndex++; if (m.index === 0 || m.index >= a.length) continue; } d.push(a.substring(start, m.index)); start = m.index + m[0]!.length; } if (d.length === 0) return [a]; d.push(a.substring(start)); if (limit === 0) while (d.length > 0 && d[d.length - 1] === '') d.pop(); return d; }
// Projects the imported Tiled layers and per-cell animation sequences. 
export class GDTiledScene
            extends Object
         {
        

//inner= member=true isStatic=static
static MapData = class MapData
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    readonly layers: number[][];

    readonly animated: boolean;

    readonly tileSize: number;

 constructor (tileSize: number, animated: boolean, layers: string[]){

            super();
        this.tileSize= tileSize;
    
this.animated= animated;
    
this.layers= new Array(layers.length).fill(null);
    




                        for (
    let i: number = 0;i < layers.length; i++)
        {

    let tokens: string[] = jr$split(layers[i]!, ",")!;;
    
this.layers[i]= new Array(tokens.length).fill(0);
    




                        for (
    let k: number = 0;k < tokens.length; k++)
        {
this.layers[i]![k]= Integer.parseInt(tokens[k]!);
    
}

}

}


}
    public static readonly EMPTY: GDTiledScene = new GDTiledScene();

    private readonly maps: HashMap<string, MapData> = new HashMap();

    private atlas: number[] = [];

    private frame: number[] = [];

    private stride: number= 0;

    private width: number= 0;

    private height: number= 0;

    private fps: number= 0.0;

    private elapsed: number= 0.0;

    private lastIndex: number =  -1;

    private lastMode: string = "";

    private lastFile: string = "";

    private lastFrame: number =  -1;

    public tick: number= 0;

    public file: string = "";

    public mode: string = "";

    public index: number= 0;

    public speed: number= 0.0;

    public constructor(...args: any[]) {
        super();if(args.length === 0) {
            
            this.constructor$GDTiledScene$0();
            
        }
        else if(args.length === 5) {
            
            this.constructor$GDTiledScene$1(args[0], args[1], args[2], args[3], args[4]);
            
        }
        
    }
    
    private constructor$GDTiledScene$0(): void {
        
    }
    
    private constructor$GDTiledScene$1(file: string, mode: string, index: number, fps: number, speed: number): void {
        this.file= file;
    
this.mode= mode;
    
this.index= index;
    
this.fps= fps;
    
this.speed= speed;
    

    }
    
                //@Throws(Exception.constructor)
            
    public add(file: string, texture: string, w: number, h: number, tileSize: number, animated: boolean, layers: string[]){

                        if(this.atlas.length == 0)
                        
                                    {
                                    
    let source: Image = GDWorldImage.load(texture)!;;
    
this.stride= source.getWidth();
    
this.atlas= new Array(jr$imul(this.stride, source.getHeight())).fill(0);
    
source.getRGB(this.atlas, 0, this.stride, 0, 0, this.stride, source.getHeight());
    
this.width= w;
    
this.height= h;
    
this.frame= new Array(jr$imul(w, h)).fill(0);
    

                                    }
                                

                        if(this.width != w || this.height != h)
                        
                                    {
                                    


                            throw new IllegalArgumentException("Inconsistent map size " +file);
                    

                                    }
                                
this.maps.put(file, new GDTiledScene.MapData(tileSize, animated, layers));
    
}


    public update(image: GDWorldImage, milliseconds: number){

    let map = this.maps.get(this.file)!;;
    

                        if(map == 
                                    null
                                )
                        
                                    {
                                    


                            throw new IllegalArgumentException("Unknown Tiled map " +this.file);
                    

                                    }
                                

                        if(map.animated && this.speed > 0 && this.fps > 0)
                        
                                    {
                                    this.elapsed += Number(milliseconds) *0.001 *this.fps *this.speed;
    

    let frames: number = jr$d2i(this.elapsed);;
    
this.tick= this.tick +frames | 0;
    
this.elapsed -= frames;
    

                                    }
                                

                        if(this.tick == this.lastFrame && this.index == this.lastIndex && (this.mode === this.lastMode) && (this.file === this.lastFile))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
Arrays.fill(this.frame, 0);
    




                        for (
    let i: number = 0;i < map.layers.length; i++)
        {

    let layer: number[] = map.layers[i]!;;
    

                        if((("index" === this.mode) ? i != this.index : ("visible" === this.mode) && layer[0] == 0))
                        
                                    {
                                    

                        continue

                                    }
                                

    let size: number = map.tileSize;;
    

    let offset: number = 1;;
    

        while(offset < layer.length)
        {

    let x: number = layer[offset++]!;;
    

    let y: number = layer[offset++]!;;
    

    let flags: number = layer[offset++]!;;
    

    let count: number = layer[offset++]!;;
    

    let sample: number = offset +Math.floorMod(this.tick, count) *2 | 0;;
    

    let u: number = layer[sample]!;;
    

    let v: number = layer[sample +1]!;;
    
offset= offset +(count *2) | 0;
    




                        for (
    let dy: number = 0;dy < size; dy++)
        {

                        if((y +dy | 0) < 0 || (y +dy | 0) >= this.height)
                        
                                    {
                                    

                        continue

                                    }
                                

    let iy: number = ((flags&2) == 0 ? dy : (size -1 -dy | 0));;
    




                        for (
    let dx: number = 0;dx < size; dx++)
        {

                        if((x +dx | 0) < 0 || (x +dx | 0) >= this.width)
                        
                                    {
                                    

                        continue

                                    }
                                

    let ix: number = ((flags&4) == 0 ? dx : (size -1 -dx | 0));;
    

    let pixel: number = ((flags&1) == 0 ? this.atlas[jr$imul((v +iy), this.stride) +u +ix] : this.atlas[jr$imul((v +ix), this.stride) +u +iy]);;
    

                        if(pixel>>>24 != 0)
                        
                                    {
                                    this.frame[jr$imul((y +dy), this.width) +x +dx]= pixel;
    

                                    }
                                
}

}

}

}

this.lastFrame= this.tick;
    
this.lastIndex= this.index;
    
this.lastMode= this.mode;
    
this.lastFile= this.file;
    
image.setFrame(this.frame);
    
}


}

