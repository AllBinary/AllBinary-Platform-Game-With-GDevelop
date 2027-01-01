
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_INIT_GDSWTPOINTER_CPP
        #define ORG_ALLBINARY_GAME_INIT_GDSWTPOINTER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/init/GDSwtPointer.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Runnable.h"
        
#include <org/allbinary/game/layout/GDPointer.h>

      
#include <org/eclipse/swt/EclipseSWT.h>

      
#include <org/eclipse/swt/graphics/EclipseCursor.h>

      
#include <org/eclipse/swt/graphics/EclipseImageData.h>

      
#include <org/eclipse/swt/graphics/EclipsePaletteData.h>

      
#include <org/eclipse/swt/widgets/EclipseDisplay.h>

      
#include <org/eclipse/swt/widgets/EclipseEvent.h>

      
#include <org/eclipse/swt/widgets/EclipseListener.h>

      
#include <org/eclipse/swt/widgets/EclipseShell.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDSwtPointer::GDSwtPointer() : GDSwtPointer(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDSwtPointer::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<GDPointer>{this});
        }
        
GDSwtPointer::GDSwtPointer(JavaBlank javaBlank) : GDPointer(javaBlank) {
            (void) javaBlank;
        }

        
    auto GDSwtPointer::watchButtons() -> void{

    JavaFin<EclipseDisplay*> display = (JavaTemps(), javaFresh(EclipseDisplay::getDefault()));;
    

                        if((JavaTemps(), javaHere(display)->isDisposed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), javaHere(display)->asyncExec(JavaTemps().keep([&]() {
    static thread_local GDSwtPointer* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    static thread_local EclipseDisplay* anonymous0_display{};
    anonymous0_display = display;
    class Anonymous0 : public Runnable {
    public:
    using Runnable::Runnable;
    JavaFin<GDSwtPointer*> outer = anonymousOuter0;
    JavaVar<EclipseDisplay*> display = std::move(anonymous0_display);

    public: void run(){
(JavaTemps(), outer->track(javaRaw(display)));
    
}

    };
    return JavaNew<Anonymous0>().get();
}())));
    
}


    auto GDSwtPointer::track(EclipseDisplay* display) -> void{

                        if((JavaTemps(), this->tracking || javaHere(display)->isDisposed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->tracking= true;
    
(JavaTemps(), javaHere(display)->addFilter(javaRaw(EclipseSWT::MouseDown), JavaTemps().keep([&]() {
    static thread_local GDSwtPointer* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public EclipseListener {
    public:
    using EclipseListener::EclipseListener;
    JavaFin<GDSwtPointer*> outer = anonymousOuter0;

    public: void handleEvent(EclipseEvent* event){
(JavaTemps(), outer->recordButton(JavaTemps().keep(javaHere(event)->button)));
    
}

    };
    return JavaNew<Anonymous0>().get();
}())));
    
}


    auto GDSwtPointer::updateCursor(bool show) -> void{

    JavaFin<EclipseDisplay*> display = (JavaTemps(), javaFresh(EclipseDisplay::getDefault()));;
    

                        if((JavaTemps(), javaHere(display)->isDisposed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), javaHere(display)->asyncExec(JavaTemps().keep([&]() {
    static thread_local GDSwtPointer* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    static thread_local EclipseDisplay* anonymous0_display{};
    anonymous0_display = display;
    static thread_local bool anonymous0_show{};
    anonymous0_show = show;
    class Anonymous0 : public Runnable {
    public:
    using Runnable::Runnable;
    JavaFin<GDSwtPointer*> outer = anonymousOuter0;
    JavaVar<EclipseDisplay*> display = std::move(anonymous0_display);
    bool show = std::move(anonymous0_show);

    public: void run(){
(JavaTemps(), outer->updateShells(javaRaw(display), show));
    
}

    };
    return JavaNew<Anonymous0>().get();
}())));
    
}


    auto GDSwtPointer::updateShells(EclipseDisplay* display, bool show) -> void{

    std::string key = (JavaTemps(), javaHere(JavaTemps().keep(Class::forType(typeid(GDSwtPointer))))->getName());;
    

                        for (JavaFin<EclipseShell*> shell : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(display)->getShells())); }))
                            {

                        if((JavaTemps(), javaHere(shell)->isDisposed() || javaHere(shell)->getParent() != 
                                    nullptr)
                                )
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if(show)
                        
                                    {
                                    
                        if(
                                        (JavaTemps(), (dynamic_cast<const EclipseCursor*>(JavaTemps().keep(javaHere(shell)->getData(key))) != nullptr))
                                    )
                        
                                    {
                                    (JavaTemps(), javaHere(shell)->setCursor(JavaTemps().keep(javaCast<EclipseCursor*>(JavaTemps().keep(javaHere(shell)->getData(JavaTemps().keep(JavaString::valueOf(key) +JavaString::valueOf(".original"))))))));
    

                                    }
                                

                                    }
                                
                        else {
                            
                        if((JavaTemps(), !((dynamic_cast<const EclipseCursor*>(JavaTemps().keep(javaHere(shell)->getData(key))) != nullptr))))
                        
                                    {
                                    (JavaTemps(), javaHere(shell)->setData(key, JavaTemps().keep(this->hiddenCursor(javaRaw(display), javaRaw(shell)))));
    

                                    }
                                

                        if((JavaTemps(), javaHere(shell)->getCursor() != javaHere(shell)->getData(key)))
                        
                                    {
                                    (JavaTemps(), javaHere(shell)->setData(JavaTemps().keep(JavaString::valueOf(key) +JavaString::valueOf(".original")), JavaTemps().keep(javaHere(shell)->getCursor())));
    
(JavaTemps(), javaHere(shell)->setCursor(JavaTemps().keep(javaCast<EclipseCursor*>(JavaTemps().keep(javaHere(shell)->getData(key))))));
    

                                    }
                                

                        }
                            
}

}


    auto GDSwtPointer::hiddenCursor(EclipseDisplay* display, EclipseShell* shell) -> EclipseCursor*{

    JavaFin<EclipseImageData*> image = (JavaTemps(), javaFresh(JavaNew<EclipseImageData>(javaOrdered(16),javaOrdered( 16),javaOrdered( 24), JavaTemps().keep(JavaNew<EclipsePaletteData>(0xff0000, 0xff00, 0xff).get())).get()));;
    
(JavaTemps(), image->alphaData= javaFresh(JavaArray<int8_t>(256)));
    

    JavaFin<EclipseCursor*> hidden = (JavaTemps(), javaFresh(JavaNew<EclipseCursor>(javaOrdered(javaRaw(display)),javaOrdered( javaRaw(image)),javaOrdered( int32_t(0)), int32_t(0)).get()));;
    
(JavaTemps(), javaHere(shell)->addListener(javaRaw(EclipseSWT::Dispose), JavaTemps().keep([&]() {
    static thread_local GDSwtPointer* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    static thread_local EclipseCursor* anonymous0_hidden{};
    anonymous0_hidden = hidden;
    class Anonymous0 : public EclipseListener {
    public:
    using EclipseListener::EclipseListener;
    JavaFin<GDSwtPointer*> outer = anonymousOuter0;
    JavaVar<EclipseCursor*> hidden = std::move(anonymous0_hidden);

    public: void handleEvent(EclipseEvent* event){
(JavaTemps(), hidden->dispose());
    
}

    };
    return JavaNew<Anonymous0>().get();
}())));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(hidden);
}




        #endif //ORG_ALLBINARY_GAME_INIT_GDSWTPOINTER_CPP
