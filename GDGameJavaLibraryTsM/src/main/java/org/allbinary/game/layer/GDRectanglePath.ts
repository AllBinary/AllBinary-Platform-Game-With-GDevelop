
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
        
            import { IllegalStateException } from '../../../../java/lang/IllegalStateException.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDGameLayer } from './GDGameLayer.js';
//sameFolderImports - not GWT import - same folder const GDGameLayer

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$lmul(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a * b + 0; if (jr$safe(c)) return c; } return jr$long(jr$big(a) * jr$big(b)); }
function jr$long(a: any): any { const b = (globalThis as any).BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
// Clockwise phase follows the four edge durations, with a movable origin. 
export class GDRectanglePath
            extends Object
         {
        

    public static readonly EMPTY: GDRectanglePath = new GDRectanglePath();

    private left: number= 0.0;

    private right: number= 0.0;

    private top: number= 0.0;

    private bottom: number= 0.0;

    private horizontal: number= 0.0;

    private vertical: number= 0.0;

    private progress: number= 0.0;

    private easing: string = "";

    private previousX: number= 0;

    private previousY: number= 0;

    private clockwise: boolean= false;

    public constructor(...args: any[]) {
        super();if(args.length === 0) {
            
            this.constructor$GDRectanglePath$0();
            
        }
        else if(args.length === 8) {
            
            this.constructor$GDRectanglePath$1(args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7]);
            
        }
        
    }
    
    private constructor$GDRectanglePath$0(): void {
        
    }
    
    private constructor$GDRectanglePath$1(layer: GDGameLayer, width: number, height: number, horizontal: number, vertical: number, clockwise: boolean, corner: string, easing: string): void {
        this.previousX= layer.getXP();
    
this.previousY= layer.getYP();
    
this.left= this.previousX -((corner.includes("right") ? width : 0));
    
this.top= this.previousY -((corner.startsWith("Bottom") ? height : 0));
    
this.right= this.left +width;
    
this.bottom= this.top +height;
    
this.horizontal= Math.max(0.001, horizontal);
    
this.vertical= Math.max(0.001, vertical);
    
this.clockwise= clockwise;
    
this.easing= easing;
    
this.corner(corner);
    

    }
    
    duration(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 2 *(this.horizontal +this.vertical);
    
}


    public nearestCorner(x: number, y: number){

    let rightSide: boolean = Math.abs(this.right -x) < Math.abs(this.left -x);;
    

    let bottomSide: boolean = Math.abs(this.bottom -y) < Math.abs(this.top -y);;
    

                        if(bottomSide)
                        
                                    {
                                    this.corner((rightSide ? "Bottom-right corner" : "Bottom-left corner"));
    

                                    }
                                
                        else {
                            this.corner((rightSide ? "Top-right corner" : "Top-left corner"));
    

                        }
                            
}


    public corner(corner: string){



        switch (corner) {
            case "Top-right corner": {this.progress= this.horizontal /this.duration();
    
break;

                    
}
case "Bottom-right corner": {this.progress= 0.5;
    
break;

                    
}
case "Bottom-left corner": {this.progress= 0.5 +this.horizontal /this.duration();
    
break;

                    
}
default: {this.progress= 0;
    
}

        }       
        
    
}


    edge(): number{

    let t: number = this.progress *this.duration();;
    

                        if(t < this.horizontal)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

                        if(t < this.horizontal +this.vertical)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 1;
    

                                    }
                                

                        if(t < 2 *this.horizontal +this.vertical)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 2;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 3;
    
}


    public matches(condition: string): boolean{

    let edge: number = this.edge()!;;
    

    let moving: number = (edge +((this.clockwise ? 0 : 2)) | 0) % 4;;
    



        switch (condition) {
            case "IsMovingClockwise": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.clockwise;
    
}
case "IsMovingRight": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return moving == 0;
    
}
case "IsMovingDown": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return moving == 1;
    
}
case "IsMovingLeft": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return moving == 2;
    
}
case "IsMovingUp": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return moving == 3;
    
}
case "IsOnTop": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return edge == 0;
    
}
case "IsOnRight": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return edge == 1;
    
}
case "IsOnBottom": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return edge == 2;
    
}
case "IsOnLeft": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return edge == 3;
    
}
default: {


                            throw new IllegalArgumentException(condition);
                    
}

        }       
        
    
}


    public value(property: string): number{



        switch (property) {
            case "HorizontalEdgeDuration": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.horizontal;
    
}
case "VerticalEdgeDuration": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.vertical;
    
}
case "Left": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.left;
    
}
case "Right": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.right;
    
}
case "Top": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.top;
    
}
case "Bottom": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.bottom;
    
}
case "Width": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.right -this.left;
    
}
case "Height": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.bottom -this.top;
    
}
case "LoopDuration": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.duration();;
    
}
case "CurrentTime": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.progress *this.duration();
    
}
default: {


                            throw new IllegalArgumentException(property);
                    
}

        }       
        
    
}


    public toggle(){
this.clockwise= !this.clockwise;
    
}


    public set(property: string, value: number){



        switch (property) {
            case "SetLeft": {this.left= value;
    
break;

                    
}
case "SetRight": {this.right= value;
    
break;

                    
}
case "SetTop": {this.top= value;
    
break;

                    
}
case "SetBottom": {this.bottom= value;
    
break;

                    
}
case "SetHorizontalEdgeDuration": {this.horizontal= Math.max(0.001, value);
    
break;

                    
}
case "SetVerticalEdgeDuration": {this.vertical= Math.max(0.001, value);
    
break;

                    
}
default: {


                            throw new IllegalArgumentException(property);
                    
}

        }       
        
    
}


    ease(t: number): number{

                        if(("easeInOutSine" === this.easing))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (1 -Math.cos(Math.PI *t)) *0.5;
    

                                    }
                                

                        if(("easeInOutBack" === this.easing))
                        
                                    {
                                    
    let s: number = 1.70158 *1.525;;
    

    let x: number = (t < 0.5 ? 2 *t : 2 *t -2);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (t < 0.5 ? x *x *((s +1) *x -s) /2 : (x *x *((s +1) *x +s) +2) /2);
    

                                    }
                                

                        if(("easeInOutQuad" === this.easing))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (t < 0.5 ? 2 *t *t : 1 -2 *(1 -t) *(1 -t));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return t;
    
}


                //@Throws(Exception.constructor)
            
    public step(layer: GDGameLayer, millis: number){

                        if(this == GDRectanglePath.EMPTY)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let dx: number = layer.getXP() -this.previousX | 0;;
    

    let dy: number = layer.getYP() -this.previousY | 0;;
    
this.left += dx;
    
this.right += dx;
    
this.top += dy;
    
this.bottom += dy;
    

    let time: number = this.duration() *this.progress;;
    

    let edge: number = this.edge()!;;
    

    let x: number = this.left;;
    

    let y: number = this.top;;
    

    let width: number = this.right -this.left;;
    

    let height: number = this.bottom -this.top;;
    



        switch (edge) {
            case 0: {x += width *this.ease(time /this.horizontal);
    
break;

                    
}
case 1: {x= this.right;
    
y += height *this.ease((time -this.horizontal) /this.vertical);
    
break;

                    
}
case 2: {y= this.bottom;
    
x= this.right -width *this.ease((time -this.horizontal -this.vertical) /this.horizontal);
    
break;

                    
}
case 3: {y= this.bottom -height *this.ease((time -2 *this.horizontal -this.vertical) /this.vertical);
    
break;

                    
}
default: {


                            throw new IllegalStateException();
                    
}

        }       
        
    
this.previousX= jr$l2i(jr$d2l(Math.round(x)));
    
this.previousY= jr$l2i(jr$d2l(Math.round(y)));
    
layer.gdObject!.setX$overload2(this.previousX);
    
layer.gdObject!.setY$overload2(this.previousY);
    
layer.updatePosition();
    
this.progress += Number(jr$lmul(((this.clockwise ? 1 :  -1)), millis)) /(1000 *this.duration());
    
this.progress -= Math.floor(this.progress);
    
}


}

