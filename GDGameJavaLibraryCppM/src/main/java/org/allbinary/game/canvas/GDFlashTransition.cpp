
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDFLASHTRANSITION_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDFLASHTRANSITION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDFlashTransition.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/Arrays.h>

      
#include <javax/microedition/lcdui/Graphics.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif
// The FlashTransitionPainter object paints in camera space even if its origin is off screen. 

GDFlashTransition::GDFlashTransition(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        decltype(GDFlashTransition::NONE) GDFlashTransition::NONE __attribute__((init_priority(1000))) = (JavaTemps(), JavaArray<GDFlashTransition*>(0));

GDFlashTransition::GDFlashTransition(GDInstructionState* clock, int32_t color, double seconds, std::string type, std::string direction, int32_t opacity) : GDFlashTransition(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(clock, color, seconds, type, direction, opacity));
        }
        
auto GDFlashTransition::javaConstruct(GDInstructionState* clock, int32_t color, double seconds, std::string type, std::string direction, int32_t opacity) -> void
            {
        (JavaTemps(), this->javaFields());
this->clock= clock;
    
(JavaTemps(), this->start= javaFresh(javaHere(clock)->sceneTime()));
    
(JavaTemps(), this->duration= javaFresh(Math::max(javaNumberCast<int64_t>(0), JavaTemps().keep(Math::round(seconds *1000)))));
    
this->color= color&0xffffff;
    
(JavaTemps(), this->opacity= javaFresh(opacity <= 0
                        ?
                                255
                                :

                            Math::min(255, opacity)));
    
(JavaTemps(), this->type= javaFresh(JavaString::isEmpty(type)
                        ?
                                "Flash"
                                :

                            type));
    
this->direction= direction;
    
}


    auto GDFlashTransition::ended() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->clock)->sceneTime() -this->start >= this->duration);
}


    auto GDFlashTransition::progress() -> double{

    int64_t elapsed = (JavaTemps(), Math::max(javaNumberCast<int64_t>(0), JavaTemps().keep(javaHere(this->clock)->sceneTime() -this->start)));;
    

    double t = (JavaTemps(), this->duration == 0
                        ?
                                1
                                :

                            Math::min(1.0, JavaTemps().keep(static_cast<double>(elapsed) /javaDivisor(javaRaw(this->duration)))));;
    

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->direction), "Backward")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 1 -t;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->direction), "Both")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::min(2 *t, 2 *(1 -t)));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return t;
}


    auto GDFlashTransition::paint(Graphics* graphics) -> void{

    double progress = (JavaTemps(), this->progress());;
    

                        if(progress <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t left = (JavaTemps(), javaHere(graphics)->getClipX());;
    

    int32_t top = (JavaTemps(), javaHere(graphics)->getClipY());;
    

    int32_t width = (JavaTemps(), javaHere(graphics)->getClipWidth());;
    

    int32_t height = (JavaTemps(), javaHere(graphics)->getClipHeight());;
    

                        if(width <= 0 || height <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t alpha = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "Flash")
                        ?
                                javaNumberCast<int32_t>(JavaTemps().keep(Math::round(progress *this->opacity)))
                                :

                            javaRaw(this->opacity));;
    

                        if(alpha == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t w = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "Horizontal")
                        ?
                                javaNumberCast<int32_t>(JavaTemps().keep(Math::round(progress *width)))
                                :

                            width);;
    

    int32_t h = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "Vertical")
                        ?
                                javaNumberCast<int32_t>(JavaTemps().keep(Math::round(progress *height)))
                                :

                            height);;
    

                        if(w == 0 || h == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    bool circle = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "Circular") && progress < 1);;
    

    int32_t radius = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(JavaTemps().keep((Math::hypot(width, height) *0.5 +1) *progress)))));;
    

                        if(alpha == 255)
                        
                                    {
                                    
    int32_t original = (JavaTemps(), javaHere(graphics)->getColor());;
    

        {
        
        auto finallyFunction_N67955 = [&]() {
            (JavaTemps(), javaHere(graphics)->setColor(original));
    

        };
        
        struct FinallyGuard_N67955 { decltype(finallyFunction_N67955)& function; bool active; ~FinallyGuard_N67955() noexcept(false) { if (active) function(); } } finallyGuard_N67955{finallyFunction_N67955, true};
        try {
        
        {
            (JavaTemps(), javaHere(graphics)->setColor((-16777216 /*0xff000000*/) | this->color));
    

                        if(circle)
                        
                                    {
                                    (JavaTemps(), javaHere(graphics)->fillArc(left +width /2 -radius, top +height /2 -radius, radius *2, radius *2, int32_t(0), 360));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(graphics)->fillRect(left, top, w, h));
    

                        }
                            

        }

        } catch (...) {
            finallyGuard_N67955.active = false;
            (JavaTemps(), finallyFunction_N67955());
            throw;
        }
        }




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), this->row.javaLength() < w))
                        
                                    {
                                    (JavaTemps(), this->row= javaFresh(JavaArray<int32_t>(w)));
    

                                    }
                                
(JavaTemps(), Arrays::fill(javaRaw(this->row), (alpha<<24) | this->color));
    



        
                        for (
    int32_t y = 0;y < h; y++)
        {

    int32_t inset = 0;;
    

                        if(circle)
                        
                                    {
                                    
    int32_t dy = y -height /2;;
    

                        if((JavaTemps(), Math::abs(dy) >= radius))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    int32_t half = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::sqrt(static_cast<double>(radius) *radius -static_cast<double>(dy) *dy))));;
    
(JavaTemps(), inset= Math::max(int32_t(0), width /2 -half));
    

                                    }
                                
(JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->row), int32_t(0), w, left +inset, top +y, w -2 *inset, 1, true));
    
}

}


    auto GDFlashTransition::javaFields() -> void{
(JavaTemps(), this->row= javaFresh(JavaArray<int32_t>(0)));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDFLASHTRANSITION_CPP
