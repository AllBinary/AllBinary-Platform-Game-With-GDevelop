
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDTURRET_CPP
        #define ORG_ALLBINARY_GAME_LAYOUT_GDTURRET_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layout/GDTurret.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Math.h"
        
#include <org/allbinary/game/layer/GDGameLayer.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layout/GDObject.h")
#include "org/allbinary/game/layout/GDObject.h"
#elif __has_include("GDObject.h")
#include "GDObject.h"
#endif
// Per-instance aiming and post-event movement from the Turret behavior. 

GDTurret::GDTurret(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDTurret::GDTurret(std::string name, double minimum, double maximum, double speedMax, double acceleration, double deceleration, bool rotate) : GDTurret(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(name, minimum, maximum, speedMax, acceleration, deceleration, rotate));
        }
        
auto GDTurret::javaConstruct(std::string name, double minimum, double maximum, double speedMax, double acceleration, double deceleration, bool rotate) -> void
            {
this->name= name;
    
this->minimum= minimum;
    
this->maximum= maximum;
    
this->speedMax= speedMax;
    
this->acceleration= acceleration;
    
this->deceleration= deceleration;
    
this->rotate= rotate;
    
(JavaTemps(), this->angle_= javaFresh(this->limit((minimum +maximum) /2)));
    
this->origin= (minimum +maximum) /2 -180;
    
}


    auto GDTurret::degrees(double value) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(value -360 *Math::floor(value /360));
}


    auto GDTurret::limit(double value) -> double{

                        if(this->minimum == this->maximum)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDTurret::degrees(value));;

                                    }
                                

                        if(this->minimum < this->maximum)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::max(javaRaw(this->minimum), JavaTemps().keep(Math::min(javaRaw(this->maximum), value))));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDTurret::target(GDObject* anyType, double x, double y) -> double{

    double direction = (JavaTemps(), Math::toDegrees(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(y -javaHere(anyType)->Y())); return Math::atan2(std::move(javaOrdered1), JavaTemps().keep(x -javaHere(anyType)->X())); }())));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->origin +GDTurret::degrees(direction -this->origin));
}


    auto GDTurret::angle() -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->angle_;
}


    auto GDTurret::moving() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->moved;
}


    auto GDTurret::moveClockwise() -> void{
this->clockwise= true;
    
}


    auto GDTurret::moveCounterClockwise() -> void{
this->counterClockwise= true;
    
}


    auto GDTurret::moveToward(GDObject* anyType, double x, double y, double margin) -> void{

    double target = (JavaTemps(), this->target(anyType, x, y));;
    

                        if(this->minimum < this->maximum)
                        
                                    {
                                    
                        if(this->angle_ > target +margin)
                        
                                    {
                                    (JavaTemps(), this->moveCounterClockwise());
    

                                    }
                                

                        if(this->angle_ < target -margin)
                        
                                    {
                                    (JavaTemps(), this->moveClockwise());
    

                                    }
                                

                                    }
                                
                             else 
                        if(this->minimum == this->maximum)
                        
                                    {
                                    
                        if((JavaTemps(), GDTurret::degrees(180 +target -this->angle_) < 180 -margin))
                        
                                    {
                                    (JavaTemps(), this->moveCounterClockwise());
    

                                    }
                                

                        if((JavaTemps(), GDTurret::degrees(180 +this->angle_ -target) < 180 -margin))
                        
                                    {
                                    (JavaTemps(), this->moveClockwise());
    

                                    }
                                

                                    }
                                
}


    auto GDTurret::aimToward(GDGameLayer* layer, double x, double y) -> void{
(JavaTemps(), this->aim(layer, JavaTemps().keep(this->target(JavaTemps().keep(javaHere(layer)->gdObject), x, y))));
    
}


    auto GDTurret::aim(GDGameLayer* layer, double value) -> void{
(JavaTemps(), this->angle_= javaFresh(this->limit(value)));
    

                        if(this->rotate)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setAngle(javaNumberCast<int16_t>(javaRaw(this->angle_)), layer));
    

                                    }
                                
}


    auto GDTurret::step(GDGameLayer* layer, int64_t elapsedMillis) -> void{

    double seconds = elapsedMillis /1000.0;;
    

                        if(this->clockwise == this->counterClockwise)
                        
                                    {
                                    
                        if(this->speed > 0)
                        
                                    {
                                    (JavaTemps(), this->speed= javaFresh(Math::max(int32_t(0), this->speed -this->deceleration *seconds)));
    

                                    }
                                
                             else 
                        if(this->speed < 0)
                        
                                    {
                                    (JavaTemps(), this->speed= javaFresh(Math::min(int32_t(0), this->speed +this->deceleration *seconds)));
    

                                    }
                                

                                    }
                                
                        else {
                            (JavaTemps(), this->speed += (this->clockwise
                        ?
                                javaRaw(this->acceleration)
                                :

                             -this->acceleration) *seconds);
    
(JavaTemps(), this->speed= javaFresh(Math::max( -this->speedMax, JavaTemps().keep(Math::min(javaRaw(this->speedMax), javaRaw(this->speed))))));
    

                        }
                            
(JavaTemps(), this->aim(layer, this->angle_ +this->speed *seconds));
    
this->moved= this->speed != 0;
    
this->clockwise= false;
    
this->counterClockwise= false;
    
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDTURRET_CPP
