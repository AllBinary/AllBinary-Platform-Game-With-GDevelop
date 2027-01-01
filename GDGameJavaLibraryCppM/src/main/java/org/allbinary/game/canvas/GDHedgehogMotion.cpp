
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDHEDGEHOGMOTION_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDHEDGEHOGMOTION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDHedgehogMotion.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Double.h"
        
#include <java/util/ArrayList.h>

      
#include <java/util/IdentityHashMap.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/Body.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif
//#include "org/allbinary/game/canvas/Profile.h"
// Fixed-step ground and air motion on a Tiled polygon profile. 

GDHedgehogMotion::GDHedgehogMotion() : GDHedgehogMotion(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDHedgehogMotion::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDHedgehogMotion::GDHedgehogMotion(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDHedgehogMotion::Body::Body(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDHedgehogMotion::Body::Body(GDGameLayer* layer) : Body(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(layer));
        }
        
auto GDHedgehogMotion::Body::javaConstruct(GDGameLayer* layer) -> void
            {
(JavaTemps(), this->x= javaFresh(javaHere(layer)->getXP()));
    
(JavaTemps(), this->y= javaFresh(javaHere(layer)->getYP()));
    
}


GDHedgehogMotion::Profile::Profile(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDHedgehogMotion::Profile::Profile(std::string encoded) : Profile(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(encoded));
        }
        
auto GDHedgehogMotion::Profile::javaConstruct(std::string encoded) -> void
            {
        (JavaTemps(), this->javaFields());

    int32_t index = 0;;
    

        while((JavaTemps(), index < JavaString::length(encoded)))
        {

    JavaArray<int32_t> edge = (JavaTemps(), JavaArray<int32_t>(4));;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < edge.javaLength()); i++)
        {

    int32_t end = (JavaTemps(), JavaString::indexOf(encoded, ',', index));;
    
(JavaTemps(), edge[i]= javaFresh(Integer.parseInt(JavaTemps().keep(JavaString::substring(encoded, index, end)))));
    
index= end +1;
    
}

(JavaTemps(), javaHere(this->edges)->add(edge));
    
}

}


    auto GDHedgehogMotion::Profile::support(double x, double bottom, double above, double below) -> double{

    double nearest = Double.POSITIVE_INFINITY;;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(this->edges)->size()); i++)
        {

    JavaArray<int32_t> edge = (JavaTemps(), javaHere(this->edges)->get(i));;
    

                        if((JavaTemps(), x < edge[0] || x >= edge[2]))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    double y = (JavaTemps(), edge[1] +(x -edge[0]) *(edge[3] -edge[1]) /javaDivisor(JavaTemps().keep((edge[2] -edge[0]))));;
    

                        if(bottom -above <= y && y <= bottom +below)
                        
                                    {
                                    (JavaTemps(), nearest= Math::min(nearest, y));
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return nearest;
}


    auto GDHedgehogMotion::Profile::javaFields() -> void{
(JavaTemps(), this->edges= javaFresh(JavaNew<ArrayList<JavaArray<int32_t>>>().get()));
    
}


    auto GDHedgehogMotion::body(GDGameLayer* layer) -> Body*{

                        if((JavaTemps(), !javaHere(this->bodies)->containsKey(layer)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->bodies)->put(layer, JavaTemps().keep(JavaNew<Body>(layer).get())));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->bodies)->get(layer));;
}


    auto GDHedgehogMotion::reset() -> void{
(JavaTemps(), javaHere(this->bodies)->clear());
    
}


    auto GDHedgehogMotion::control(GDGameLayer* layer, std::string control) -> void{

    JavaFin<Body*> body = (JavaTemps(), javaFresh(this->body(layer)));;
    

                        if((JavaTemps(), JavaObjects::equals("Left", control)))
                        
                                    {
                                    (JavaTemps(), body->left= true);
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("Right", control)))
                        
                                    {
                                    (JavaTemps(), body->right= true);
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("Jump", control)))
                        
                                    {
                                    (JavaTemps(), body->jump= true);
    

                                    }
                                
}


    auto GDHedgehogMotion::approach(double value, double target, double change) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(value < target
                        ?
                                Math::min(target, value +change)
                                :

                            Math::max(target, value -change));;
}


                //@Throws(Exception.constructor)
            
    auto GDHedgehogMotion::step(GDGameLayer* layer, GDInstructionState* state, Profile* profile, int64_t milliseconds, std::string name, bool controls, double gravity, double jump, double maxSpeed, double fallLimit, double acceleration, double airAcceleration, double friction, double braking, double jumpReducer, double originToFoot, double sensor) -> void{

    JavaFin<Body*> body = (JavaTemps(), javaFresh(this->body(layer)));;
    

    JavaFin<GDObject*> anyType = (JavaTemps(), javaFresh(javaHere(layer)->gdObject));;
    

    double foot = (JavaTemps(), anyType->height);;
    

                        if(controls)
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto javaBefore = body->left; auto&& javaValue = javaOrdered(JavaTemps().keep(javaHere(state)->held("Left"))); (JavaTemps(), body->left = javaBefore); return body->left |= javaValue; }());
    
(JavaTemps(), [&]() -> decltype(auto) { auto javaBefore = body->right; auto&& javaValue = javaOrdered(JavaTemps().keep(javaHere(state)->held("Right"))); (JavaTemps(), body->right = javaBefore); return body->right |= javaValue; }());
    
