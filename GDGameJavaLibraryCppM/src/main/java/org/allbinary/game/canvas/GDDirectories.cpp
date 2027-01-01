
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDDIRECTORIES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDDIRECTORIES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDDirectories.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/logic/io/file/FileSystem.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // Host capability for the synchronous, single-directory GDevelop action. 

GDDirectories::GDDirectories() : GDDirectories(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDDirectories::javaConstruct() -> void {
        }
        
GDDirectories::GDDirectories(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDDirectories::service_owner() -> JavaVar<GDDirectories*>& { static JavaOnce<JavaVar<GDDirectories*>> value; return value.get([](JavaVar<GDDirectories*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDDirectories>().get())); }); }
JavaVar<GDDirectories*> GDDirectories::service = std::move(GDDirectories::service_owner());

    auto GDDirectories::install(GDDirectories* service) -> void{
GDDirectories::service= service;
    
}


    auto GDDirectories::getInstance() -> GDDirectories*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDDirectories::service;
}


    auto GDDirectories::desktopPath() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(FileSystem::DesktopPath());;
}


    auto GDDirectories::documentsPath() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "";
}


    auto GDDirectories::makeDirectory(std::string path) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDDIRECTORIES_CPP
