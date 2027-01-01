
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
            import { Integer } from '../../../../java/lang/Integer.js';
        
            //import { Double } from '../../../../java/lang/Double.js';
            const Double = (globalThis.java?.lang?.Double ?? class {}) as typeof globalThis.java.lang.Double;
        
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

import { GDObject } from '../../../../org/allbinary/game/layout/GDObject.js';
//not GWT import const GDObject

//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
type BasicArrayList<T = any, U = any> = typeof BasicArrayList extends abstract new (...args: any[]) => infer Instance ? Instance : typeof BasicArrayList;

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDInstruction } from './GDInstruction.js';
//sameFolderImports - not GWT import - same folder const GDInstruction
import { GDPhysicsJoints } from './GDPhysicsJoints.js';
//sameFolderImports - not GWT import - same folder const GDPhysicsJoints
// Converts the JointConnector extension's marker sprites into Physics2 constraints. 
export class GDJointConnector
            extends Object
         {
        

    private static readonly ID: string = "JointID";

    private static readonly WELD_FREQUENCY: number = 30;

    private static readonly WELD_DAMPING: number = 1;

    static contains(area: GDObject, point: GDObject): boolean{

    let angle: number = Math.toRadians(area.Angle$overload2())!;;
    

    let cos: number = Math.cos(angle)!;;
    

    let sin: number = Math.sin(angle)!;;
    

    let dx: number = point.CenterX() -area.CenterX() | 0;;
    

    let dy: number = point.CenterY() -area.CenterY() | 0;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.abs(dx *cos +dy *sin) <= area.width *0.5 && Math.abs(dy *cos -dx *sin) <= area.height *0.5;
    
}


    static number(value: number): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Double.toString(value);;
    
}


                //@Throws(Exception.constructor)
            
    static execute(data: GDInstruction, type: string, picked: GDGameLayer[], index: number): boolean{

    let operation: string = type.substring((type.lastIndexOf("::") +2 | 0))!;;
    

                        if(operation.startsWith("Create"))
                        
                                    {
                                    
    let bodies: ArrayList<GDGameLayer> = new ArrayList();;
    
data.collect(data.p(1), bodies);
    
data.collect(data.p(3), data.selection);
    

                        for (const marker of data.selection)
        {
data.state.jointConnector(marker)!.connect(data, operation, marker, bodies);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                
data.collect(data.p(0), data.selection);
    

                        if(index >= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return index < data.selection.size() && data.state.jointConnector(data.selection.get(index))!.update(data, operation);
    

                                    }
                                

                        for (const marker of picked)
        {

                        if(marker != 
                                    null
                                 && data.selection.contains(marker))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return data.state.jointConnector(marker)!.update(data, operation);;
    

                                    }
                                
}


                        for (const marker of data.selection)
        {

                        if(!data.state.jointConnector(marker)!.update(data, operation))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


    private joint: number= 0;

    private distance: number= 0.0;

    private frequency: number= 0.0;

    private damping: number= 0.0;

    private breakingForce: number= 0.0;

    private motor: boolean= false;

    private speed: number= 0.0;

    private torque: number= 0.0;

    private limits: boolean= false;

    private lower: number= 0.0;

    private upper: number= 0.0;

    public configure(distance: number, frequency: number, damping: number, breakingForce: number, motor: boolean, speed: number, torque: number, limits: boolean, lower: number, upper: number){
this.distance= distance;
    
this.frequency= frequency;
    
this.damping= damping;
    
this.breakingForce= breakingForce;
    
this.motor= motor;
    
this.speed= speed;
    
this.torque= torque;
    
this.limits= limits;
    
this.lower= lower;
    
this.upper= upper;
    
}


                //@Throws(Exception.constructor)
            
    create(data: GDInstruction, operation: string, marker: GDGameLayer, first: GDGameLayer, second: GDGameLayer, commonAnchor: boolean): number{

    let a: GDObject = (commonAnchor ? marker.gdObject : first.gdObject);;
    

    let b: GDObject = (commonAnchor ? marker.gdObject : second.gdObject);;
    

    let x1: string = Integer.toString(a.CenterX())!;;
    

    let y1: string = Integer.toString(a.CenterY())!;;
    

    let x2: string = Integer.toString(b.CenterX())!;;
    

    let y2: string = Integer.toString(b.CenterY())!;;
    

    let angle: string = Integer.toString(second.gdObject!.Angle$overload2() -first.gdObject!.Angle$overload2())!;;
    

    let args: string[];;
    

    let type: string;;
    



        switch (operation) {
            case "CreateRevoluteJoints": {type= "Physics2::AddRevoluteJointBetweenTwoBodies";
    
args= [
"","",x1,y1,"",x2,y2,String(this.limits),angle,GDJointConnector.number(this.lower), GDJointConnector.number(this.upper), String(this.motor),GDJointConnector.number(this.speed), GDJointConnector.number(this.torque), "no",""
                                                ];
    
break;

                    
}
case "CreateWeldJoints": {type= "Physics2::AddWeldJoint";
    
args= [
"","",x1,y1,"",x2,y2,angle,GDJointConnector.number(GDJointConnector.WELD_FREQUENCY), GDJointConnector.number(GDJointConnector.WELD_DAMPING), "no",""
                                                ];
    
break;

                    
}
case "CreateDistanceJoints": {type= "Physics2::AddDistanceJoint";
    
args= [
"","",x1,y1,"",x2,y2,GDJointConnector.number(this.distance), GDJointConnector.number(this.frequency), GDJointConnector.number(this.damping), "no",""
                                                ];
    
break;

                    
}
case "CreateRopeJoints": {type= "Physics2::AddRopeJoint";
    
args= [
"","",x1,y1,"",x2,y2,GDJointConnector.number(this.distance), "no",""
                                                ];
    
break;

                    
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    
}

        }       
        
    

    let action: GDInstruction = new GDInstruction(data.scene, data.game, [], type, false, args);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return data.state.physics()!.connect(type, first, second, action);;
    
}


                //@Throws(Exception.constructor)
            
    connect(data: GDInstruction, operation: string, marker: GDGameLayer, bodies: ArrayList<GDGameLayer>){

                        if(this.joint != 0 || marker.isDestroyed())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let common: boolean = (operation === "CreateWeldJoints") || (operation === "CreateRevoluteJoints");;
    

    let first: GDGameLayer = marker;;
    

                        for (const candidate of bodies)
        {

                        if(candidate == first || candidate == marker || candidate.isDestroyed())
                        
                                    {
                                    

                        continue

                                    }
                                

                        if(!((common ? GDJointConnector.contains(candidate.gdObject, marker.gdObject) : GDJointConnector.contains(marker.gdObject, candidate.gdObject))))
                        
                                    {
                                    

                        continue

                                    }
                                

                        if(first == marker)
                        
                                    {
                                    first= candidate;
    
GDInstruction.link(first, marker);
    

                                    }
                                
                        else {
                            this.joint= this.create(data, operation, marker, first, candidate, common);
    

                        if(this.joint != 0)
                        
                                    {
                                    GDInstruction.link(candidate, marker);
    
data.variables.set(marker.gdObject, GDJointConnector.ID, this.joint);
    

                                    }
                                
break;

                    

                        }
                            
}

}


                //@Throws(Exception.constructor)
            
    update(data: GDInstruction, operation: string): boolean{



        switch (operation) {
            case "SetBreakingForce": {this.breakingForce= data.n(2);
    
break;

                    
}
case "SetEnableMotor":  case "SetMotorEnabled": {this.motor= GDPhysicsJoints.enabled(data.p(2));
    
break;

                    
}
case "SetMotorStrength": {this.torque= data.n(2);
    
break;

                    
}
case "SetMotorSpeed": {this.speed= data.n(2);
    
break;

                    
}
case "SetEnableAngleLimits": {this.limits= GDPhysicsJoints.enabled(data.p(2));
    
break;

                    
}
case "SetClockwiseAngleLimit": {this.upper= data.n(2);
    
break;

                    
}
case "SetCounterClockwiseAngleLimit": {this.lower= data.n(2);
    
break;

                    
}
case "SetFrequency": {this.frequency= data.n(2);
    
break;

                    
}
case "SetDampingRatio": {this.damping= data.n(2);
    
break;

                    
}
case "SetMaxDistance": {this.distance= data.n(2);
    
break;

                    
}
case "BreakJointIfNeeded": {
                        if(this.joint > 0 && data.state.physics()!.reactionForce(this.joint) >= this.breakingForce)
                        
                                    {
                                    data.state.physics()!.remove(this.joint);
    
this.joint=  -1;
    

                                    }
                                
break;

                    
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}

        }       
        
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


}

