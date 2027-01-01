
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDSCREENSHOT_CPP
        #define ORG_ALLBINARY_GAME_LAYOUT_GDSCREENSHOT_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layout/GDScreenshot.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/System.h"
        
#include <java/io/File.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layout/UnsupportedOperationException.h")
#include "org/allbinary/game/layout/UnsupportedOperationException.h"
#elif __has_include("UnsupportedOperationException.h")
#include "UnsupportedOperationException.h"
#endif
// Capture the game's published frame through the current rendering backend. 

GDScreenshot::GDScreenshot() : GDScreenshot(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDScreenshot::javaConstruct() -> void {
        }
        
GDScreenshot::GDScreenshot(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDScreenshot::backend_owner() -> JavaVar<GDScreenshot*>& { static JavaOnce<JavaVar<GDScreenshot*>> value; return value.get([](JavaVar<GDScreenshot*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDScreenshot>().get())); }); }
JavaVar<GDScreenshot*> GDScreenshot::backend = std::move(GDScreenshot::backend_owner());

    auto GDScreenshot::install(GDScreenshot* service) -> void{
GDScreenshot::backend= service;
    
}


    auto GDScreenshot::getInstance() -> GDScreenshot*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDScreenshot::backend;
}


    auto GDScreenshot::desktopPath() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep((JavaNew<File>(JavaTemps().keep(System.getProperty("user.home")), "Desktop").get())))->getPath());;
}


                //@Throws(Exception.constructor)
            
    auto GDScreenshot::save(std::string filename) -> void{
throw (JavaTemps(), UnsupportedOperationException("No screenshot backend installed"));
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDSCREENSHOT_CPP
