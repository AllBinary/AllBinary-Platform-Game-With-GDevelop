
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_INIT_GDSWTWINDOW_CPP
        #define ORG_ALLBINARY_GAME_INIT_GDSWTWINDOW_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/init/GDSwtWindow.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Runnable.h"
        
#include <org/allbinary/game/canvas/GDProjectEditor.h>

      
#include <org/allbinary/game/layout/GDWindow.h>

      
#include <org/eclipse/swt/EclipseSWT.h>

      
#include <org/eclipse/swt/widgets/EclipseDisplay.h>

      
#include <org/eclipse/swt/widgets/EclipseEvent.h>

      
#include <org/eclipse/swt/widgets/EclipseListener.h>

      
#include <org/eclipse/swt/widgets/EclipseShell.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDSwtWindow::GDSwtWindow() : GDSwtWindow(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDSwtWindow::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<GDWindow>{this});
        }
        
GDSwtWindow::GDSwtWindow(JavaBlank javaBlank) : GDWindow(javaBlank) {
            (void) javaBlank;
        }

        
    auto GDSwtWindow::watchClose() -> void{

    JavaFin<EclipseDisplay*> display = (JavaTemps(), javaFresh(EclipseDisplay::getDefault()));;
    

                        if((JavaTemps(), javaHere(display)->isDisposed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), javaHere(display)->asyncExec(JavaTemps().keep([&]() {
    static thread_local GDSwtWindow* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    static thread_local EclipseDisplay* anonymous0_display{};
    anonymous0_display = display;
    class Anonymous0 : public Runnable {
    public:
    using Runnable::Runnable;
    JavaFin<GDSwtWindow*> outer = anonymousOuter0;
    JavaVar<EclipseDisplay*> display = std::move(anonymous0_display);

    public: void run(){
(JavaTemps(), outer->watch(javaRaw(display)));
    
}

    };
    return JavaNew<Anonymous0>().get();
}())));
    
}


    auto GDSwtWindow::watch(EclipseDisplay* display) -> void{

                        if((JavaTemps(), this->isWatching || javaHere(display)->isDisposed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->isWatching= true;
    
(JavaTemps(), javaHere(display)->addFilter(javaRaw(EclipseSWT::Close), JavaTemps().keep([&]() {
    static thread_local GDSwtWindow* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public EclipseListener {
    public:
    using EclipseListener::EclipseListener;
    JavaFin<GDSwtWindow*> outer = anonymousOuter0;

    public: void handleEvent(EclipseEvent* event){

                        if((JavaTemps(), !((dynamic_cast<const EclipseShell*>(JavaTemps().keep(javaHere(event)->widget)) != nullptr))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<EclipseShell*> shell = (JavaTemps(), javaFresh(javaCast<EclipseShell*>(JavaTemps().keep(javaHere(event)->widget))));;
    

                        if((JavaTemps(), shell->getParent() != 
                                    nullptr
                                 || javaHere(JavaTemps().keep(GDProjectEditor::getInstance()))->mayClose()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), javaHere(event)->doit= false);
    
(JavaTemps(), javaHere(event)->type= EclipseSWT::None);
    

                        if((JavaTemps(), shell->getMinimized()))
                        
                                    {
                                    (JavaTemps(), shell->setMinimized(false));
    

                                    }
                                
(JavaTemps(), shell->setActive());
    
}

    };
    return JavaNew<Anonymous0>().get();
}())));
    
}


    auto GDSwtWindow::close() -> void{

    JavaFin<EclipseDisplay*> display = (JavaTemps(), javaFresh(EclipseDisplay::getDefault()));;
    

                        if((JavaTemps(), javaHere(display)->isDisposed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), javaHere(display)->asyncExec(JavaTemps().keep([&]() {
    static thread_local GDSwtWindow* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    static thread_local EclipseDisplay* anonymous0_display{};
    anonymous0_display = display;
    class Anonymous0 : public Runnable {
    public:
    using Runnable::Runnable;
    JavaFin<GDSwtWindow*> outer = anonymousOuter0;
    JavaVar<EclipseDisplay*> display = std::move(anonymous0_display);

    public: void run(){
(JavaTemps(), GDSwtWindow::closeShells(javaRaw(display)));
    
}

    };
    return JavaNew<Anonymous0>().get();
}())));
    
}


    auto GDSwtWindow::closeShells(EclipseDisplay* display) -> void{

                        if((JavaTemps(), javaHere(display)->isDisposed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaArray<EclipseShell*> shells = (JavaTemps(), javaHere(display)->getShells());;
    



        
                        for (
    int32_t index = 0;(JavaTemps(), index < shells.javaLength()); index++)
        {

                        if((JavaTemps(), !javaHere(JavaTemps().keep(shells[index]))->isDisposed() && javaHere(JavaTemps().keep(shells[index]))->getParent() == 
                                    nullptr)
                                )
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(shells[index]))->dispose());
    

                                    }
                                
}

}




        #endif //ORG_ALLBINARY_GAME_INIT_GDSWTWINDOW_CPP
