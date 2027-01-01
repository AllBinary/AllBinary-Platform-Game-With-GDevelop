
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { Vec2 } from '../../../../org/jbox2d/common/Vec2.js';
//not GWT import const Vec2

import { Body } from '../../../../org/jbox2d/dynamics/Body.js';
//not GWT import const Body

import { DistanceJointDef } from '../../../../org/jbox2d/dynamics/joints/DistanceJointDef.js';
//not GWT import const DistanceJointDef

import { FrictionJointDef } from '../../../../org/jbox2d/dynamics/joints/FrictionJointDef.js';
//not GWT import const FrictionJointDef

import { JointDef } from '../../../../org/jbox2d/dynamics/joints/JointDef.js';
//not GWT import const JointDef

import { PrismaticJointDef } from '../../../../org/jbox2d/dynamics/joints/PrismaticJointDef.js';
//not GWT import const PrismaticJointDef

import { PulleyJointDef } from '../../../../org/jbox2d/dynamics/joints/PulleyJointDef.js';
//not GWT import const PulleyJointDef

import { RevoluteJointDef } from '../../../../org/jbox2d/dynamics/joints/RevoluteJointDef.js';
//not GWT import const RevoluteJointDef

import { RopeJointDef } from '../../../../org/jbox2d/dynamics/joints/RopeJointDef.js';
//not GWT import const RopeJointDef

import { WeldJointDef } from '../../../../org/jbox2d/dynamics/joints/WeldJointDef.js';
//not GWT import const WeldJointDef

import { WheelJointDef } from '../../../../org/jbox2d/dynamics/joints/WheelJointDef.js';
//not GWT import const WheelJointDef

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDInstruction } from './GDInstruction.js';
//sameFolderImports - not GWT import - same folder const GDInstruction

