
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
        import { GDWorldImage } from './GDWorldImage.js';
//sameFolderImports - not GWT import - same folder const GDWorldImage

const jr$fround = globalThis.Math.fround;
const jr$imul = globalThis.Math.imul;
// A vertical ScrollableText surface with a fixed track and a draggable thumb. 
export class GDScrollView
            extends Object
         {
        

    public static readonly EMPTY: GDScrollView = new GDScrollView();

    private width: number= 0;

    private height: number= 0;

    private track: number= 0;

    private thumb: number= 0;

    private stride: number= 0;

    private limit: number= 0;

    private pixels: number[] = [];

    private view: number[] = [];

    private pointer: number =  -1;

    private start: number= 0;

    private initial: number= 0;

    private thumbDrag: boolean= false;

    private page: boolean= false;

    private offset: number= 0;

    public constructor(...args: any[]) {
        super();if(args.length === 0) {
            
            this.constructor$GDScrollView$0();
            
        }
        else if(args.length === 5) {
            
            this.constructor$GDScrollView$1(args[0], args[1], args[2], args[3], args[4]);
            
        }
        
    }
    
    private constructor$GDScrollView$0(): void {
        
    }
    
    private constructor$GDScrollView$1(asset: string, width: number, height: number, track: number, thumb: number): void {
        
    let atlas: Image = GDWorldImage.load(asset)!;;
    
this.width= width;
    
this.height= height;
    
this.track= track;
    
this.thumb= thumb;
    
this.stride= atlas.getWidth();
    
this.limit= atlas.getHeight() -height | 0;
    

                        if(this.limit < 0 || this.stride < (width +track | 0) || thumb > height)
                        
                                    {
                                    


                            throw new IllegalArgumentException(asset);
                    

                                    }
                                
this.pixels= new Array(jr$imul(this.stride, atlas.getHeight())).fill(0);
    
this.view= new Array(jr$imul(width, height)).fill(0);
    
atlas.getRGB(this.pixels, 0, this.stride, 0, 0, this.stride, atlas.getHeight());
    

    }
    
    public position(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.offset;
    
}


    public range(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.limit;
    
}


    thumbY(position: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.limit == 0 ? 0 : Math.round(jr$fround(jr$fround(jr$fround(position) *jr$fround((this.height -this.thumb) | 0)) /jr$fround(this.limit))));
    
}


    public drag(id: number, x: number, y: number, currentY: number, released: boolean){

                        if(this.limit == 0 || x < 0 || y < 0 || x >= this.width || y >= this.height)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.pointer ==   -1)
                        
                                    {
                                    this.pointer= id;
    
this.initial= this.offset;
    
this.start= y;
    
this.thumbDrag= this.track > 0 && x >= (this.width -this.track | 0);
    

    let top: number = this.thumbY(this.offset)!;;
    
this.page= this.thumbDrag && (y < top || y >= (top +this.thumb | 0));
    

                                    }
                                

                        if(this.pointer != id)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.page)
                        
                                    {
                                    
                        if(released)
                        
                                    {
                                    this.offset= (currentY < this.thumbY(this.initial) ? 0 : this.limit);
    

                                    }
                                

                                    }
                                
                        else {
                            
    let delta: number = currentY -this.start | 0;;
    

    let change: number = (this.thumbDrag ? Math.round(jr$fround(jr$fround(jr$fround(delta) *jr$fround(this.limit)) /jr$fround(Math.max(1, (this.height -this.thumb | 0))))) : ( -delta | 0));;
    
this.offset= Math.max(0, Math.min(this.limit, (this.initial +change | 0)));
    

                        }
                            

                        if(released)
                        
                                    {
                                    this.pointer=  -1;
    

                                    }
                                
}


    public end(){
this.pointer=  -1;
    
}


    public paint(graphics: Graphics, x: number, y: number){

    let position: number = this.offset;;
    

    let top: number = this.thumbY(position)!;;
    

    let textWidth: number = this.width -this.track | 0;;
    




                        for (
    let row: number = 0;row < this.height; row++)
        {

    let dest: number = jr$imul(row, this.width);;
    
System.arraycopy(this.pixels, jr$imul((position +row), this.stride), this.view, dest, textWidth);
    

                        if(this.track == 0)
                        
                                    {
                                    

                        continue

                                    }
                                
System.arraycopy(this.pixels, (jr$imul(row, this.stride) +textWidth | 0), this.view, (dest +textWidth | 0), this.track);
    

                        if(row >= top && row < (top +this.thumb | 0))
                        
                                    {
                                    
    let start: number = jr$imul((row -top), this.stride) +this.width | 0;;
    




                        for (
    let col: number = 0;col < this.track; col++)
        {

    let color: number = this.pixels[start +col]!;;
    

                        if((color>>>24) > 127)
                        
                                    {
                                    this.view[dest +textWidth +col]= color;
    

                                    }
                                
}


                                    }
                                
}

graphics.drawRGB(this.view, 0, this.width, x, y, this.width, this.height, true);
    
}


}

