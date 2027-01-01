
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { Arrays } from '../../../../java/util/Arrays.js';
//not GWT import const Arrays

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

import { GDMarchingField } from '../../../../org/allbinary/game/layer/GDMarchingField.js';
//not GWT import const GDMarchingField

import { GDPrimitiveDrawing } from '../../../../org/allbinary/game/layer/GDPrimitiveDrawing.js';
//not GWT import const GDPrimitiveDrawing

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
// A PathPainter stroke advances once per scene frame, even when several conditions inspect it. 
export class GDFieldPath
            extends Object
         {
        

    private readonly width: number;

    private readonly height: number;

    private readonly minimumLength: number;

    private x: number[] = new Array(32).fill(0);

    private y: number[] = new Array(32).fill(0);

    private count: number= 0;

    private frame: number =  -1;

    private length: number= 0.0;

    private start: boolean= false;

    private vertex: boolean= false;

    private done: boolean= false;

    private drawing: boolean= false;

    hitX: number= 0.0;

    hitY: number= 0.0;

 constructor (width: number, height: number, minimumLength: number){

            super();
        this.width= Math.max(1, width);
    
this.height= Math.max(1, height);
    
this.minimumLength= minimumLength;
    
}


    append(x: number, y: number){

                        if(this.count == this.x.length)
                        
                                    {
                                    this.x= Arrays.copyOf(this.x, (this.count *2 | 0));
    
this.y= Arrays.copyOf(this.y, (this.count *2 | 0));
    

                                    }
                                

                        if(this.count > 0)
                        
                                    {
                                    this.length += Math.hypot(this.x[this.count -1] -x, this.y[this.count -1] -y);
    

                                    }
                                
this.x[this.count]= x;
    
this.y[this.count]= y;
    
this.count= this.count +1 | 0;
    
}


    reset(down: boolean, x: number, y: number){
this.start= false;
    
this.vertex= false;
    
this.done= false;
    
this.drawing= down;
    
this.count= 0;
    
this.length= 0;
    

                        if(down)
                        
                                    {
                                    this.append(x, y);
    

                                    }
                                
}


    step(frame: number, down: boolean, x: number, y: number): boolean{

                        if(this.frame == frame)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                
this.frame= frame;
    
this.start= false;
    
this.vertex= false;
    
this.done= false;
    

                        if(!this.drawing && down)
                        
                                    {
                                    this.reset(true, x, y);
    
this.start= true;
    

                                    }
                                
                             else 
                        if(this.drawing)
                        
                                    {
                                    
    let last: number = this.count -1 | 0;;
    

                        if(Math.floor(x /this.width) != Math.floor(this.x[last] /this.width) || Math.floor(y /this.height) != Math.floor(this.y[last] /this.height))
                        
                                    {
                                    this.append(x, y);
    
this.vertex= true;
    

                                    }
                                

                        if(!down)
                        
                                    {
                                    this.drawing= false;
    
this.done= this.length >= this.minimumLength;
    
this.vertex= false;
    

                                    }
                                

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


    condition(type: string): boolean{

                        if(type.endsWith("::PathIsStarted"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.start;
    

                                    }
                                

                        if(type.endsWith("::VertexIsAdded"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.vertex;
    

                                    }
                                

                        if(type.endsWith("::PathIsDone"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.done;
    

                                    }
                                

                        if(type.endsWith("::IsDrawingPath"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.drawing;
    

                                    }
                                

                        if(type.endsWith("::PathIsLongEnough"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.length >= this.minimumLength;
    

                                    }
                                

                        if(type.endsWith("::HasIntersection"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.crossed();;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}


    crossed(): boolean{

    let last: number = this.count -1 | 0;;
    

                        if(last < 3)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

    let ax: number = this.x[last -1]!;;
    

    let ay: number = this.y[last -1]!;;
    

    let dx: number = this.x[last] -ax;;
    

    let dy: number = this.y[last] -ay;;
    




                        for (
    let i: number = 1;i < (last -1 | 0); i++)
        {

    let ex: number = this.x[i] -this.x[i -1];;
    

    let ey: number = this.y[i] -this.y[i -1];;
    

    let divisor: number = dx *ey -dy *ex;;
    

                        if(divisor == 0)
                        
                                    {
                                    

                        continue

                                    }
                                

    let ux: number = this.x[i -1] -ax;;
    

    let uy: number = this.y[i -1] -ay;;
    

    let t: number = (ux *ey -uy *ex) /divisor;;
    

    let u: number = (ux *dy -uy *dx) /divisor;;
    

                        if(t >= 0 && t <= 1 && u >= 0 && u <= 1)
                        
                                    {
                                    this.hitX= ax +t *dx;
    
this.hitY= ay +t *dy;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}


    intersects(field: GDMarchingField, x: number, y: number): boolean{




                        for (
    let i: number = 0;i <= this.count; i= i +1 | 0)
        {

    let px: number = (i == this.count ? x : this.x[i]);;
    

    let py: number = (i == this.count ? y : this.y[i]);;
    

                        if(field.contains(px, py))
                        
                                    {
                                    this.hitX= px;
    
this.hitY= py;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}


    deposit(field: GDMarchingField){




                        for (
    let i: number = 1;i < this.count; i++)
        {
field.stroke$overload1(this.x[i -1]!, this.y[i -1]!, this.x[i]!, this.y[i]!, 10, 1.5, false);
    
}

}


    display(layer: GDGameLayer, x: number, y: number){

                        if(!(layer.primitiveDrawing instanceof GDPrimitiveDrawing))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let painter: GDPrimitiveDrawing = layer.primitiveDrawing as GDPrimitiveDrawing;;
    
painter.clearShapes();
    

                        if(!this.drawing)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                




                        for (
    let i: number = 1;i <= this.count; i= i +1 | 0)
        {

    let px: number = (i == this.count ? x : this.x[i]);;
    

    let py: number = (i == this.count ? y : this.y[i]);;
    
painter.draw(false, (jr$d2i(this.x[i -1]) -layer.getXP() | 0), (jr$d2i(this.y[i -1]) -layer.getYP() | 0), (jr$d2i(px) -layer.getXP() | 0), (jr$d2i(py) -layer.getYP() | 0), 4);
    
}

}


}