const jr$fround = globalThis.Math.fround;
function jr$seqi(a: any, b: any): boolean { return b != null && a.length === b.length && (a === b || a.toUpperCase().toLowerCase() === b.toUpperCase().toLowerCase()); }
// Build a constraint from the two independent world-space anchors supplied by Physics2. 
export class GDPhysicsJoints
            extends Object
         {
        

    static enabled(value: string): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$seqi("yes", value) || ("1" === value) || ('true' === String(value).toLowerCase());
    
}


    static angle(degrees: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(Math.toRadians(degrees));
    
}


    static axis(owner: Body, degrees: number): Vec2{

    let angle: number = Math.toRadians(degrees) -owner.getAngle();;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Vec2.of(jr$fround(Math.cos(angle)), jr$fround(Math.sin(angle)));;
    
}


                //@Throws(Exception.constructor)
            
    static position(action: GDInstruction, index: number, scale: number): Vec2{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Vec2.of(jr$fround(jr$fround(action.n(index)) /scale), jr$fround(jr$fround(action.n((index +1 | 0))) /scale));;
    
}


                //@Throws(Exception.constructor)
            
    static create(type: string, a: Body, b: Body, data: GDInstruction, scale: number): JointDef{

    let first: Vec2 = GDPhysicsJoints.position(data, 2, scale)!;;
    

    let second: Vec2 = GDPhysicsJoints.position(data, 5, scale)!;;
    

    let localA: Vec2 = a.getLocalPoint(first)!;;
    

    let localB: Vec2 = b.getLocalPoint(second)!;;
    

    let result: JointDef;;
    

                        if(("Physics2::AddDistanceJoint" === type))
                        
                                    {
                                    
    let distance: DistanceJointDef = new DistanceJointDef();;
    
distance.initialize(a, b, first, second);
    

                        if(data.n(7) > 0)
                        
                                    {
                                    distance.length= jr$fround(jr$fround(data.n(7)) /scale);
    

                                    }
                                
distance.frequencyHz= jr$fround(Math.max(0, data.n(8)));
    
distance.dampingRatio= (data.p(9)!.length == 0 ? 1 : jr$fround(Math.max(0, data.n(9))));
    
result= distance;
    

                                    }
                                
                             else 
                        if(("Physics2::AddRevoluteJointBetweenTwoBodies" === type))
                        
                                    {
                                    
    let pivot: RevoluteJointDef = new RevoluteJointDef();;
    
pivot.localAnchorA!.set(localA);
    
pivot.localAnchorB!.set(localB);
    
pivot.enableLimit= GDPhysicsJoints.enabled(data.p(7));
    
pivot.referenceAngle= GDPhysicsJoints.angle(data.n(8));
    
pivot.lowerAngle= GDPhysicsJoints.angle(data.n(9));
    
pivot.upperAngle= GDPhysicsJoints.angle(data.n(10));
    
pivot.enableMotor= GDPhysicsJoints.enabled(data.p(11));
    
pivot.motorSpeed= GDPhysicsJoints.angle(data.n(12));
    
pivot.maxMotorTorque= jr$fround(Math.max(0, data.n(13)));
    
result= pivot;
    

                                    }
                                
                             else 
                        if(("Physics2::AddPrismaticJoint" === type))
                        
                                    {
                                    
    let slider: PrismaticJointDef = new PrismaticJointDef();;
    
slider.localAnchorA!.set(localA);
    
slider.localAnchorB!.set(localB);
    
slider.localAxisA!.set(GDPhysicsJoints.axis(a, data.n(7)));
    
slider.referenceAngle= GDPhysicsJoints.angle(data.n(8));
    
slider.enableLimit= GDPhysicsJoints.enabled(data.p(9));
    
slider.lowerTranslation= jr$fround(jr$fround(data.n(10)) /scale);
    
slider.upperTranslation= jr$fround(jr$fround(data.n(11)) /scale);
    
slider.enableMotor= GDPhysicsJoints.enabled(data.p(12));
    
slider.motorSpeed= jr$fround(jr$fround(data.n(13)) /scale);
    
slider.maxMotorForce= jr$fround(Math.max(0, data.n(14)));
    
result= slider;
    

                                    }
                                
                             else 
                        if(("Physics2::AddPulleyJoint" === type))
                        
                                    {
                                    
    let pulley: PulleyJointDef = new PulleyJointDef();;
    

    let ratio: number = jr$fround(data.n(13));;
    
pulley.initialize(a, b, GDPhysicsJoints.position(data, 7, scale), GDPhysicsJoints.position(data, 9, scale), first, second, (ratio > 0 ? ratio : 1));
    

                        if(data.n(11) > 0)
                        
                                    {
                                    pulley.lengthA= jr$fround(jr$fround(data.n(11)) /scale);
    

                                    }
                                

                        if(data.n(12) > 0)
                        
                                    {
                                    pulley.lengthB= jr$fround(jr$fround(data.n(12)) /scale);
    

                                    }
                                
result= pulley;
    

                                    }
                                
                             else 
                        if(("Physics2::AddWheelJoint" === type))
                        
                                    {
                                    
    let wheel: WheelJointDef = new WheelJointDef();;
    
wheel.localAnchorA!.set(localA);
    
wheel.localAnchorB!.set(localB);
    
wheel.localAxisA!.set(GDPhysicsJoints.axis(a, data.n(7)));
    
wheel.frequencyHz= (data.n(8) > 0 ? jr$fround(data.n(8)) : 1);
    
wheel.dampingRatio= jr$fround(Math.max(0, data.n(9)));
    
wheel.enableMotor= GDPhysicsJoints.enabled(data.p(10));
    
wheel.motorSpeed= GDPhysicsJoints.angle(data.n(11));
    
wheel.maxMotorTorque= jr$fround(Math.max(0, data.n(12)));
    
result= wheel;
    

                                    }
                                
                             else 
                        if(("Physics2::AddWeldJoint" === type))
                        
                                    {
                                    
    let weld: WeldJointDef = new WeldJointDef();;
    
weld.localAnchorA!.set(localA);
    
weld.localAnchorB!.set(localB);
    
weld.referenceAngle= GDPhysicsJoints.angle(data.n(7));
    
weld.frequencyHz= (data.n(8) > 0 ? jr$fround(data.n(8)) : 1);
    
weld.dampingRatio= jr$fround(Math.max(0, data.n(9)));
    
result= weld;
    

                                    }
                                
                             else 
                        if(("Physics2::AddRopeJoint" === type))
                        
                                    {
                                    
    let rope: RopeJointDef = new RopeJointDef();;
    
rope.localAnchorA!.set(localA);
    
rope.localAnchorB!.set(localB);
    
rope.maxLength= (data.n(7) > 0 ? jr$fround(jr$fround(data.n(7)) /scale) : second.sub(first)!.length());
    
result= rope;
    

                                    }
                                
                             else 
                        if(("Physics2::AddFrictionJoint" === type))
                        
                                    {
                                    
    let friction: FrictionJointDef = new FrictionJointDef();;
    
friction.localAnchorA!.set(localA);
    
friction.localAnchorB!.set(localB);
    
friction.maxForce= jr$fround(Math.max(0, data.n(7)));
    
friction.maxTorque= jr$fround(Math.max(0, data.n(8)));
    
result= friction;
    

                                    }
                                
                        else {
                            


                            throw new IllegalArgumentException(type);
                    

                        }
                            
result.bodyA= a;
    
result.bodyB= b;
    
result.collideConnected= GDPhysicsJoints.enabled(data.p((data.parameterCount() -2 | 0)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return result;
    
}


private constructor (){

            super();
        }


}

