
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDEVENTFORCES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDEVENTFORCES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDEventForces.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/WeakHashMap.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/Motion.h"
// Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. 

GDEventForces::GDEventForces() : GDEventForces(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDEventForces::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDEventForces::GDEventForces(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDEventForces::Motion::Motion() : Motion(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDEventForces::Motion::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDEventForces::Motion::Motion(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDEventForces::Motion::javaFields() -> void{
this->impulseFrame=  -1;
    
}


    auto GDEventForces::setVelocity(GDGameLayer* layer, double x, double y) -> void{

    JavaFin<Motion*> motion = (JavaTemps(), javaFresh(JavaNew<Motion>().get()));;
    
(JavaTemps(), javaHere(motion)->vx= x);
    
(JavaTemps(), javaHere(motion)->vy= y);
    
(JavaTemps(), javaHere(this->motions)->put(JavaTemps().keep(javaHere(layer)->gdObject), javaRaw(motion)));
    
}


    auto GDEventForces::add(GDGameLayer* layer, double degrees, double speed) -> void{

                        if((JavaTemps(), !javaHere(this->motions)->containsKey(JavaTemps().keep(javaHere(layer)->gdObject))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->motions)->put(JavaTemps().keep(javaHere(layer)->gdObject), JavaTemps().keep(JavaNew<Motion>().get())));
    

                                    }
                                

    JavaFin<Motion*> motion = (JavaTemps(), javaFresh(javaHere(this->motions)->get(JavaTemps().keep(javaHere(layer)->gdObject))));;
    
(JavaTemps(), javaHere(motion)->vx += javaAdded(JavaTemps().keep(Math::cos(JavaTemps().keep(Math::toRadians(degrees))) *speed)));
    
(JavaTemps(), javaHere(motion)->vy += javaAdded(JavaTemps().keep(Math::sin(JavaTemps().keep(Math::toRadians(degrees))) *speed)));
    
}


    auto GDEventForces::speed(GDGameLayer* layer) -> double{

                        if((JavaTemps(), !javaHere(this->motions)->containsKey(JavaTemps().keep(javaHere(layer)->gdObject))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    JavaFin<Motion*> motion = (JavaTemps(), javaFresh(javaHere(this->motions)->get(JavaTemps().keep(javaHere(layer)->gdObject))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::hypot(JavaTemps().keep(javaHere(motion)->vx), JavaTemps().keep(javaHere(motion)->vy)));;
}


    auto GDEventForces::angle(GDGameLayer* layer) -> double{

                        if((JavaTemps(), !javaHere(this->motions)->containsKey(JavaTemps().keep(javaHere(layer)->gdObject))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->ForceAngle());;

                                    }
                                

    JavaFin<Motion*> motion = (JavaTemps(), javaFresh(javaHere(this->motions)->get(JavaTemps().keep(javaHere(layer)->gdObject))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaRemainder(JavaTemps().keep((360 +Math::toDegrees(JavaTemps().keep(Math::atan2(JavaTemps().keep(javaHere(motion)->vy), JavaTemps().keep(javaHere(motion)->vx)))))), 360));
}


    auto GDEventForces::reflectNormal(GDGameLayer* layer, double nx, double ny) -> void{

                        if((JavaTemps(), !javaHere(this->motions)->containsKey(JavaTemps().keep(javaHere(layer)->gdObject))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<Motion*> motion = (JavaTemps(), javaFresh(javaHere(this->motions)->get(JavaTemps().keep(javaHere(layer)->gdObject))));;
    

    double dot = (JavaTemps(), javaHere(motion)->vx *nx +javaHere(motion)->vy *ny);;
    

                        if(dot >= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), javaHere(motion)->vx -= 2 *dot *nx);
    
(JavaTemps(), javaHere(motion)->vy -= 2 *dot *ny);
    
(JavaTemps(), javaHere(motion)->xFraction= 0);
    
(JavaTemps(), javaHere(motion)->yFraction= 0);
    
}


    auto GDEventForces::reflect(GDGameLayer* layer, bool horizontal, int32_t sign) -> void{

                        if((JavaTemps(), !javaHere(this->motions)->containsKey(JavaTemps().keep(javaHere(layer)->gdObject))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<Motion*> motion = (JavaTemps(), javaFresh(javaHere(this->motions)->get(JavaTemps().keep(javaHere(layer)->gdObject))));;
    

                        if(horizontal)
                        
                                    {
                                    (JavaTemps(), javaHere(motion)->vx= javaFresh(sign *Math::abs(JavaTemps().keep(javaHere(motion)->vx))));
    
(JavaTemps(), javaHere(motion)->xFraction= 0);
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(motion)->vy= javaFresh(sign *Math::abs(JavaTemps().keep(javaHere(motion)->vy))));
    
(JavaTemps(), javaHere(motion)->yFraction= 0);
    

                        }
                            
}


    auto GDEventForces::stop(GDGameLayer* layer) -> void{
(JavaTemps(), javaHere(this->motions)->remove(JavaTemps().keep(javaHere(layer)->gdObject)));
    
(JavaTemps(), javaHere(layer)->StopForce());
    
}


                //@Throws(Exception.constructor)
            
    auto GDEventForces::impulse(GDGameLayer* layer, double degrees, double speed, int64_t elapsed) -> void{

                        if((JavaTemps(), elapsed <= 0 || javaHere(layer)->isDestroyed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), !javaHere(this->motions)->containsKey(JavaTemps().keep(javaHere(layer)->gdObject))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->motions)->put(JavaTemps().keep(javaHere(layer)->gdObject), JavaTemps().keep(JavaNew<Motion>().get())));
    

                                    }
                                

    JavaFin<Motion*> motion = (JavaTemps(), javaFresh(javaHere(this->motions)->get(JavaTemps().keep(javaHere(layer)->gdObject))));;
    

    double distance = speed *elapsed /1000.0;;
    
(JavaTemps(), this->advance(javaRaw(layer), javaRaw(motion), JavaTemps().keep(Math::cos(JavaTemps().keep(Math::toRadians(degrees))) *distance), JavaTemps().keep(Math::sin(JavaTemps().keep(Math::toRadians(degrees))) *distance), elapsed));
    
}


    auto GDEventForces::component(GDGameLayer* layer, bool horizontal, int64_t frame) -> double{

    JavaFin<Motion*> motion = (JavaTemps(), javaFresh(javaHere(this->motions)->get(JavaTemps().keep(javaHere(layer)->gdObject))));;
    

                        if(motion == 
                                    nullptr
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    double base = (JavaTemps(), horizontal
                        ?
                                javaRaw(javaHere(motion)->vx)
                                :

                            javaRaw(javaHere(motion)->vy));;
    

                        if((JavaTemps(), javaHere(motion)->impulseFrame != frame))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return base;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(base +(horizontal
                        ?
                                javaRaw(javaHere(motion)->frameX)
                                :

                            javaRaw(javaHere(motion)->frameY)));
}


    auto GDEventForces::impulseXY(GDGameLayer* layer, double vx, double vy, int64_t elapsed) -> void{
(JavaTemps(), this->moveBy(javaRaw(layer), vx *elapsed /1000.0, vy *elapsed /1000.0, elapsed));
    
}


    auto GDEventForces::impulseXY(GDGameLayer* layer, double vx, double vy, int64_t elapsed, int64_t frame) -> void{
(JavaTemps(), this->impulseXY(javaRaw(layer), vx, vy, elapsed));
    

    JavaFin<Motion*> motion = (JavaTemps(), javaFresh(javaHere(this->motions)->get(JavaTemps().keep(javaHere(layer)->gdObject))));;
    

                        if((JavaTemps(), javaHere(motion)->impulseFrame != frame))
                        
                                    {
                                    (JavaTemps(), javaHere(motion)->frameX= 0);
    
(JavaTemps(), javaHere(motion)->frameY= 0);
    
(JavaTemps(), javaHere(motion)->impulseFrame= frame);
    

                                    }
                                
(JavaTemps(), javaHere(motion)->frameX += javaAdded(vx));
    
(JavaTemps(), javaHere(motion)->frameY += javaAdded(vy));
    
}


    auto GDEventForces::moveBy(GDGameLayer* layer, double dx, double dy, int64_t elapsed) -> void{

                        if((JavaTemps(), !javaHere(this->motions)->containsKey(JavaTemps().keep(javaHere(layer)->gdObject))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->motions)->put(JavaTemps().keep(javaHere(layer)->gdObject), JavaTemps().keep(JavaNew<Motion>().get())));
    

                                    }
                                
(JavaTemps(), this->advance(javaRaw(layer), JavaTemps().keep(javaHere(this->motions)->get(JavaTemps().keep(javaHere(layer)->gdObject))), dx, dy, elapsed));
    
}


                //@Throws(Exception.constructor)
            
    auto GDEventForces::rotate(GDGameLayer* layer, double degrees) -> void{

                        if((JavaTemps(), !javaHere(this->motions)->containsKey(JavaTemps().keep(javaHere(layer)->gdObject))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->motions)->put(JavaTemps().keep(javaHere(layer)->gdObject), JavaTemps().keep(JavaNew<Motion>().get())));
    

                                    }
                                

    JavaFin<Motion*> motion = (JavaTemps(), javaFresh(javaHere(this->motions)->get(JavaTemps().keep(javaHere(layer)->gdObject))));;
    
(JavaTemps(), javaHere(motion)->angleFraction += javaAdded(degrees));
    

    int32_t turn = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(javaHere(motion)->angleFraction)))));;
    
(JavaTemps(), javaHere(motion)->angleFraction -= turn);
    

                        if(turn != 0)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setAngle(JavaTemps().keep(javaNumberCast<int16_t>(JavaTemps().keep((javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->Angle() +turn)))), javaRaw(layer)));
    

                                    }
                                
}


    auto GDEventForces::advance(GDGameLayer* layer, Motion* motion, double x, double y, int64_t elapsed) -> void{
(JavaTemps(), javaHere(motion)->xFraction += javaAdded(x));
    
(JavaTemps(), javaHere(motion)->yFraction += javaAdded(y));
    

    int32_t dx = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(javaHere(motion)->xFraction)))));;
    

    int32_t dy = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(javaHere(motion)->yFraction)))));;
    
