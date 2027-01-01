
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTS_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDPhysicsJoints.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Boolean.h"
        
#include <org/jbox2d/common/Vec2.h>

      
#include <org/jbox2d/dynamics/Body.h>

      
#include <org/jbox2d/dynamics/joints/DistanceJointDef.h>

      
#include <org/jbox2d/dynamics/joints/FrictionJointDef.h>

      
#include <org/jbox2d/dynamics/joints/JointDef.h>

      
#include <org/jbox2d/dynamics/joints/PrismaticJointDef.h>

      
#include <org/jbox2d/dynamics/joints/PulleyJointDef.h>

      
#include <org/jbox2d/dynamics/joints/RevoluteJointDef.h>

      
#include <org/jbox2d/dynamics/joints/RopeJointDef.h>

      
#include <org/jbox2d/dynamics/joints/WeldJointDef.h>

      
#include <org/jbox2d/dynamics/joints/WheelJointDef.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#elif __has_include("GDInstruction.h")
#include "GDInstruction.h"
#endif
// Build a constraint from the two independent world-space anchors supplied by Physics2. 

GDPhysicsJoints::GDPhysicsJoints(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDPhysicsJoints::GDPhysicsJoints() : GDPhysicsJoints(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDPhysicsJoints::javaConstruct() -> void
            {
}


    auto GDPhysicsJoints::enabled(std::string value) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::equalsIgnoreCase("yes", value) || JavaObjects::equals("1", value) || Boolean::parseBoolean(value));
}


    auto GDPhysicsJoints::angle(double degrees) -> float{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(static_cast<float>(JavaTemps().keep(Math::toRadians(degrees))));
}


    auto GDPhysicsJoints::axis(Body* owner, double degrees) -> Vec2*{

    double angle = (JavaTemps(), Math::toRadians(degrees) -javaHere(owner)->getAngle());;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Vec2::of(JavaTemps().keep(static_cast<float>(JavaTemps().keep(Math::cos(angle)))), JavaTemps().keep(static_cast<float>(JavaTemps().keep(Math::sin(angle))))));;
}


                //@Throws(Exception.constructor)
            
    auto GDPhysicsJoints::position(GDInstruction* action, int32_t index, float scale) -> Vec2*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(static_cast<float>(JavaTemps().keep(javaHere(action)->n(index))) /javaDivisor(scale))); return Vec2::of(std::move(javaOrdered1), JavaTemps().keep(static_cast<float>(JavaTemps().keep(javaHere(action)->n(index +1))) /javaDivisor(scale))); }());;
}


                //@Throws(Exception.constructor)
            
    auto GDPhysicsJoints::create(std::string type, Body* a, Body* b, GDInstruction* data, float scale) -> JointDef*{

    JavaFin<Vec2*> first = (JavaTemps(), javaFresh(GDPhysicsJoints::position(data, 2, scale)));;
    

    JavaFin<Vec2*> second = (JavaTemps(), javaFresh(GDPhysicsJoints::position(data, 5, scale)));;
    

    JavaFin<Vec2*> localA = (JavaTemps(), javaFresh(javaHere(a)->getLocalPoint(javaRaw(first))));;
    

    JavaFin<Vec2*> localB = (JavaTemps(), javaFresh(javaHere(b)->getLocalPoint(javaRaw(second))));;
    

    JavaVar<JointDef*> result;;
    

                        if((JavaTemps(), JavaObjects::equals("Physics2::AddDistanceJoint", type)))
                        
                                    {
                                    
    JavaFin<DistanceJointDef*> distance = (JavaTemps(), javaFresh(JavaNew<DistanceJointDef>().get()));;
    
(JavaTemps(), distance->initialize(a, b, javaRaw(first), javaRaw(second)));
    

                        if((JavaTemps(), javaHere(data)->n(7) > 0))
                        
                                    {
                                    (JavaTemps(), distance->length= javaFresh(static_cast<float>(JavaTemps().keep(javaHere(data)->n(7))) /javaDivisor(scale)));
    

                                    }
                                
(JavaTemps(), distance->frequencyHz= javaFresh(static_cast<float>(JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(javaHere(data)->n(8)))))));
    
(JavaTemps(), distance->dampingRatio= javaFresh(JavaString::length(JavaTemps().keep(javaHere(data)->p(9))) == 0
                        ?
                                1
                                :

                            static_cast<float>(JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(javaHere(data)->n(9)))))));
    
