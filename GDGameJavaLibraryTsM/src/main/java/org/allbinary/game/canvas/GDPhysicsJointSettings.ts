
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
            import { Integer } from '../../../../java/lang/Integer.js';
        
import { HashMap } from '../../../../java/util/HashMap.js';
//not GWT import const HashMap

import { Vec2 } from '../../../../org/jbox2d/common/Vec2.js';
//not GWT import const Vec2

import { Joint } from '../../../../org/jbox2d/dynamics/joints/Joint.js';
//not GWT import const Joint

import { DistanceJoint } from '../../../../org/jbox2d/dynamics/joints/DistanceJoint.js';
//not GWT import const DistanceJoint

import { FrictionJoint } from '../../../../org/jbox2d/dynamics/joints/FrictionJoint.js';
//not GWT import const FrictionJoint

import { GearJoint } from '../../../../org/jbox2d/dynamics/joints/GearJoint.js';
//not GWT import const GearJoint

import { MouseJoint } from '../../../../org/jbox2d/dynamics/joints/MouseJoint.js';
//not GWT import const MouseJoint

import { PrismaticJoint } from '../../../../org/jbox2d/dynamics/joints/PrismaticJoint.js';
//not GWT import const PrismaticJoint

import { PulleyJoint } from '../../../../org/jbox2d/dynamics/joints/PulleyJoint.js';
//not GWT import const PulleyJoint

import { RevoluteJoint } from '../../../../org/jbox2d/dynamics/joints/RevoluteJoint.js';
//not GWT import const RevoluteJoint

import { RopeJoint } from '../../../../org/jbox2d/dynamics/joints/RopeJoint.js';
//not GWT import const RopeJoint

import { WeldJoint } from '../../../../org/jbox2d/dynamics/joints/WeldJoint.js';
//not GWT import const WeldJoint

