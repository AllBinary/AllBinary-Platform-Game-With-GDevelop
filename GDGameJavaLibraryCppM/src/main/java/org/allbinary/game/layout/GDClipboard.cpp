
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDCLIPBOARD_CPP
        #define ORG_ALLBINARY_GAME_LAYOUT_GDCLIPBOARD_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layout/GDClipboard.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // Host capability to edit text inputs with all keys of the keyboard and the clipboard. A host without it does nothing. 

GDClipboard::GDClipboard() : GDClipboard(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDClipboard::javaConstruct() -> void {
        }
        
GDClipboard::GDClipboard(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDClipboard::instance_owner() -> JavaVar<GDClipboard*>& { static JavaOnce<JavaVar<GDClipboard*>> value; return value.get([](JavaVar<GDClipboard*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDClipboard>().get())); }); }
JavaVar<GDClipboard*> GDClipboard::instance = std::move(GDClipboard::instance_owner());

    auto GDClipboard::getInstance() -> GDClipboard*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDClipboard::instance;
}


    auto GDClipboard::install(GDClipboard* clipboard) -> void{
GDClipboard::instance= clipboard;
    
}


    auto GDClipboard::watchPaste() -> void{
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDCLIPBOARD_CPP
