
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDObject } from './GDObject.js';
//sameFolderImports - not GWT import - same folder const GDObject

function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
// Per-instance aiming and post-event movement from the Turret behavior. 
export class GDTurret
            extends Object
         {
        

    static degrees(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value -360 *Math.floor(value /360);
    
}


    readonly name: string;

    private readonly minimum: number;

    private readonly maximum: number;

    private readonly speedMax: number;

    private readonly acceleration: number;

    private readonly deceleration: number;

    private readonly rotate: boolean;

    private readonly origin: number;

    private angle_: number= 0.0;

    private speed: number= 0.0;

    private clockwise: boolean= false;

    private counterClockwise: boolean= false;

    private moved: boolean= false;

 constructor (name: string, minimum: number, maximum: number, speedMax: number, acceleration: number, deceleration: number, rotate: boolean){

            super();
        this.name= name;
    
this.minimum= minimum;
    
this.maximum= maximum;
    
this.speedMax= speedMax;
    
this.acceleration= acceleration;
    
this.deceleration= deceleration;
    
this.rotate= rotate;
    
this.angle_= this.limit((minimum +maximum) /2);
    
this.origin= (minimum +maximum) /2 -180;
    
}


    limit(value: number): number{

                        if(this.minimum == this.maximum)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDTurret.degrees(value);;
    

                                    }
                                

                        if(this.minimum < this.maximum)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.max(this.minimum, Math.min(this.maximum, value));;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value;
    
}


    target(anyType: GDObject, x: number, y: number): number{

    let direction: number = Math.toDegrees(Math.atan2(y -anyType!.Y(), x -anyType!.X()))!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.origin +GDTurret.degrees(direction -this.origin);
    
}


    public angle(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.angle_;
    
}


    public moving(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.moved;
    
}


    public moveClockwise(){
this.clockwise= true;
    
}


    public moveCounterClockwise(){
this.counterClockwise= true;
    
}


    public moveToward(anyType: GDObject, x: number, y: number, margin: number){

    let target: number = this.target(anyType, x, y)!;;
    

                        if(this.minimum < this.maximum)
                        
                                    {
                                    
                        if(this.angle_ > target +margin)
                        
                                    {
                                    this.moveCounterClockwise();
    

                                    }
                                

                        if(this.angle_ < target -margin)
                        
                                    {
                                    this.moveClockwise();
    

                                    }
                                

                                    }
                                
                             else 
                        if(this.minimum == this.maximum)
                        
                                    {
                                    
                        if(GDTurret.degrees(180 +target -this.angle_) < 180 -margin)
                        
                                    {
                                    this.moveCounterClockwise();
    

                                    }
                                

                        if(GDTurret.degrees(180 +this.angle_ -target) < 180 -margin)
                        
                                    {
                                    this.moveClockwise();
    

                                    }
                                

                                    }
                                
}


    public aimToward(layer: GDGameLayer, x: number, y: number){
this.aim(layer, this.target(layer.gdObject, x, y));
    
}


    public aim(layer: GDGameLayer, value: number){
this.angle_= this.limit(value);
    

                        if(this.rotate)
                        
                                    {
                                    layer.gdObject!.setAngle$overload2((jr$d2i(this.angle_) << 16 >> 16), layer);
    

                                    }
                                
}


    public step(layer: GDGameLayer, elapsedMillis: number){

    let seconds: number = Number(elapsedMillis) /1000.0;;
    

                        if(this.clockwise == this.counterClockwise)
                        
                                    {
                                    
                        if(this.speed > 0)
                        
                                    {
                                    this.speed= Math.max(0, this.speed -this.deceleration *seconds);
    

                                    }
                                
                             else 
                        if(this.speed < 0)
                        
                                    {
                                    this.speed= Math.min(0, this.speed +this.deceleration *seconds);
    

                                    }
                                

                                    }
                                
                        else {
                            this.speed += ((this.clockwise ? this.acceleration :  -this.acceleration)) *seconds;
    
this.speed= Math.max( -this.speedMax, Math.min(this.speedMax, this.speed));
    

                        }
                            
this.aim(layer, this.angle_ +this.speed *seconds);
    
this.moved= this.speed != 0;
    
this.clockwise= false;
    
this.counterClockwise= false;
    
}


}

