
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDWINDOW_CPP
        #define ORG_ALLBINARY_GAME_LAYOUT_GDWINDOW_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layout/GDWindow.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // Host capability to ask before the window of the program closes. A host without it closes at once. 

GDWindow::GDWindow() : GDWindow(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDWindow::javaConstruct() -> void {
        }
        
GDWindow::GDWindow(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDWindow::instance_owner() -> JavaVar<GDWindow*>& { static JavaOnce<JavaVar<GDWindow*>> value; return value.get([](JavaVar<GDWindow*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDWindow>().get())); }); }
JavaVar<GDWindow*> GDWindow::instance = std::move(GDWindow::instance_owner());

    auto GDWindow::getInstance() -> GDWindow*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDWindow::instance;
}


    auto GDWindow::install(GDWindow* window) -> void{
GDWindow::instance= window;
    
}


    auto GDWindow::watchClose() -> void{
}


    auto GDWindow::close() -> void{
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDWINDOW_CPP