(JavaTemps(), javaHere(motion)->xFraction -= dx);
    
(JavaTemps(), javaHere(motion)->yFraction -= dy);
    
(JavaTemps(), javaHere(layer)->setPosition(JavaTemps().keep(javaHere(layer)->getXP() +dx), JavaTemps().keep(javaHere(layer)->getYP() +dy), JavaTemps().keep(javaHere(layer)->getZP())));
    
(JavaTemps(), javaHere(layer)->updateGDObject(elapsed));
    
}


                //@Throws(Exception.constructor)
            
    auto GDEventForces::step(BasicArrayList* layers, int64_t elapsed) -> void{

                        if(elapsed <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(layers)->size()); i++)
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(layers)->get(i)))));;
    

                        if((JavaTemps(), !javaHere(this->motions)->containsKey(JavaTemps().keep(javaHere(layer)->gdObject)) || javaHere(layer)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaFin<Motion*> motion = (JavaTemps(), javaFresh(javaHere(this->motions)->get(JavaTemps().keep(javaHere(layer)->gdObject))));;
    
(JavaTemps(), this->advance(javaRaw(layer), javaRaw(motion), JavaTemps().keep(javaHere(motion)->vx *elapsed /1000.0), JavaTemps().keep(javaHere(motion)->vy *elapsed /1000.0), elapsed));
    
}

}


    auto GDEventForces::reset() -> void{
(JavaTemps(), javaHere(this->motions)->clear());
    
}


    auto GDEventForces::javaFields() -> void{
(JavaTemps(), this->motions= javaFresh(JavaNew<WeakHashMap<GDObject*, Motion*>>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDEVENTFORCES_CPP
