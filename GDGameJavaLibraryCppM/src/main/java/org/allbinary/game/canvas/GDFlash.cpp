
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDFLASH_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDFLASH_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDFlash.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Boolean.h"
        
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/graphics/color/BasicColor.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif
// One running flash per behavior and object, advanced in layer time. 

GDFlash::GDFlash(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDFlash::GDFlash(std::string kind, double period) : GDFlash(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(kind, period));
        }
        
auto GDFlash::javaConstruct(std::string kind, double period) -> void
            {
        (JavaTemps(), this->javaFields());
this->kind= kind;
    
this->halfPeriod= period;
    
}


    auto GDFlash::running() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->running_;
}


    auto GDFlash::period() -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->halfPeriod;
}


    auto GDFlash::period(double seconds) -> void{
(JavaTemps(), this->halfPeriod= javaFresh(Math::max(0.001, seconds)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDFlash::start(GDGameLayer* layer, GDInstructionState* state, double seconds, BasicColor* tint, double target, std::string effect) -> void{

                        if((JavaTemps(), this->running_ && !JavaObjects::equals(javaRaw(this->effect), effect)))
                        
                                    {
                                    (JavaTemps(), this->stop(layer, state));
    

                                    }
                                

                        if(!this->running_)
                        
                                    {
                                    (JavaTemps(), this->color= javaFresh(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->basicColor));
    
(JavaTemps(), this->opacity= javaFresh(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->opacity));
    
(JavaTemps(), this->original= javaFresh(JavaObjects::equals(javaRaw(this->kind), "FlashEffect")
                        ?
                                Boolean::parseBoolean(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(state)->effects(layer)))->getOrDefault(effect, "false")))
                                :

                            javaHere(layer)->isVisible()));
    
this->running_= true;
    
this->elapsed= 0;
    

                                    }
                                
this->tint= tint;
    
this->effect= effect;
    
(JavaTemps(), this->target= javaFresh(Math::max(int32_t(0), JavaTemps().keep(Math::min(255, target)))));
    
(JavaTemps(), this->duration= javaFresh(seconds > 0
                        ?
                                this->elapsed +Math::max(javaNumberCast<int64_t>(1), JavaTemps().keep(Math::round(seconds *1000)))
                                :

                            0));
    
(JavaTemps(), this->step(layer, state, int32_t(0)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDFlash::stop(GDGameLayer* layer, GDInstructionState* state) -> void{

                        if(this->running_)
                        
                                    {
                                    this->running_= false;
    
(JavaTemps(), this->apply(layer, state, false, int32_t(0)));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDFlash::step(GDGameLayer* layer, GDInstructionState* state, int64_t delta) -> void{

                        if(!this->running_)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->elapsed += delta;
    

                        if(this->duration > 0 && this->elapsed >= this->duration)
                        
                                    {
                                    (JavaTemps(), this->stop(layer, state));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    double phase = (JavaTemps(), javaRemainder(JavaTemps().keep(this->elapsed /javaDivisor(JavaTemps().keep(Math::max(1.0, 1000 *this->halfPeriod)))), 2));;
    

    double t = phase <= 1
                        ?
                                phase
                                :

                            2 -phase;;
    

    double ease = t < 0.5
                        ?
                                4 *t *t *t
                                :

                            1 -4 *(1 -t) *(1 -t) *(1 -t);;
    
(JavaTemps(), this->apply(layer, state, phase < 1, ease));
    
}


                //@Throws(Exception.constructor)
            
    auto GDFlash::apply(GDGameLayer* layer, GDInstructionState* state, bool on, double ease) -> void{



        switch ((JavaTemps(), JavaString::switchIndex(javaRaw(this->kind), []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"Flash", "FlashColor", "FlashOpacity", "FlashEffect"}; return labels; }))) {
            case 0 /* Flash */: {(JavaTemps(), javaHere(layer)->setVisible(on != this->original));
    
break;

                    
}
case 1 /* FlashColor */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->basicColor= javaFresh(on
                        ?
                                javaRaw(this->tint)
                                :

                            javaRaw(this->color)));
    
(JavaTemps(), javaHere(layer)->setBasicColor(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->basicColor)));
    
break;

                    
}
case 2 /* FlashOpacity */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->opacity= static_cast<float>((this->opacity +(this->target -this->opacity) *ease)));
    
(JavaTemps(), javaHere(layer)->updateGDObject(int32_t(0)));
    
break;

                    
}
case 3 /* FlashEffect */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(state)->effects(layer)))->put(javaRaw(this->effect), JavaTemps().keep(Boolean::toString(on != this->original))));
    
break;

                    
}

        }       
        
    
}


    auto GDFlash::javaFields() -> void{
this->effect= "";
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDFLASH_CPP
