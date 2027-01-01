
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDPREVIEW_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDPREVIEW_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDPreview.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // Host capability to preview the game of a GDevelop JSON file. A host without it does nothing. 

GDPreview::GDPreview() : GDPreview(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDPreview::javaConstruct() -> void {
        }
        
GDPreview::GDPreview(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDPreview::service_owner() -> JavaVar<GDPreview*>& { static JavaOnce<JavaVar<GDPreview*>> value; return value.get([](JavaVar<GDPreview*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDPreview>().get())); }); }
JavaVar<GDPreview*> GDPreview::service = std::move(GDPreview::service_owner());

    auto GDPreview::install(GDPreview* service) -> void{
GDPreview::service= service;
    
}


    auto GDPreview::getInstance() -> GDPreview*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDPreview::service;
}


    auto GDPreview::load(std::string path) -> void{
}


    auto GDPreview::show() -> void{
}


    auto GDPreview::show(std::string path, std::string text) -> void{
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDPREVIEW_CPP
