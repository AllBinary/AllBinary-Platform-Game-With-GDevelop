
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDJOINTCONNECTOR_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDJOINTCONNECTOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDJointConnector.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Boolean.h"
        
            #include "java/lang/Double.h"
        
#include <java/util/ArrayList.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#elif __has_include("GDInstruction.h")
#include "GDInstruction.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsJoints.h")
#include "org/allbinary/game/canvas/GDPhysicsJoints.h"
#elif __has_include("GDPhysicsJoints.h")
#include "GDPhysicsJoints.h"
#endif
// Converts the JointConnector extension's marker sprites into Physics2 constraints. 

GDJointConnector::GDJointConnector() : GDJointConnector(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDJointConnector::javaConstruct() -> void {
        }
        
GDJointConnector::GDJointConnector(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDJointConnector::configure(double distance, double frequency, double damping, double breakingForce, bool motor, double speed, double torque, bool limits, double lower, double upper) -> void{
this->distance= distance;
    
this->frequency= frequency;
    
this->damping= damping;
    
this->breakingForce= breakingForce;
    
this->motor= motor;
    
this->speed= speed;
    
this->torque= torque;
    
this->limits= limits;
    
this->lower= lower;
    
this->upper= upper;
    
}


    auto GDJointConnector::contains(GDObject* area, GDObject* point) -> bool{

    double angle = (JavaTemps(), Math::toRadians(JavaTemps().keep(javaHere(area)->Angle())));;
    

    double cos = (JavaTemps(), Math::cos(angle));;
    

    double sin = (JavaTemps(), Math::sin(angle));;
    

    double dx = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(point)->CenterX())); return javaOrdered1 -javaHere(area)->CenterX(); }());;
    

    double dy = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(point)->CenterY())); return javaOrdered1 -javaHere(area)->CenterY(); }());;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::abs(dx *cos +dy *sin) <= javaHere(area)->width *0.5 && Math::abs(dy *cos -dx *sin) <= javaHere(area)->height *0.5);
}


    auto GDJointConnector::number(double value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::numberText(value));;
}


                //@Throws(Exception.constructor)
            
    auto GDJointConnector::create(GDInstruction* data, std::string operation, GDGameLayer* marker, GDGameLayer* first, GDGameLayer* second, bool commonAnchor) -> int32_t{

    JavaFin<GDObject*> a = (JavaTemps(), javaFresh(commonAnchor
                        ?
                                javaRaw(javaHere(marker)->gdObject)
                                :

                            javaRaw(javaHere(first)->gdObject)));;
    

    JavaFin<GDObject*> b = (JavaTemps(), javaFresh(commonAnchor
                        ?
                                javaRaw(javaHere(marker)->gdObject)
                                :

                            javaRaw(javaHere(second)->gdObject)));;
    

    std::string x1 = (JavaTemps(), JavaString::numberText(JavaTemps().keep(a->CenterX())));;
    

    std::string y1 = (JavaTemps(), JavaString::numberText(JavaTemps().keep(a->CenterY())));;
    

    std::string x2 = (JavaTemps(), JavaString::numberText(JavaTemps().keep(b->CenterX())));;
    

    std::string y2 = (JavaTemps(), JavaString::numberText(JavaTemps().keep(b->CenterY())));;
    

    std::string angle = (JavaTemps(), JavaString::numberText(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(second)->gdObject))->Angle())); return javaOrdered1 -javaHere(JavaTemps().keep(javaHere(first)->gdObject))->Angle(); }())));;
    

    JavaArray<std::string> args;;
    

    std::string type;;
    



        switch ((JavaTemps(), JavaString::switchIndex(operation, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"CreateRevoluteJoints", "CreateWeldJoints", "CreateDistanceJoints", "CreateRopeJoints"}; return labels; }))) {
            case 0 /* CreateRevoluteJoints */: {type= "Physics2::AddRevoluteJointBetweenTwoBodies";
    
(JavaTemps(), args= 
                                                {
                                                    "","",x1,y1,"",x2,y2,JavaTemps().keep(Boolean::toString(javaRaw(this->limits))), angle,JavaTemps().keep(GDJointConnector::number(javaRaw(this->lower))), JavaTemps().keep(GDJointConnector::number(javaRaw(this->upper))), JavaTemps().keep(Boolean::toString(javaRaw(this->motor))), JavaTemps().keep(GDJointConnector::number(javaRaw(this->speed))), JavaTemps().keep(GDJointConnector::number(javaRaw(this->torque))), "no",""
                                                });
    
break;

                    
}
case 1 /* CreateWeldJoints */: {type= "Physics2::AddWeldJoint";
    
(JavaTemps(), args= 
                                                {
                                                    "","",x1,y1,"",x2,y2,angle,JavaTemps().keep(GDJointConnector::number(javaRaw(GDJointConnector::WELD_FREQUENCY))), JavaTemps().keep(GDJointConnector::number(javaRaw(GDJointConnector::WELD_DAMPING))), "no",""
                                                });
    
break;

                    
}
case 2 /* CreateDistanceJoints */: {type= "Physics2::AddDistanceJoint";
    
(JavaTemps(), args= 
                                                {
                                                    "","",x1,y1,"",x2,y2,JavaTemps().keep(GDJointConnector::number(javaRaw(this->distance))), JavaTemps().keep(GDJointConnector::number(javaRaw(this->frequency))), JavaTemps().keep(GDJointConnector::number(javaRaw(this->damping))), "no",""
                                                });
    
break;

                    
}
case 3 /* CreateRopeJoints */: {type= "Physics2::AddRopeJoint";
    
(JavaTemps(), args= 
                                                {
                                                    "","",x1,y1,"",x2,y2,JavaTemps().keep(GDJointConnector::number(javaRaw(this->distance))), "no",""
                                                });
    
break;

                    
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}

        }       
        
    

    JavaFin<GDInstruction*> action = (JavaTemps(), javaFresh(JavaNew<GDInstruction>(JavaTemps().keep(javaHere(data)->scene), JavaTemps().keep(javaHere(data)->game), JavaTemps().keep((JavaArray<BasicArrayList*>(0))), type, false, args).get()));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(data)->state))->physics()))->connect(type, javaRaw(first), second, javaRaw(action)));;
}


                //@Throws(Exception.constructor)
            
    auto GDJointConnector::connect(GDInstruction* data, std::string operation, GDGameLayer* marker, ArrayList<GDGameLayer*>* bodies) -> void{

                        if((JavaTemps(), this->joint != 0 || javaHere(marker)->isDestroyed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    bool common = (JavaTemps(), JavaObjects::equals(operation, "CreateWeldJoints") || JavaObjects::equals(operation, "CreateRevoluteJoints"));;
    

    JavaVar<GDGameLayer*> first = marker;;
    

                        for (JavaFin<GDGameLayer*> candidate : javaRange([&] { return javaIterable(javaRaw(bodies)); }))
                            {

                        if((JavaTemps(), candidate == first || candidate == marker || candidate->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), !(common
                        ?
                                GDJointConnector::contains(JavaTemps().keep(candidate->gdObject), JavaTemps().keep(javaHere(marker)->gdObject))
                                :

                            GDJointConnector::contains(JavaTemps().keep(javaHere(marker)->gdObject), JavaTemps().keep(candidate->gdObject)))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if(first == marker)
                        
                                    {
                                    first= candidate;
    
(JavaTemps(), GDInstruction::link(javaRaw(first), javaRaw(marker)));
    

                                    }
                                
                        else {
                            (JavaTemps(), this->joint= javaFresh(this->create(data, operation, javaRaw(marker), javaRaw(first), javaRaw(candidate), common)));
    

                        if(this->joint != 0)
                        
                                    {
                                    (JavaTemps(), GDInstruction::link(javaRaw(candidate), javaRaw(marker)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(data)->variables))->set(JavaTemps().keep(javaHere(marker)->gdObject), javaRaw(GDJointConnector::ID), javaRaw(this->joint)));
    

                                    }
                                
break;

                    

                        }
                            
}

}


                //@Throws(Exception.constructor)
            
    auto GDJointConnector::update(GDInstruction* data, std::string operation) -> bool{



        switch ((JavaTemps(), JavaString::switchIndex(operation, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"SetBreakingForce", "SetEnableMotor", "SetMotorEnabled", "SetMotorStrength", "SetMotorSpeed", "SetEnableAngleLimits", "SetClockwiseAngleLimit", "SetCounterClockwiseAngleLimit", "SetFrequency", "SetDampingRatio", "SetMaxDistance", "BreakJointIfNeeded"}; return labels; }))) {
            case 0 /* SetBreakingForce */: {(JavaTemps(), this->breakingForce= javaFresh(javaHere(data)->n(2)));
    
break;

                    
}
case 1 /* SetEnableMotor */:  case 2 /* SetMotorEnabled */: {(JavaTemps(), this->motor= javaFresh(GDPhysicsJoints::enabled(JavaTemps().keep(javaHere(data)->p(2)))));
    
break;

                    
}
case 3 /* SetMotorStrength */: {(JavaTemps(), this->torque= javaFresh(javaHere(data)->n(2)));
    
break;

                    
}
case 4 /* SetMotorSpeed */: {(JavaTemps(), this->speed= javaFresh(javaHere(data)->n(2)));
    
break;

                    
}
case 5 /* SetEnableAngleLimits */: {(JavaTemps(), this->limits= javaFresh(GDPhysicsJoints::enabled(JavaTemps().keep(javaHere(data)->p(2)))));
    
break;

                    
}
case 6 /* SetClockwiseAngleLimit */: {(JavaTemps(), this->upper= javaFresh(javaHere(data)->n(2)));
    
break;

                    
}
case 7 /* SetCounterClockwiseAngleLimit */: {(JavaTemps(), this->lower= javaFresh(javaHere(data)->n(2)));
    
break;

                    
}
case 8 /* SetFrequency */: {(JavaTemps(), this->frequency= javaFresh(javaHere(data)->n(2)));
    
break;

                    
}
case 9 /* SetDampingRatio */: {(JavaTemps(), this->damping= javaFresh(javaHere(data)->n(2)));
    
break;

                    
}
case 10 /* SetMaxDistance */: {(JavaTemps(), this->distance= javaFresh(javaHere(data)->n(2)));
    
break;

                    
}
case 11 /* BreakJointIfNeeded */: {
                        if((JavaTemps(), this->joint > 0 && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(data)->state))->physics()))->reactionForce(javaRaw(this->joint)))); return javaOrdered1 >= this->breakingForce; }()))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(data)->state))->physics()))->remove(javaRaw(this->joint)));
    