result= distance;
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("Physics2::AddRevoluteJointBetweenTwoBodies", type)))
                        
                                    {
                                    
    JavaFin<RevoluteJointDef*> pivot = (JavaTemps(), javaFresh(JavaNew<RevoluteJointDef>().get()));;
    
(JavaTemps(), javaHere(JavaTemps().keep(pivot->localAnchorA))->set(javaRaw(localA)));
    
(JavaTemps(), javaHere(JavaTemps().keep(pivot->localAnchorB))->set(javaRaw(localB)));
    
(JavaTemps(), pivot->enableLimit= javaFresh(GDPhysicsJoints::enabled(JavaTemps().keep(javaHere(data)->p(7)))));
    
(JavaTemps(), pivot->referenceAngle= javaFresh(GDPhysicsJoints::angle(JavaTemps().keep(javaHere(data)->n(8)))));
    
(JavaTemps(), pivot->lowerAngle= javaFresh(GDPhysicsJoints::angle(JavaTemps().keep(javaHere(data)->n(9)))));
    
(JavaTemps(), pivot->upperAngle= javaFresh(GDPhysicsJoints::angle(JavaTemps().keep(javaHere(data)->n(10)))));
    
(JavaTemps(), pivot->enableMotor= javaFresh(GDPhysicsJoints::enabled(JavaTemps().keep(javaHere(data)->p(11)))));
    
(JavaTemps(), pivot->motorSpeed= javaFresh(GDPhysicsJoints::angle(JavaTemps().keep(javaHere(data)->n(12)))));
    
(JavaTemps(), pivot->maxMotorTorque= javaFresh(static_cast<float>(JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(javaHere(data)->n(13)))))));
    
result= pivot;
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("Physics2::AddPrismaticJoint", type)))
                        
                                    {
                                    
    JavaFin<PrismaticJointDef*> slider = (JavaTemps(), javaFresh(JavaNew<PrismaticJointDef>().get()));;
    
(JavaTemps(), javaHere(JavaTemps().keep(slider->localAnchorA))->set(javaRaw(localA)));
    
(JavaTemps(), javaHere(JavaTemps().keep(slider->localAnchorB))->set(javaRaw(localB)));
    
(JavaTemps(), javaHere(JavaTemps().keep(slider->localAxisA))->set(JavaTemps().keep(GDPhysicsJoints::axis(a, JavaTemps().keep(javaHere(data)->n(7))))));
    
(JavaTemps(), slider->referenceAngle= javaFresh(GDPhysicsJoints::angle(JavaTemps().keep(javaHere(data)->n(8)))));
    
(JavaTemps(), slider->enableLimit= javaFresh(GDPhysicsJoints::enabled(JavaTemps().keep(javaHere(data)->p(9)))));
    
(JavaTemps(), slider->lowerTranslation= javaFresh(static_cast<float>(JavaTemps().keep(javaHere(data)->n(10))) /javaDivisor(scale)));
    
(JavaTemps(), slider->upperTranslation= javaFresh(static_cast<float>(JavaTemps().keep(javaHere(data)->n(11))) /javaDivisor(scale)));
    
(JavaTemps(), slider->enableMotor= javaFresh(GDPhysicsJoints::enabled(JavaTemps().keep(javaHere(data)->p(12)))));
    
(JavaTemps(), slider->motorSpeed= javaFresh(static_cast<float>(JavaTemps().keep(javaHere(data)->n(13))) /javaDivisor(scale)));
    
(JavaTemps(), slider->maxMotorForce= javaFresh(static_cast<float>(JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(javaHere(data)->n(14)))))));
    
result= slider;
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("Physics2::AddPulleyJoint", type)))
                        
                                    {
                                    
    JavaFin<PulleyJointDef*> pulley = (JavaTemps(), javaFresh(JavaNew<PulleyJointDef>().get()));;
    

    float ratio = (JavaTemps(), static_cast<float>(JavaTemps().keep(javaHere(data)->n(13))));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(GDPhysicsJoints::position(data, 7, scale))); return pulley->initialize(a, b, std::move(javaOrdered1), JavaTemps().keep(GDPhysicsJoints::position(data, 9, scale)), javaRaw(first), javaRaw(second), ratio > 0
                        ?
                                ratio
                                :

                            1); }());
    

                        if((JavaTemps(), javaHere(data)->n(11) > 0))
                        
                                    {
                                    (JavaTemps(), pulley->lengthA= javaFresh(static_cast<float>(JavaTemps().keep(javaHere(data)->n(11))) /javaDivisor(scale)));
    

                                    }
                                

                        if((JavaTemps(), javaHere(data)->n(12) > 0))
                        
                                    {
                                    (JavaTemps(), pulley->lengthB= javaFresh(static_cast<float>(JavaTemps().keep(javaHere(data)->n(12))) /javaDivisor(scale)));
    

                                    }
                                
