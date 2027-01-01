
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

import { Image } from '../../../../javax/microedition/lcdui/Image.js';
//not GWT import const Image

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDWorldImage } from './GDWorldImage.js';
//sameFolderImports - not GWT import - same folder const GDWorldImage

function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$div(a: number, b: number): number { if (b === 0) jr$zero(); return a / b | 0; }
const jr$imul = globalThis.Math.imul;
function jr$null(): never { throw new TypeError('null'); }
function jr$num(a: any): any { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.doubleValue ? a.doubleValue() : a.longValue ? a.longValue() : a.valueOf(); }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Grid and map buttons use the authored tile order, including snake layouts. 
export class GDLevelSelector
            extends Object
         {
        

    public static readonly NONE: GDLevelSelector = new GDLevelSelector();

    private positions: number[];

    private total: number;

    private slots: number;

    private atlas: Image[];

    private showStars: boolean;

    private stars: any[] = [];

    public unlocked: number= 0;

    public chosen: number= 0;

    public page: number= 0;

    public constructor(...args: any[]) {
        super();if(args.length === 0) {
            
            this.constructor$GDLevelSelector$0();
            
        }
        else if(args.length === 5) {
            
            this.constructor$GDLevelSelector$1(args[0], args[1], args[2], args[3], args[4]);
            
        }
        
    }
    
    private constructor$GDLevelSelector$0(): void {
        this.positions= [];
    
this.total= 0;
    
this.slots= 0;
    
this.atlas= [];
    
this.showStars= false;
    

    }
    
    private constructor$GDLevelSelector$1(resource: string, count: number, available: number, showStars: boolean, positions: number[]): void {
        this.positions= positions;
    
this.total= count;
    
this.unlocked= available;
    
this.slots= (positions.length /2 | 0) -3;
    
this.showStars= showStars;
    
this.atlas= [
GDWorldImage.load(resource)
                                                ];
    

    }
    
    public setStars(values: any[]){
this.stars= values;
    
}


    public goToLevel(level: number){

                        if(this.slots > 0)
                        
                                    {
                                    this.page= jr$div(Math.max(0, (Math.min(level, this.total) -1 | 0)), this.slots);
    

                                    }
                                
}


    public click(x: number, y: number){




                        for (
    let i: number = 0;i < (this.slots +2 | 0); i++)
        {

    let dx: number = x -this.positions[i *2] | 0;;
    

    let dy: number = y -this.positions[i *2 +1] | 0;;
    

    let size: number = (i < this.slots ? 96 : 64);;
    

                        if(dx < 0 || dy < 0 || dx >= size || dy >= size)
                        
                                    {
                                    

                        continue

                                    }
                                

                        if(i == this.slots)
                        
                                    {
                                    this.page= Math.max(0, (this.page -1 | 0));
    

                                    }
                                
                             else 
                        if(i > this.slots)
                        
                                    {
                                    
                        if(jr$imul((this.page +1), this.slots) < this.total)
                        
                                    {
                                    this.page= this.page +1 | 0;
    

                                    }
                                

                                    }
                                
                        else {
                            
    let level: number = jr$imul(this.page, this.slots) +i +1 | 0;;
    

                        if(level <= this.unlocked && level <= this.total)
                        
                                    {
                                    this.chosen= level;
    

                                    }
                                

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}

}


    region(graphics: Graphics, index: number, width: number, height: number, x: number, y: number){
graphics.drawRegion(this.atlas[0]!, index % 10 *96, ((index /10 | 0) *96 | 0), width, height, 0, x, y, Graphics.TOP | Graphics.LEFT);
    
}


    public paint(graphics: Graphics, x: number, y: number){




                        for (
    let i: number = 0;i < this.slots; i++)
        {

    let level: number = jr$imul(this.page, this.slots) +i +1 | 0;;
    

                        if(level > this.total)
                        
                                    {
                                    break;

                    

                                    }
                                

    let left: number = x +this.positions[2 *i] | 0;;
    

    let top: number = y +this.positions[2 *i +1] | 0;;
    
this.region(graphics, (level <= this.unlocked ? level : 0), 96, 96, left, top);
    

                        if(this.showStars)
                        
                                    {
                                    
    let score: number = (level <= this.stars.length && ((value: any) => typeof value === 'number' || typeof value === 'bigint' || value instanceof globalThis.Object && typeof value.doubleValue === 'function')(this.stars[level -1]!) ? jr$d2i(jr$num(this.stars[level -1]! as Number)) : 0);;
    
this.region(graphics, (this.total +1 +Math.max(0, Math.min(3, score)) | 0), 91, 35, (left +2 | 0), (top +98 | 0));
    

                                    }
                                
}


                        if(this.total > this.slots)
                        
                                    {
                                    this.region(graphics, (this.total +7 +this.page | 0), 96, 40, (x +this.positions[this.positions.length -2] | 0), (y +this.positions[this.positions.length -1] | 0));
    




                        for (
    let i: number = 0;i < 2; i++)
        {

    let offset: number = 2 *(this.slots +i) | 0;;
    
this.region(graphics, (this.total +5 +i | 0), 64, 64, (x +this.positions[offset] | 0), (y +this.positions[offset +1] | 0));
    
}


                                    }
                                
}


}