import { WheelJoint } from '../../../../org/jbox2d/dynamics/joints/WheelJoint.js';
//not GWT import const WheelJoint

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
const jr$fround = globalThis.Math.fround;
function jr$int(a: any): any { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.intValue(); }
function jr$null(): never { throw new TypeError('null'); }
// Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 
export class GDPhysicsJointSettings
            extends Object
         {
        

    static axisAngle(axis: Vec2): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.toDegrees(Math.atan2(axis.y, axis.x));;
    
}


    static id(joints: HashMap<Integer, Joint>, joint: Joint): number{

                        for (const key of joints.keySet())
        {

                        if(joint == joints.get(key))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$int(key);
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    
}


    static read(joints: HashMap<Integer, Joint>, joint: Joint, property: string, scale: number, inverseDt: number): number{

                        if(joint instanceof DistanceJoint)
                        
                                    {
                                    
    let current: DistanceJoint = joint as DistanceJoint;;
    

                        if(("DistanceJointDampingRatio" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return current.getDampingRatio();;
    

                                    }
                                

                        if(("DistanceJointFrequency" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return current.getFrequency();;
    

                                    }
                                

                        if(("DistanceJointLength" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(current.getLength() *scale);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

                        if(joint instanceof RevoluteJoint)
                        
                                    {
                                    
    let current: RevoluteJoint = joint as RevoluteJoint;;
    

                        if(("RevoluteJointReferenceAngle" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.toDegrees(current.getReferenceAngle());;
    

                                    }
                                

                        if(("RevoluteJointAngle" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.toDegrees(current.getJointAngle());;
    

                                    }
                                

                        if(("RevoluteJointSpeed" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.toDegrees(current.getJointSpeed());;
    

                                    }
                                

                        if(("RevoluteJointMinAngle" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.toDegrees(current.getLowerLimit());;
    

                                    }
                                

                        if(("RevoluteJointMaxAngle" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.toDegrees(current.getUpperLimit());;
    

                                    }
                                

                        if(("RevoluteJointMaxMotorTorque" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return current.getMaxMotorTorque();;
    

                                    }
                                

                        if(("RevoluteJointMotorTorque" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return current.getMotorTorque(inverseDt);;
    

                                    }
                                

                        if(("RevoluteJointMotorSpeed" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.toDegrees(current.getMotorSpeed());;
    

                                    }
                                

                        if(("RevoluteJointMotorEnabled" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (current.isMotorEnabled() ? 1 : 0);
    

                                    }
                                

                        if(("RevoluteJointLimitsEnabled" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (current.isLimitEnabled() ? 1 : 0);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

                        if(joint instanceof PrismaticJoint)
                        
                                    {
                                    
    let current: PrismaticJoint = joint as PrismaticJoint;;
    

                        if(("PrismaticJointAxisAngle" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDPhysicsJointSettings.axisAngle(current.getLocalAxisA());;
    

                                    }
                                

                        if(("PrismaticJointSpeed" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(current.getJointSpeed() *scale);
    

                                    }
                                

                        if(("PrismaticJointTranslation" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(current.getJointTranslation() *scale);
    

                                    }
                                

                        if(("PrismaticJointReferenceAngle" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.toDegrees(current.getReferenceAngle());;
    

                                    }
                                

                        if(("PrismaticJointMinTranslation" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(current.getLowerLimit() *scale);
    

                                    }
                                

                        if(("PrismaticJointMaxTranslation" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(current.getUpperLimit() *scale);
    

                                    }
                                

                        if(("PrismaticJointMotorForce" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return current.getMotorForce(inverseDt);;
    

                                    }
                                

                        if(("PrismaticJointMotorSpeed" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(current.getMotorSpeed() *scale);
    

                                    }
                                

                        if(("PrismaticJointMaxMotorForce" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return current.getMaxMotorForce();;
    

                                    }
                                

                        if(("PrismaticJointMotorEnabled" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (current.isMotorEnabled() ? 1 : 0);
    

                                    }
                                

                        if(("PrismaticJointLimitsEnabled" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (current.isLimitEnabled() ? 1 : 0);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

                        if(joint instanceof PulleyJoint)
                        
                                    {
                                    
    let current: PulleyJoint = joint as PulleyJoint;;
    

                        if(("PulleyJointFirstLength" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(current.getLengthA() *scale);
    

                                    }
                                

                        if(("PulleyJointSecondLength" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(current.getLengthB() *scale);
    

                                    }
                                

                        if(("PulleyJointFirstGroundAnchorX" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(current.getGroundAnchorA()!.x *scale);
    

                                    }
                                

                        if(("PulleyJointFirstGroundAnchorY" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(current.getGroundAnchorA()!.y *scale);
    

                                    }
                                

                        if(("PulleyJointSecondGroundAnchorX" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(current.getGroundAnchorB()!.x *scale);
    

                                    }
                                

                        if(("PulleyJointSecondGroundAnchorY" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(current.getGroundAnchorB()!.y *scale);
    

                                    }
                                

                        if(("PulleyJointRatio" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return current.getRatio();;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

                        if(joint instanceof GearJoint)
                        
                                    {
                                    
    let current: GearJoint = joint as GearJoint;;
    

                        if(("GearJointRatio" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return current.getRatio();;
    

                                    }
                                

                        if(("GearJointFirstJoint" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDPhysicsJointSettings.id(joints, current.getJoint1());;
    

                                    }
                                

                        if(("GearJointSecondJoint" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDPhysicsJointSettings.id(joints, current.getJoint2());;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

                        if(joint instanceof MouseJoint)
                        
                                    {
                                    
    let current: MouseJoint = joint as MouseJoint;;
    

                        if(("MouseJointTargetX" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(current.getTarget()!.x *scale);
    

                                    }
                                

                        if(("MouseJointTargetY" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(current.getTarget()!.y *scale);
    

                                    }
                                

                        if(("MouseJointMaxForce" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return current.getMaxForce();;
    

                                    }
                                

                        if(("MouseJointFrequency" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return current.getFrequency();;
    

                                    }
                                

                        if(("MouseJointDampingRatio" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return current.getDampingRatio();;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

                        if(joint instanceof WheelJoint)
                        
                                    {
                                    
    let current: WheelJoint = joint as WheelJoint;;
    

                        if(("WheelJointAxisAngle" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDPhysicsJointSettings.axisAngle(current.getLocalAxisA());;
    

                                    }
                                

                        if(("WheelJointTranslation" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(current.getJointTranslation() *scale);
    

                                    }
                                

                        if(("WheelJointSpeed" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.toDegrees(current.getJointSpeed());;
    

                                    }
                                

                        if(("WheelJointMaxMotorTorque" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return current.getMaxMotorTorque();;
    

                                    }
                                

                        if(("WheelJointMotorTorque" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return current.getMotorTorque(inverseDt);;
    

                                    }
                                

                        if(("WheelJointMotorSpeed" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.toDegrees(current.getMotorSpeed());;
    

                                    }
                                

                        if(("WheelJointFrequency" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return current.getSpringFrequencyHz();;
    

                                    }
                                

                        if(("WheelJointDampingRatio" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return current.getSpringDampingRatio();;
    

                                    }
                                

                        if(("WheelJointMotorEnabled" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (current.isMotorEnabled() ? 1 : 0);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

                        if(joint instanceof FrictionJoint)
                        
                                    {
                                    
    let current: FrictionJoint = joint as FrictionJoint;;
    

                        if(("FrictionJointMaxForce" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return current.getMaxForce();;
    

                                    }
                                

                        if(("FrictionJointMaxTorque" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return current.getMaxTorque();;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

                        if(joint instanceof RopeJoint)
                        
                                    {
                                    
    let current: RopeJoint = joint as RopeJoint;;
    

                        if(("RopeJointMaxLength" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(current.getMaxLength() *scale);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

                        if(joint instanceof WeldJoint)
                        
                                    {
                                    
    let current: WeldJoint = joint as WeldJoint;;
    

                        if(("WeldJointReferenceAngle" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.toDegrees(current.getReferenceAngle());;
    

                                    }
                                

                        if(("WeldJointFrequency" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return current.getFrequency();;
    

                                    }
                                

                        if(("WeldJointDampingRatio" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return current.getDampingRatio();;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    
}


    static update(joint: Joint, property: string, value: number, scale: number){

                        if(Number.isNaN(value) || (globalThis.Math.abs(value) === Infinity))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let v: number = jr$fround(value);;
    

                        if(joint instanceof DistanceJoint)
                        
                                    {
                                    
    let target: DistanceJoint = joint as DistanceJoint;;
    

                        if((property === "DistanceJointLength") && v > 0)
                        
                                    {
                                    target.setLength(jr$fround(v /scale));
    

                                    }
                                
                             else 
                        if((property === "DistanceJointFrequency") && v >= 0)
                        
                                    {
                                    target.setFrequency(v);
    

                                    }
                                
                             else 
                        if((property === "DistanceJointDampingRatio") && v >= 0)
                        
                                    {
                                    target.setDampingRatio(v);
    

                                    }
                                

                                    }
                                
                             else 
                        if(joint instanceof RevoluteJoint)
                        
                                    {
                                    
    let target: RevoluteJoint = joint as RevoluteJoint;;
    

                        if((property === "RevoluteJointMaxMotorTorque") && v >= 0)
                        
                                    {
                                    target.setMaxMotorTorque(v);
    

                                    }
                                
                             else 
                        if((property === "RevoluteJointMotorSpeed"))
                        
                                    {
                                    target.setMotorSpeed(jr$fround(Math.toRadians(value)));
    

                                    }
                                

                                    }
                                
                             else 
                        if(joint instanceof PrismaticJoint)
                        
                                    {
                                    
    let target: PrismaticJoint = joint as PrismaticJoint;;
    

                        if((property === "PrismaticJointMaxMotorForce") && v >= 0)
                        
                                    {
                                    target.setMaxMotorForce(v);
    

                                    }
                                
                             else 
                        if((property === "PrismaticJointMotorSpeed"))
                        
                                    {
                                    target.setMotorSpeed(jr$fround(v /scale));
    

                                    }
                                

                                    }
                                
                             else 
                        if(joint instanceof MouseJoint)
                        
                                    {
                                    
    let target: MouseJoint = joint as MouseJoint;;
    

                        if((property === "MouseJointFrequency") && v >= 0)
                        
                                    {
                                    target.setFrequency(v);
    

                                    }
                                
                             else 
                        if((property === "MouseJointDampingRatio") && v >= 0)
                        
                                    {
                                    target.setDampingRatio(v);
    

                                    }
                                
                             else 
                        if((property === "MouseJointMaxForce") && v >= 0)
                        
                                    {
                                    target.setMaxForce(v);
    

                                    }
                                

                                    }
                                
                             else 
                        if(joint instanceof WheelJoint)
                        
                                    {
                                    
    let target: WheelJoint = joint as WheelJoint;;
    

                        if((property === "WheelJointFrequency") && v >= 0)
                        
                                    {
                                    target.setSpringFrequencyHz(v);
    

                                    }
                                
                             else 
                        if((property === "WheelJointDampingRatio") && v >= 0)
                        
                                    {
                                    target.setSpringDampingRatio(v);
    

                                    }
                                
                             else 
                        if((property === "WheelJointMaxMotorTorque") && v >= 0)
                        
                                    {
                                    target.setMaxMotorTorque(v);
    

                                    }
                                
                             else 
                        if((property === "WheelJointMotorSpeed"))
                        
                                    {
                                    target.setMotorSpeed(jr$fround(Math.toRadians(value)));
    

                                    }
                                

                                    }
                                
                             else 
                        if(joint instanceof WeldJoint)
                        
                                    {
                                    
    let target: WeldJoint = joint as WeldJoint;;
    

                        if((property === "WeldJointFrequency") && v >= 0)
                        
                                    {
                                    target.setFrequency(v);
    

                                    }
                                
                             else 
                        if((property === "WeldJointDampingRatio") && v >= 0)
                        
                                    {
                                    target.setDampingRatio(v);
    

                                    }
                                

                                    }
                                
                             else 
                        if(joint instanceof FrictionJoint)
                        
                                    {
                                    
    let target: FrictionJoint = joint as FrictionJoint;;
    

                        if((property === "FrictionJointMaxTorque") && v >= 0)
                        
                                    {
                                    target.setMaxTorque(v);
    

                                    }
                                
                             else 
                        if((property === "FrictionJointMaxForce") && v >= 0)
                        
                                    {
                                    target.setMaxForce(v);
    

                                    }
                                

                                    }
                                
                             else 
                        if(joint instanceof GearJoint && (property === "GearJointRatio"))
                        
                                    {
                                    (joint as GearJoint).setRatio(v);
    

                                    }
                                
                             else 
                        if(joint instanceof RopeJoint && (property === "RopeJointMaxLength") && v > 0)
                        
                                    {
                                    (joint as RopeJoint).setMaxLength(jr$fround(v /scale));
    

                                    }
                                
}


}