result= pulley;
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("Physics2::AddWheelJoint", type)))
                        
                                    {
                                    
    JavaFin<WheelJointDef*> wheel = (JavaTemps(), javaFresh(JavaNew<WheelJointDef>().get()));;
    
(JavaTemps(), javaHere(JavaTemps().keep(wheel->localAnchorA))->set(javaRaw(localA)));
    
(JavaTemps(), javaHere(JavaTemps().keep(wheel->localAnchorB))->set(javaRaw(localB)));
    
(JavaTemps(), javaHere(JavaTemps().keep(wheel->localAxisA))->set(JavaTemps().keep(GDPhysicsJoints::axis(a, JavaTemps().keep(javaHere(data)->n(7))))));
    
(JavaTemps(), wheel->frequencyHz= javaFresh(javaHere(data)->n(8) > 0
                        ?
                                static_cast<float>(JavaTemps().keep(javaHere(data)->n(8)))
                                :

                            1));
    
(JavaTemps(), wheel->dampingRatio= javaFresh(static_cast<float>(JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(javaHere(data)->n(9)))))));
    
(JavaTemps(), wheel->enableMotor= javaFresh(GDPhysicsJoints::enabled(JavaTemps().keep(javaHere(data)->p(10)))));
    
(JavaTemps(), wheel->motorSpeed= javaFresh(GDPhysicsJoints::angle(JavaTemps().keep(javaHere(data)->n(11)))));
    
(JavaTemps(), wheel->maxMotorTorque= javaFresh(static_cast<float>(JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(javaHere(data)->n(12)))))));
    
result= wheel;
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("Physics2::AddWeldJoint", type)))
                        
                                    {
                                    
    JavaFin<WeldJointDef*> weld = (JavaTemps(), javaFresh(JavaNew<WeldJointDef>().get()));;
    
(JavaTemps(), javaHere(JavaTemps().keep(weld->localAnchorA))->set(javaRaw(localA)));
    
(JavaTemps(), javaHere(JavaTemps().keep(weld->localAnchorB))->set(javaRaw(localB)));
    
(JavaTemps(), weld->referenceAngle= javaFresh(GDPhysicsJoints::angle(JavaTemps().keep(javaHere(data)->n(7)))));
    
(JavaTemps(), weld->frequencyHz= javaFresh(javaHere(data)->n(8) > 0
                        ?
                                static_cast<float>(JavaTemps().keep(javaHere(data)->n(8)))
                                :

                            1));
    
(JavaTemps(), weld->dampingRatio= javaFresh(static_cast<float>(JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(javaHere(data)->n(9)))))));
    
result= weld;
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("Physics2::AddRopeJoint", type)))
                        
                                    {
                                    
    JavaFin<RopeJointDef*> rope = (JavaTemps(), javaFresh(JavaNew<RopeJointDef>().get()));;
    
(JavaTemps(), javaHere(JavaTemps().keep(rope->localAnchorA))->set(javaRaw(localA)));
    
(JavaTemps(), javaHere(JavaTemps().keep(rope->localAnchorB))->set(javaRaw(localB)));
    
(JavaTemps(), rope->maxLength= javaFresh(javaHere(data)->n(7) > 0
                        ?
                                static_cast<float>(JavaTemps().keep(javaHere(data)->n(7))) /javaDivisor(scale)
                                :

                            JavaString::length(JavaTemps().keep(second->sub(javaRaw(first))))));
    
result= rope;
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("Physics2::AddFrictionJoint", type)))
                        
                                    {
                                    
    JavaFin<FrictionJointDef*> friction = (JavaTemps(), javaFresh(JavaNew<FrictionJointDef>().get()));;
    
(JavaTemps(), javaHere(JavaTemps().keep(friction->localAnchorA))->set(javaRaw(localA)));
    
(JavaTemps(), javaHere(JavaTemps().keep(friction->localAnchorB))->set(javaRaw(localB)));
    
(JavaTemps(), friction->maxForce= javaFresh(static_cast<float>(JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(javaHere(data)->n(7)))))));
    
(JavaTemps(), friction->maxTorque= javaFresh(static_cast<float>(JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(javaHere(data)->n(8)))))));
    
result= friction;
    

                                    }
                                
                        else {
                            throw (JavaTemps(), IllegalArgumentException(type));

                        }
                            
(JavaTemps(), result->bodyA= a);
    
(JavaTemps(), result->bodyB= b);
    
(JavaTemps(), result->collideConnected= javaFresh(GDPhysicsJoints::enabled(JavaTemps().keep(javaHere(data)->p(JavaTemps().keep(javaHere(data)->parameterCount() -2))))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTS_CPP
