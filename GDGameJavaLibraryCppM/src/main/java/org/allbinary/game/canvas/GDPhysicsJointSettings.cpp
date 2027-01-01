
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTSETTINGS_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTSETTINGS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDPhysicsJointSettings.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Double.h"
        
#include <java/util/HashMap.h>

      
#include <org/jbox2d/common/Vec2.h>

      
#include <org/jbox2d/dynamics/joints/Joint.h>

      
#include <org/jbox2d/dynamics/joints/DistanceJoint.h>

      
#include <org/jbox2d/dynamics/joints/FrictionJoint.h>

      
#include <org/jbox2d/dynamics/joints/GearJoint.h>

      
#include <org/jbox2d/dynamics/joints/MouseJoint.h>

      
#include <org/jbox2d/dynamics/joints/PrismaticJoint.h>

      
#include <org/jbox2d/dynamics/joints/PulleyJoint.h>

      
#include <org/jbox2d/dynamics/joints/RevoluteJoint.h>

      
#include <org/jbox2d/dynamics/joints/RopeJoint.h>

      
#include <org/jbox2d/dynamics/joints/WeldJoint.h>

      
#include <org/jbox2d/dynamics/joints/WheelJoint.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 

GDPhysicsJointSettings::GDPhysicsJointSettings() : GDPhysicsJointSettings(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDPhysicsJointSettings::javaConstruct() -> void {
        }
        
GDPhysicsJointSettings::GDPhysicsJointSettings(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDPhysicsJointSettings::axisAngle(Vec2* axis) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::toDegrees(JavaTemps().keep(Math::atan2(JavaTemps().keep(javaHere(axis)->y), JavaTemps().keep(javaHere(axis)->x)))));;
}


    auto GDPhysicsJointSettings::id(HashMap<int32_t, Joint*>* joints, Joint* joint) -> int32_t{

                        for (int32_t key : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(joints)->keySet())); }))
                            {

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(joint)) == dynamic_cast<const void*>(JavaTemps().keep(javaHere(joints)->get(key))))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return key;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}


    auto GDPhysicsJointSettings::read(HashMap<int32_t, Joint*>* joints, Joint* joint, std::string property, float scale, float inverseDt) -> double{

                        if(
                                        (JavaTemps(), (dynamic_cast<const DistanceJoint*>(javaRaw(joint)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<DistanceJoint*> current = (JavaTemps(), javaFresh(javaCast<DistanceJoint*>(javaRaw(joint))));;
    

                        if((JavaTemps(), JavaObjects::equals("DistanceJointDampingRatio", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getDampingRatio());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("DistanceJointFrequency", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getFrequency());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("DistanceJointLength", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getLength() *scale);

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

                        if(
                                        (JavaTemps(), (dynamic_cast<const RevoluteJoint*>(javaRaw(joint)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<RevoluteJoint*> current = (JavaTemps(), javaFresh(javaCast<RevoluteJoint*>(javaRaw(joint))));;
    

                        if((JavaTemps(), JavaObjects::equals("RevoluteJointReferenceAngle", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::toDegrees(JavaTemps().keep(current->getReferenceAngle())));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("RevoluteJointAngle", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::toDegrees(JavaTemps().keep(current->getJointAngle())));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("RevoluteJointSpeed", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::toDegrees(JavaTemps().keep(current->getJointSpeed())));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("RevoluteJointMinAngle", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::toDegrees(JavaTemps().keep(current->getLowerLimit())));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("RevoluteJointMaxAngle", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::toDegrees(JavaTemps().keep(current->getUpperLimit())));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("RevoluteJointMaxMotorTorque", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getMaxMotorTorque());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("RevoluteJointMotorTorque", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getMotorTorque(inverseDt));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("RevoluteJointMotorSpeed", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::toDegrees(JavaTemps().keep(current->getMotorSpeed())));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("RevoluteJointMotorEnabled", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->isMotorEnabled()
                        ?
                                1
                                :

                            0);;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("RevoluteJointLimitsEnabled", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->isLimitEnabled()
                        ?
                                1
                                :

                            0);;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

                        if(
                                        (JavaTemps(), (dynamic_cast<const PrismaticJoint*>(javaRaw(joint)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<PrismaticJoint*> current = (JavaTemps(), javaFresh(javaCast<PrismaticJoint*>(javaRaw(joint))));;
    

                        if((JavaTemps(), JavaObjects::equals("PrismaticJointAxisAngle", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDPhysicsJointSettings::axisAngle(JavaTemps().keep(current->getLocalAxisA())));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("PrismaticJointSpeed", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getJointSpeed() *scale);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("PrismaticJointTranslation", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getJointTranslation() *scale);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("PrismaticJointReferenceAngle", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::toDegrees(JavaTemps().keep(current->getReferenceAngle())));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("PrismaticJointMinTranslation", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getLowerLimit() *scale);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("PrismaticJointMaxTranslation", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getUpperLimit() *scale);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("PrismaticJointMotorForce", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getMotorForce(inverseDt));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("PrismaticJointMotorSpeed", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getMotorSpeed() *scale);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("PrismaticJointMaxMotorForce", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getMaxMotorForce());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("PrismaticJointMotorEnabled", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->isMotorEnabled()
                        ?
                                1
                                :

                            0);;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("PrismaticJointLimitsEnabled", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->isLimitEnabled()
                        ?
                                1
                                :

                            0);;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

                        if(
                                        (JavaTemps(), (dynamic_cast<const PulleyJoint*>(javaRaw(joint)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<PulleyJoint*> current = (JavaTemps(), javaFresh(javaCast<PulleyJoint*>(javaRaw(joint))));;
    

                        if((JavaTemps(), JavaObjects::equals("PulleyJointFirstLength", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getLengthA() *scale);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("PulleyJointSecondLength", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getLengthB() *scale);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("PulleyJointFirstGroundAnchorX", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(current->getGroundAnchorA()))->x *scale);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("PulleyJointFirstGroundAnchorY", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(current->getGroundAnchorA()))->y *scale);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("PulleyJointSecondGroundAnchorX", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(current->getGroundAnchorB()))->x *scale);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("PulleyJointSecondGroundAnchorY", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(current->getGroundAnchorB()))->y *scale);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("PulleyJointRatio", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getRatio());;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

                        if(
                                        (JavaTemps(), (dynamic_cast<const GearJoint*>(javaRaw(joint)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<GearJoint*> current = (JavaTemps(), javaFresh(javaCast<GearJoint*>(javaRaw(joint))));;
    

                        if((JavaTemps(), JavaObjects::equals("GearJointRatio", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getRatio());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("GearJointFirstJoint", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDPhysicsJointSettings::id(joints, JavaTemps().keep(current->getJoint1())));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("GearJointSecondJoint", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDPhysicsJointSettings::id(joints, JavaTemps().keep(current->getJoint2())));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

                        if(
                                        (JavaTemps(), (dynamic_cast<const MouseJoint*>(javaRaw(joint)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<MouseJoint*> current = (JavaTemps(), javaFresh(javaCast<MouseJoint*>(javaRaw(joint))));;
    

                        if((JavaTemps(), JavaObjects::equals("MouseJointTargetX", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(current->getTarget()))->x *scale);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("MouseJointTargetY", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(current->getTarget()))->y *scale);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("MouseJointMaxForce", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getMaxForce());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("MouseJointFrequency", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getFrequency());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("MouseJointDampingRatio", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getDampingRatio());;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

                        if(
                                        (JavaTemps(), (dynamic_cast<const WheelJoint*>(javaRaw(joint)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<WheelJoint*> current = (JavaTemps(), javaFresh(javaCast<WheelJoint*>(javaRaw(joint))));;
    

                        if((JavaTemps(), JavaObjects::equals("WheelJointAxisAngle", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDPhysicsJointSettings::axisAngle(JavaTemps().keep(current->getLocalAxisA())));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("WheelJointTranslation", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getJointTranslation() *scale);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("WheelJointSpeed", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::toDegrees(JavaTemps().keep(current->getJointSpeed())));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("WheelJointMaxMotorTorque", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getMaxMotorTorque());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("WheelJointMotorTorque", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getMotorTorque(inverseDt));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("WheelJointMotorSpeed", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::toDegrees(JavaTemps().keep(current->getMotorSpeed())));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("WheelJointFrequency", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getSpringFrequencyHz());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("WheelJointDampingRatio", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getSpringDampingRatio());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("WheelJointMotorEnabled", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->isMotorEnabled()
                        ?
                                1
                                :

                            0);;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

                        if(
                                        (JavaTemps(), (dynamic_cast<const FrictionJoint*>(javaRaw(joint)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<FrictionJoint*> current = (JavaTemps(), javaFresh(javaCast<FrictionJoint*>(javaRaw(joint))));;
    

                        if((JavaTemps(), JavaObjects::equals("FrictionJointMaxForce", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getMaxForce());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("FrictionJointMaxTorque", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getMaxTorque());;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

                        if(
                                        (JavaTemps(), (dynamic_cast<const RopeJoint*>(javaRaw(joint)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<RopeJoint*> current = (JavaTemps(), javaFresh(javaCast<RopeJoint*>(javaRaw(joint))));;
    

                        if((JavaTemps(), JavaObjects::equals("RopeJointMaxLength", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getMaxLength() *scale);

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

                        if(
                                        (JavaTemps(), (dynamic_cast<const WeldJoint*>(javaRaw(joint)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<WeldJoint*> current = (JavaTemps(), javaFresh(javaCast<WeldJoint*>(javaRaw(joint))));;
    

                        if((JavaTemps(), JavaObjects::equals("WeldJointReferenceAngle", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::toDegrees(JavaTemps().keep(current->getReferenceAngle())));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("WeldJointFrequency", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getFrequency());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("WeldJointDampingRatio", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(current->getDampingRatio());;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}


    auto GDPhysicsJointSettings::update(Joint* joint, std::string property, double value, float scale) -> void{

                        if((JavaTemps(), Double.isNaN(value) || Double.isInfinite(value)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    float v = static_cast<float>(value);;
    

                        if(
                                        (JavaTemps(), (dynamic_cast<const DistanceJoint*>(javaRaw(joint)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<DistanceJoint*> target = (JavaTemps(), javaFresh(javaCast<DistanceJoint*>(javaRaw(joint))));;
    

                        if((JavaTemps(), JavaObjects::equals(property, "DistanceJointLength") && v > 0))
                        
                                    {
                                    (JavaTemps(), target->setLength(JavaTemps().keep(v /javaDivisor(scale))));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals(property, "DistanceJointFrequency") && v >= 0))
                        
                                    {
                                    (JavaTemps(), target->setFrequency(v));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals(property, "DistanceJointDampingRatio") && v >= 0))
                        
                                    {
                                    (JavaTemps(), target->setDampingRatio(v));
    

                                    }
                                

                                    }
                                
                             else 
                        if(
                                        (JavaTemps(), (dynamic_cast<const RevoluteJoint*>(javaRaw(joint)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<RevoluteJoint*> target = (JavaTemps(), javaFresh(javaCast<RevoluteJoint*>(javaRaw(joint))));;
    

                        if((JavaTemps(), JavaObjects::equals(property, "RevoluteJointMaxMotorTorque") && v >= 0))
                        
                                    {
                                    (JavaTemps(), target->setMaxMotorTorque(v));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals(property, "RevoluteJointMotorSpeed")))
                        
                                    {
                                    (JavaTemps(), target->setMotorSpeed(JavaTemps().keep(static_cast<float>(JavaTemps().keep(Math::toRadians(value))))));
    

                                    }
                                

                                    }
                                
                             else 
                        if(
                                        (JavaTemps(), (dynamic_cast<const PrismaticJoint*>(javaRaw(joint)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<PrismaticJoint*> target = (JavaTemps(), javaFresh(javaCast<PrismaticJoint*>(javaRaw(joint))));;
    

                        if((JavaTemps(), JavaObjects::equals(property, "PrismaticJointMaxMotorForce") && v >= 0))
                        
                                    {
                                    (JavaTemps(), target->setMaxMotorForce(v));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals(property, "PrismaticJointMotorSpeed")))
                        
                                    {
                                    (JavaTemps(), target->setMotorSpeed(JavaTemps().keep(v /javaDivisor(scale))));
    

                                    }
                                

                                    }
                                
                             else 
                        if(
                                        (JavaTemps(), (dynamic_cast<const MouseJoint*>(javaRaw(joint)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<MouseJoint*> target = (JavaTemps(), javaFresh(javaCast<MouseJoint*>(javaRaw(joint))));;
    

                        if((JavaTemps(), JavaObjects::equals(property, "MouseJointFrequency") && v >= 0))
                        
                                    {
                                    (JavaTemps(), target->setFrequency(v));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals(property, "MouseJointDampingRatio") && v >= 0))
                        
                                    {
                                    (JavaTemps(), target->setDampingRatio(v));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals(property, "MouseJointMaxForce") && v >= 0))
                        
                                    {
                                    (JavaTemps(), target->setMaxForce(v));
    

                                    }
                                

                                    }
                                
                             else 
                        if(
                                        (JavaTemps(), (dynamic_cast<const WheelJoint*>(javaRaw(joint)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<WheelJoint*> target = (JavaTemps(), javaFresh(javaCast<WheelJoint*>(javaRaw(joint))));;
    

                        if((JavaTemps(), JavaObjects::equals(property, "WheelJointFrequency") && v >= 0))
                        
                                    {
                                    (JavaTemps(), target->setSpringFrequencyHz(v));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals(property, "WheelJointDampingRatio") && v >= 0))
                        
                                    {
                                    (JavaTemps(), target->setSpringDampingRatio(v));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals(property, "WheelJointMaxMotorTorque") && v >= 0))
                        
                                    {
                                    (JavaTemps(), target->setMaxMotorTorque(v));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals(property, "WheelJointMotorSpeed")))
                        
                                    {
                                    (JavaTemps(), target->setMotorSpeed(JavaTemps().keep(static_cast<float>(JavaTemps().keep(Math::toRadians(value))))));
    

                                    }
                                

                                    }
                                
                             else 
                        if(
                                        (JavaTemps(), (dynamic_cast<const WeldJoint*>(javaRaw(joint)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<WeldJoint*> target = (JavaTemps(), javaFresh(javaCast<WeldJoint*>(javaRaw(joint))));;
    

                        if((JavaTemps(), JavaObjects::equals(property, "WeldJointFrequency") && v >= 0))
                        
                                    {
                                    (JavaTemps(), target->setFrequency(v));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals(property, "WeldJointDampingRatio") && v >= 0))
                        
                                    {
                                    (JavaTemps(), target->setDampingRatio(v));
    

                                    }
                                

                                    }
                                
                             else 
                        if(
                                        (JavaTemps(), (dynamic_cast<const FrictionJoint*>(javaRaw(joint)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<FrictionJoint*> target = (JavaTemps(), javaFresh(javaCast<FrictionJoint*>(javaRaw(joint))));;
    

                        if((JavaTemps(), JavaObjects::equals(property, "FrictionJointMaxTorque") && v >= 0))
                        
                                    {
                                    (JavaTemps(), target->setMaxTorque(v));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals(property, "FrictionJointMaxForce") && v >= 0))
                        
                                    {
                                    (JavaTemps(), target->setMaxForce(v));
    

                                    }
                                

                                    }
                                
                             else 
                        if(
                                    (JavaTemps(), (dynamic_cast<const GearJoint*>(javaRaw(joint)) != nullptr)
                                 && JavaObjects::equals(property, "GearJointRatio")))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep((javaCast<GearJoint*>(javaRaw(joint)))))->setRatio(v));
    

                                    }
                                
                             else 
                        if(
                                    (JavaTemps(), (dynamic_cast<const RopeJoint*>(javaRaw(joint)) != nullptr)
                                 && JavaObjects::equals(property, "RopeJointMaxLength") && v > 0))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep((javaCast<RopeJoint*>(javaRaw(joint)))))->setMaxLength(JavaTemps().keep(v /javaDivisor(scale))));
    

                                    }
                                
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTSETTINGS_CPP
