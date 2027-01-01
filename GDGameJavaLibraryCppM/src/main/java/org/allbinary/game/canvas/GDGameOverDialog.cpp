
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEOVERDIALOG_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEOVERDIALOG_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDGameOverDialog.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Math.h"
        
#include <javax/microedition/lcdui/Font.h>

      
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSettingsDialog.h")
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#elif __has_include("GDSettingsDialog.h")
#include "GDSettingsDialog.h"
#endif
// Score and retry controls for the GameOverDialog extension. 

GDGameOverDialog::GDGameOverDialog(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDGameOverDialog::EMPTY_owner() -> JavaVar<GDGameOverDialog*>& { static JavaOnce<JavaVar<GDGameOverDialog*>> value; return value.get([](JavaVar<GDGameOverDialog*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDGameOverDialog>(javaOrdered(""),javaOrdered( ""),javaOrdered( ""),javaOrdered( int32_t(0)), JavaTemps().keep((JavaArray<int32_t>(0)))).get())); }); }
/*final*/JavaFin<GDGameOverDialog*> GDGameOverDialog::EMPTY = std::move(GDGameOverDialog::EMPTY_owner());

GDGameOverDialog::GDGameOverDialog(std::string header, std::string highScore, std::string retry, int32_t maximum, JavaArray<int32_t> bounds) : GDGameOverDialog(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(header, highScore, retry, maximum, bounds));
        }
        
auto GDGameOverDialog::javaConstruct(std::string header, std::string highScore, std::string retry, int32_t maximum, JavaArray<int32_t> bounds) -> void
            {
        (JavaTemps(), this->javaFields());
this->header= header;
    
this->highScore= highScore;
    
this->retry= retry;
    
this->maximum= maximum;
    
this->bounds= bounds;
    
}


    auto GDGameOverDialog::reset() -> void{
this->ready= false;
    
}


    auto GDGameOverDialog::setScore(int32_t score) -> void{
(JavaTemps(), this->scoreLabel= javaFresh(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf("You got ") +JavaString::valueOf(score))) +JavaString::valueOf(" points!")));
    
(JavaTemps(), this->challenge= javaFresh(score < this->maximum
                        ?
                                JavaString::valueOf(JavaTemps().keep(JavaString::valueOf("Can you get ") +JavaString::valueOf(javaRaw(this->maximum)))) +JavaString::valueOf(" points?")
                                :

                            javaRaw(this->highScore)));
    
this->ready= true;
    
}


    auto GDGameOverDialog::retryClicked(GDInstructionState* state, GDGameLayer* layer) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->ready && javaHere(layer)->isVisible() && javaHere(state)->titleHit(layer, javaRaw(this->bounds)) == 0);
}


    auto GDGameOverDialog::paint(Graphics* graphics, int32_t x, int32_t y, int32_t width, int32_t height) -> void{

                        if((JavaTemps(), !this->ready || width <= 0 || height <= 0 || this->bounds[0] <= 0 || this->bounds[1] <= 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<Font*> font = (JavaTemps(), javaFresh(javaHere(graphics)->getFont()));;
    

    int32_t color = (JavaTemps(), javaHere(graphics)->getColor());;
    

        {
        
        auto finallyFunction_N66945 = [&]() {
            (JavaTemps(), javaHere(graphics)->setFont(javaRaw(font)));
    
(JavaTemps(), javaHere(graphics)->setColor(color));
    

        };
        
        struct FinallyGuard_N66945 { decltype(finallyFunction_N66945)& function; bool active; ~FinallyGuard_N66945() noexcept(false) { if (active) function(); } } finallyGuard_N66945{finallyFunction_N66945, true};
        try {
        
        {
            
    int32_t center = x +width /2;;
    
(JavaTemps(), GDSettingsDialog::box(graphics, x, y, width, height, 0x20213b));
    
(JavaTemps(), javaHere(graphics)->setFont(JavaTemps().keep(Font::getFont(javaRaw(Font::FACE_SYSTEM), javaRaw(Font::STYLE_BOLD), JavaTemps().keep(Math::max(12, height /11))))));
    
(JavaTemps(), GDSettingsDialog::center(graphics, javaRaw(this->header), center, y +height /4));
    
(JavaTemps(), javaHere(graphics)->setFont(JavaTemps().keep(Font::getFont(javaRaw(Font::FACE_SYSTEM), javaRaw(Font::STYLE_PLAIN), JavaTemps().keep(Math::max(10, height /16))))));
    
(JavaTemps(), GDSettingsDialog::center(graphics, javaRaw(this->scoreLabel), center, y +height *2 /5));
    
(JavaTemps(), GDSettingsDialog::center(graphics, javaRaw(this->challenge), center, y +height *3 /5));
    

    int32_t left = (JavaTemps(), x +this->bounds[2] *width /javaDivisor(JavaTemps().keep(this->bounds[0])));;
    

    int32_t top = (JavaTemps(), y +this->bounds[3] *height /javaDivisor(JavaTemps().keep(this->bounds[1])));;
    

    int32_t w = (JavaTemps(), this->bounds[4] *width /javaDivisor(JavaTemps().keep(this->bounds[0])));;
    

    int32_t h = (JavaTemps(), this->bounds[5] *height /javaDivisor(JavaTemps().keep(this->bounds[1])));;
    
(JavaTemps(), GDSettingsDialog::box(graphics, left, top, w, h, 0x783ac2));
    
(JavaTemps(), GDSettingsDialog::center(graphics, javaRaw(this->retry), left +w /2, top +h /2));
    

        }

        } catch (...) {
            finallyGuard_N66945.active = false;
            (JavaTemps(), finallyFunction_N66945());
            throw;
        }
        }

}


    auto GDGameOverDialog::javaFields() -> void{
this->scoreLabel= "";
    
this->challenge= "";
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMEOVERDIALOG_CPP
