
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2022 AllBinary 
                *   
                *  By agreeing to this license you and any business entity you represent are 
                *  legally bound to the AllBinary Open License Version 1 legal agreement. 
                *   
                *  You may obtain the AllBinary Open License Version 1 legal agreement from 
                *  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
                *   
                *  Created By: Travis Berthelot    
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDSCENEGLOBALS_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDSCENEGLOBALS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDSceneGlobals.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/ThreadLocal.h"
        
            #include "java/lang/IllegalStateException.h"
        
#include <org/allbinary/game/input/GameInputProcessor.h>

      
#include <org/allbinary/game/input/InputFactory.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif


GDSceneGlobals::GDSceneGlobals() : GDSceneGlobals(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDSceneGlobals::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDSceneGlobals::GDSceneGlobals(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDSceneGlobals::VariablePoint::VariablePoint(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDSceneGlobals::VariablePoint::VariablePoint(double x, double y) : VariablePoint(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(x, y));
        }
        
auto GDSceneGlobals::VariablePoint::javaConstruct(double x, double y) -> void
            {
this->X= x;
    
this->Y= y;
    
}

auto GDSceneGlobals::ACTIVE_owner() -> JavaVar<ThreadLocal<GDSceneGlobals*>*>& { static JavaOnce<JavaVar<ThreadLocal<GDSceneGlobals*>*>> value; return value.get([](JavaVar<ThreadLocal<GDSceneGlobals*>*>& made) { made = (JavaTemps(), javaFresh(JavaNew<ThreadLocal<GDSceneGlobals*>>().get())); }); }
/*final*/JavaFin<ThreadLocal<GDSceneGlobals*>*> GDSceneGlobals::ACTIVE __attribute__((init_priority(1000))) = std::move(GDSceneGlobals::ACTIVE_owner());

    auto GDSceneGlobals::hasCurrent() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(GDSceneGlobals::ACTIVE)->get() != 
                                    nullptr)
                                ;
}


    auto GDSceneGlobals::deactivate() -> void{

                        if((JavaTemps(), javaHere(GDSceneGlobals::ACTIVE)->get() == this))
                        
                                    {
                                    (JavaTemps(), javaHere(GDSceneGlobals::ACTIVE)->remove());
    

                                    }
                                
}


    auto GDSceneGlobals::current() -> GDSceneGlobals*{

    JavaFin<GDSceneGlobals*> globals = (JavaTemps(), javaFresh(javaHere(GDSceneGlobals::ACTIVE)->get()));;
    

                        if(globals == 
                                    nullptr
                                )
                        
                                    {
                                    throw (JavaTemps(), IllegalStateException("No active GDevelop scene"));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(globals);
}


    auto GDSceneGlobals::activate() -> void{
(JavaTemps(), javaHere(GDSceneGlobals::ACTIVE)->set(this));
    
}


    auto GDSceneGlobals::javaFields() -> void{
(JavaTemps(), this->instructions= javaFresh(JavaNew<GDInstructionState>().get()));
    
(JavaTemps(), this->anyKeyProcessorArray= javaFresh(JavaArray<GameInputProcessor*>(1)));
    
(JavaTemps(), this->inputProcessorArray= javaFresh(JavaArray<GameInputProcessor*>(JavaTemps().keep(javaHere(JavaTemps().keep(InputFactory::getInstance()))->MAX))));
    
(JavaTemps(), this->unmappedInputProcessorArray= javaFresh(JavaArray<GameInputProcessor*>(JavaTemps().keep(javaHere(JavaTemps().keep(InputFactory::getInstance()))->MAX))));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDSCENEGLOBALS_CPP
