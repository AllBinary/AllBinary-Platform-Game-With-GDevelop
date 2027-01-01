
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDPROJECTEDITOR_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDPROJECTEDITOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDProjectEditor.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <javax/microedition/lcdui/Graphics.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // Host capability to edit the JSON of GDevelop projects. A host without it does nothing. 

GDProjectEditor::GDProjectEditor() : GDProjectEditor(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDProjectEditor::javaConstruct() -> void {
        }
        
GDProjectEditor::GDProjectEditor(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDProjectEditor::service_owner() -> JavaVar<GDProjectEditor*>& { static JavaOnce<JavaVar<GDProjectEditor*>> value; return value.get([](JavaVar<GDProjectEditor*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDProjectEditor>().get())); }); }
JavaVar<GDProjectEditor*> GDProjectEditor::service = std::move(GDProjectEditor::service_owner());

    auto GDProjectEditor::install(GDProjectEditor* service) -> void{
GDProjectEditor::service= service;
    
}


    auto GDProjectEditor::getInstance() -> GDProjectEditor*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDProjectEditor::service;
}


    auto GDProjectEditor::run(std::string command, std::string argument) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "";
}


    auto GDProjectEditor::text(std::string part, int32_t row, std::string key) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "";
}


    auto GDProjectEditor::number(std::string part, int32_t row, std::string key) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}


    auto GDProjectEditor::mayClose() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDProjectEditor::paintPart(Graphics* graphics, std::string part, int32_t x, int32_t y, int32_t width, int32_t height) -> void{
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDPROJECTEDITOR_CPP