this->joint=  -1;
    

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


                //@Throws(Exception.constructor)
            
    auto GDJointConnector::execute(GDInstruction* data, std::string type, JavaArray<GDGameLayer*> picked, int32_t index) -> bool{

    std::string operation = (JavaTemps(), JavaString::substring(type, JavaTemps().keep(JavaString::lastIndexOf(type, "::") +2)));;
    

                        if((JavaTemps(), JavaString::startsWith(operation, "Create")))
                        
                                    {
                                    
    JavaFin<ArrayList<GDGameLayer*>*> bodies = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), javaHere(data)->collect(JavaTemps().keep(javaHere(data)->p(1)), javaRaw(bodies)));
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(data)->p(3))); return javaHere(data)->collect(std::move(javaOrdered1), JavaTemps().keep(javaHere(data)->selection)); }());
    

                        for (JavaFin<GDGameLayer*> marker : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(data)->selection)); }))
                            {
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(data)->state))->jointConnector(javaRaw(marker))))->connect(data, operation, javaRaw(marker), javaRaw(bodies)));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(data)->p(int32_t(0)))); return javaHere(data)->collect(std::move(javaOrdered1), JavaTemps().keep(javaHere(data)->selection)); }());
    

                        if(index >= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(index < javaHere(JavaTemps().keep(javaHere(data)->selection))->size() && javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(data)->state))->jointConnector(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(data)->selection))->get(index)))))->update(data, operation));

                                    }
                                

                        for (JavaFin<GDGameLayer*> marker : javaRange([&] { return javaIterable(picked); }))
                            {

                        if((JavaTemps(), marker != 
                                    nullptr
                                 && javaHere(JavaTemps().keep(javaHere(data)->selection))->contains(javaRaw(marker))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(data)->state))->jointConnector(javaRaw(marker))))->update(data, operation));;

                                    }
                                
}


                        for (JavaFin<GDGameLayer*> marker : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(data)->selection)); }))
                            {

                        if((JavaTemps(), !javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(data)->state))->jointConnector(javaRaw(marker))))->update(data, operation)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDJOINTCONNECTOR_CPP
