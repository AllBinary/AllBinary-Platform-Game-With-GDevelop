
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_INIT_GDSWTCLIPBOARD_CPP
        #define ORG_ALLBINARY_GAME_INIT_GDSWTCLIPBOARD_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/init/GDSwtClipboard.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Runnable.h"
        
#include <org/allbinary/game/canvas/GDTextInputFocus.h>

      
#include <org/allbinary/game/layout/GDClipboard.h>

      
#include <org/eclipse/swt/EclipseSWT.h>

      
#include <org/eclipse/swt/dnd/EclipseClipboard.h>

      
#include <org/eclipse/swt/dnd/EclipseTextTransfer.h>

      
#include <org/eclipse/swt/dnd/EclipseTransfer.h>

      
#include <org/eclipse/swt/widgets/EclipseDisplay.h>

      
#include <org/eclipse/swt/widgets/EclipseEvent.h>

      
#include <org/eclipse/swt/widgets/EclipseListener.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDSwtClipboard::GDSwtClipboard() : GDSwtClipboard(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDSwtClipboard::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<GDClipboard>{this});
        }
        
GDSwtClipboard::GDSwtClipboard(JavaBlank javaBlank) : GDClipboard(javaBlank) {
            (void) javaBlank;
        }

        
    auto GDSwtClipboard::watchPaste() -> void{

    JavaFin<EclipseDisplay*> display = (JavaTemps(), javaFresh(EclipseDisplay::getDefault()));;
    

                        if((JavaTemps(), javaHere(display)->isDisposed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), javaHere(display)->asyncExec(JavaTemps().keep([&]() {
    static thread_local GDSwtClipboard* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    static thread_local EclipseDisplay* anonymous0_display{};
    anonymous0_display = display;
    class Anonymous0 : public Runnable {
    public:
    using Runnable::Runnable;
    JavaFin<GDSwtClipboard*> outer = anonymousOuter0;
    JavaVar<EclipseDisplay*> display = std::move(anonymous0_display);

    public: void run(){
(JavaTemps(), outer->watch(javaRaw(display)));
    
}

    };
    return JavaNew<Anonymous0>().get();
}())));
    
}


    auto GDSwtClipboard::watch(EclipseDisplay* display) -> void{

                        if((JavaTemps(), this->isWatching || javaHere(display)->isDisposed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->isWatching= true;
    
(JavaTemps(), javaHere(display)->addFilter(javaRaw(EclipseSWT::KeyDown), JavaTemps().keep([&]() {
    static thread_local GDSwtClipboard* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    static thread_local EclipseDisplay* anonymous0_display{};
    anonymous0_display = display;
    class Anonymous0 : public EclipseListener {
    public:
    using EclipseListener::EclipseListener;
    JavaFin<GDSwtClipboard*> outer = anonymousOuter0;
    JavaVar<EclipseDisplay*> display = std::move(anonymous0_display);

    public: void handleEvent(EclipseEvent* event){

                        if((JavaTemps(), GDSwtClipboard::isTaken(javaRaw(display), event)))
                        
                                    {
                                    (JavaTemps(), javaHere(event)->type= EclipseSWT::None);
    
(JavaTemps(), javaHere(event)->doit= false);
    

                                    }
                                
}

    };
    return JavaNew<Anonymous0>().get();
}())));
    
}


    auto GDSwtClipboard::isTaken(EclipseDisplay* display, EclipseEvent* event) -> bool{

    int32_t keys = (JavaTemps(), javaHere(event)->stateMask&EclipseSWT::MODIFIER_MASK);;
    

    bool isControl = keys == EclipseSWT::MOD1 || keys == (EclipseSWT::MOD1 | EclipseSWT::SHIFT);;
    

                        if((JavaTemps(), keys == EclipseSWT::MOD1 && javaHere(event)->keyCode == 'v' || keys == EclipseSWT::SHIFT && javaHere(event)->keyCode == EclipseSWT::INSERT))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDSwtClipboard::paste(javaRaw(display)));;

                                    }
                                

                        if((JavaTemps(), keys == EclipseSWT::MOD1 && (javaHere(event)->keyCode == 'c' || javaHere(event)->keyCode == 'x')))
                        
                                    {
                                    
    std::string text = (JavaTemps(), javaHere(JavaTemps().keep(GDTextInputFocus::getInstance()))->copy(JavaTemps().keep(javaHere(event)->keyCode == 'x')));;
    

                        if((JavaTemps(), JavaString::length(javaRaw(text)) > 0))
                        
                                    {
                                    (JavaTemps(), GDSwtClipboard::copy(javaRaw(display), javaRaw(text)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                                    }
                                

    char typed = (JavaTemps(), isControl && javaHere(event)->keyCode > 31 && javaHere(event)->keyCode < 127
                        ?
                                static_cast<char>(JavaTemps().keep(javaHere(event)->keyCode))
                                :

                            javaRaw(javaHere(event)->character));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(GDTextInputFocus::getInstance()))->key(JavaTemps().keep(GDSwtClipboard::key(JavaTemps().keep(javaHere(event)->keyCode))), typed < 32 || typed == 127
                        ?
                                static_cast<char>(0)
                                :

                            typed, (keys&EclipseSWT::SHIFT) != 0, isControl));;
}


    auto GDSwtClipboard::key(int32_t code) -> int32_t{

                        if(code == EclipseSWT::BS)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDTextInputFocus::KEY_BACKSPACE;

                                    }
                                

                        if(code == EclipseSWT::DEL)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDTextInputFocus::KEY_DELETE;

                                    }
                                

                        if(code == EclipseSWT::ARROW_LEFT)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDTextInputFocus::KEY_LEFT;

                                    }
                                

                        if(code == EclipseSWT::ARROW_RIGHT)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDTextInputFocus::KEY_RIGHT;

                                    }
                                

                        if(code == EclipseSWT::HOME)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDTextInputFocus::KEY_HOME;

                                    }
                                

                        if(code == EclipseSWT::END)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDTextInputFocus::KEY_END;

                                    }
                                

                        if(code == EclipseSWT::CR || code == EclipseSWT::KEYPAD_CR)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDTextInputFocus::KEY_ENTER;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(code == EclipseSWT::ESC
                        ?
                                javaRaw(GDTextInputFocus::KEY_ESCAPE)
                                :

                            javaRaw(GDTextInputFocus::KEY_NONE));;
}


    auto GDSwtClipboard::copy(EclipseDisplay* display, std::string text) -> void{

    JavaFin<EclipseClipboard*> clipboard = (JavaTemps(), javaFresh(JavaNew<EclipseClipboard>(javaRaw(display)).get()));;
    

        {
        
        auto finallyFunction_N68146 = [&]() {
            (JavaTemps(), clipboard->dispose());
    

        };
        
        struct FinallyGuard_N68146 { decltype(finallyFunction_N68146)& function; bool active; ~FinallyGuard_N68146() noexcept(false) { if (active) function(); } } finallyGuard_N68146{finallyFunction_N68146, true};
        try {
        
        {
            (JavaTemps(), clipboard->setContents(JavaTemps().keep((JavaArray<Object*>
                                                {
                                                    JavaTemps().keep(JavaBoxes::toObject(javaRaw(text)))
                                                })), JavaTemps().keep((JavaArray<EclipseTransfer*>
                                                {
                                                    JavaTemps().keep(EclipseTextTransfer::getInstance())
                                                }))));
    

        }

        } catch (...) {
            finallyGuard_N68146.active = false;
            (JavaTemps(), finallyFunction_N68146());
            throw;
        }
        }

}


    auto GDSwtClipboard::paste(EclipseDisplay* display) -> bool{

    JavaFin<EclipseClipboard*> clipboard = (JavaTemps(), javaFresh(JavaNew<EclipseClipboard>(javaRaw(display)).get()));;
    

        {
        
        auto finallyFunction_N68418 = [&]() {
            (JavaTemps(), clipboard->dispose());
    

        };
        
        struct FinallyGuard_N68418 { decltype(finallyFunction_N68418)& function; bool active; ~FinallyGuard_N68418() noexcept(false) { if (active) function(); } } finallyGuard_N68418{finallyFunction_N68418, true};
        try {
        
        {
            
    JavaFin<Object*> text = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(clipboard->getContents(JavaTemps().keep(EclipseTextTransfer::getInstance()))))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(GDTextInputFocus::getInstance()))->paste(JavaTemps().keep(text == 
                                    nullptr
                                
                        ?
                                ""
                                :

                            JavaString::valueOf(javaRaw(text)))));;

        }

        } catch (...) {
            finallyGuard_N68418.active = false;
            (JavaTemps(), finallyFunction_N68418());
            throw;
        }
        }

}




        #endif //ORG_ALLBINARY_GAME_INIT_GDSWTCLIPBOARD_CPP