(JavaTemps(), [&]() -> decltype(auto) { auto javaBefore = body->jump; auto&& javaValue = javaOrdered(JavaTemps().keep(javaHere(state)->held("Space"))); (JavaTemps(), body->jump = javaBefore); return body->jump |= javaValue; }());
    

                                    }
                                

                        if((JavaTemps(), Math::round(JavaTemps().keep(body->x)) != javaHere(layer)->getXP() || Math::round(JavaTemps().keep(body->y)) != javaHere(layer)->getYP()))
                        
                                    {
                                    (JavaTemps(), body->x= javaFresh(javaHere(layer)->getXP()));
    
(JavaTemps(), body->y= javaFresh(javaHere(layer)->getYP()));
    
(JavaTemps(), body->grounded= false);
    

                                    }
                                

                        if((JavaTemps(), !body->placed))
                        
                                    {
                                    (JavaTemps(), body->y -= foot -originToFoot);
    
(JavaTemps(), body->placed= true);
    

                                    }
                                

    int32_t direction = (JavaTemps(), (body->right
                        ?
                                1
                                :

                            0) -(body->left
                        ?
                                1
                                :

                            0));;
    

                        if((JavaTemps(), !body->jump && body->previousJump && body->vy <  -jump *jumpReducer))
                        
                                    {
                                    (JavaTemps(), body->vy=  -jump *jumpReducer);
    

                                    }
                                

    int32_t steps = (JavaTemps(), Math::max(1, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(JavaTemps().keep(Math::min(100, milliseconds) /8.0)))))));;
    

    double dt = (JavaTemps(), Math::min(100, milliseconds) *0.001 /javaDivisor(steps));;
    



        
                        for (
    int32_t i = 0;i < steps; i++)
        {

    double bottom = (JavaTemps(), body->y +foot);;
    

    double rate = (JavaTemps(), body->grounded
                        ?
                                (direction == 0
                        ?
                                friction
                                :

                            (body->vx *direction < 0
                        ?
                                braking
                                :

                            acceleration))
                                :

                            airAcceleration);;
    

                        if((JavaTemps(), direction != 0 || body->grounded))
                        
                                    {
                                    (JavaTemps(), body->vx= javaFresh(GDHedgehogMotion::approach(JavaTemps().keep(body->vx), direction *maxSpeed, rate *dt)));
    

                                    }
                                

                        if((JavaTemps(), body->grounded && body->jump && !body->previousJump))
                        
                                    {
                                    (JavaTemps(), body->vy=  -jump);
    
(JavaTemps(), body->grounded= false);
    

                                    }
                                

    double dx = (JavaTemps(), body->vx *dt);;
    
(JavaTemps(), body->x += javaAdded(dx));
    
(JavaTemps(), body->vy= javaFresh(Math::min(fallLimit, JavaTemps().keep(body->vy +gravity *dt))));
    

    double dy = (JavaTemps(), body->vy *dt);;
    

    double snap = (JavaTemps(), body->grounded
                        ?
                                Math::max(3, JavaTemps().keep(Math::abs(dx) +1))
                                :

                            1);;
    

    double surface = (JavaTemps(), javaHere(profile)->support(JavaTemps().keep(body->x +sensor), bottom, snap, JavaTemps().keep(Math::max(snap, dy))));;
    

                        if((JavaTemps(), body->vy >= 0 && Double.isFinite(surface)))
                        
                                    {
                                    (JavaTemps(), body->y= surface -foot);
    
(JavaTemps(), body->vy= 0);
    
(JavaTemps(), body->grounded= true);
    

                                    }
                                
                        else {
                            (JavaTemps(), body->grounded= false);
    
(JavaTemps(), body->y += javaAdded(dy));
    

                        }
                            
}

(JavaTemps(), anyType->setX(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(body->x)))))));
    
(JavaTemps(), anyType->setY(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(body->y)))))));
    
(JavaTemps(), javaHere(layer)->updatePosition());
    

    std::string prefix = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(JavaString::valueOf("__behavior.") +JavaString::valueOf(name))) +JavaString::valueOf("."));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(state)->variables))->set(javaRaw(anyType), JavaTemps().keep(JavaString::valueOf(prefix) +JavaString::valueOf("GroundSpeed")), JavaTemps().keep(body->vx)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(state)->variables))->set(javaRaw(anyType), JavaTemps().keep(JavaString::valueOf(prefix) +JavaString::valueOf("SpeedX")), JavaTemps().keep(body->vx)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(state)->variables))->set(javaRaw(anyType), JavaTemps().keep(JavaString::valueOf(prefix) +JavaString::valueOf("SpeedY")), JavaTemps().keep(body->vy)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(state)->variables))->set(javaRaw(anyType), JavaTemps().keep(JavaString::valueOf(prefix) +JavaString::valueOf("IsOnFloor")), JavaTemps().keep(body->grounded)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(state)->variables))->set(javaRaw(anyType), JavaTemps().keep(JavaString::valueOf(prefix) +JavaString::valueOf("IsJumping")), JavaTemps().keep(!body->grounded && body->vy < 0)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(state)->variables))->set(javaRaw(anyType), JavaTemps().keep(JavaString::valueOf(prefix) +JavaString::valueOf("IsLeftKeyPressed")), JavaTemps().keep(body->left)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(state)->variables))->set(javaRaw(anyType), JavaTemps().keep(JavaString::valueOf(prefix) +JavaString::valueOf("IsRightKeyPressed")), JavaTemps().keep(body->right)));
    
(JavaTemps(), body->previousJump= javaFresh(body->jump));
    
(JavaTemps(), body->left= false);
    
(JavaTemps(), body->right= false);
    
(JavaTemps(), body->jump= false);
    
}


    auto GDHedgehogMotion::javaFields() -> void{
(JavaTemps(), this->bodies= javaFresh(JavaNew<IdentityHashMap<GDGameLayer*, Body*>>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDHEDGEHOGMOTION_CPP
