
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDTEXTINPUTFOCUS_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDTEXTINPUTFOCUS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDTextInputFocus.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/game/layer/GDGameLayer.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // Host capability to choose the text input that gets the keys. A host without it only marks the input as focused. 

GDTextInputFocus::GDTextInputFocus() : GDTextInputFocus(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDTextInputFocus::javaConstruct() -> void {
        }
        
GDTextInputFocus::GDTextInputFocus(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDTextInputFocus::service_owner() -> JavaVar<GDTextInputFocus*>& { static JavaOnce<JavaVar<GDTextInputFocus*>> value; return value.get([](JavaVar<GDTextInputFocus*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDTextInputFocus>().get())); }); }
JavaVar<GDTextInputFocus*> GDTextInputFocus::service = std::move(GDTextInputFocus::service_owner());

    auto GDTextInputFocus::install(GDTextInputFocus* service) -> void{
GDTextInputFocus::service= service;
    
}


    auto GDTextInputFocus::getInstance() -> GDTextInputFocus*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDTextInputFocus::service;
}


    auto GDTextInputFocus::focus(GDGameLayer* layer) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->getDimensionalBehavior()))->getAnimationBehavior()))->setFocus(true));
    
}


    auto GDTextInputFocus::click(GDGameLayer* layer, bool inside) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->getDimensionalBehavior()))->getAnimationBehavior()))->setFocus(inside));
    
}


    auto GDTextInputFocus::submissions(GDGameLayer* layer) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}


    auto GDTextInputFocus::press(GDGameLayer* layer, int32_t x) -> void{
}


    auto GDTextInputFocus::key(int32_t key, char character, bool isShift, bool isControl) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDTextInputFocus::copy(bool isCut) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "";
}


    auto GDTextInputFocus::paste(std::string text) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDTEXTINPUTFOCUS_CPP
