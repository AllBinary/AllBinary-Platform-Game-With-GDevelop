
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDSCENEGLOBALS_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDSCENEGLOBALS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/ThreadLocal.h"
        
            #include "java/lang/IllegalStateException.h"
        
class GameInputProcessor;
class InputFactory;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDInstructionState.h") && __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#else
class GDInstructionState;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDSceneGlobals
            : public virtual Object
             {
public: class VariablePoint;
// Public field names match the named children in a GDevelop coordinate array. 
//inner= member=true isStatic=static
public: class VariablePoint
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit VariablePoint(JavaBlank javaBlank);
        
    public: double X = {};

    public: double Y = {};

public: VariablePoint(double x, double y);
public: void javaConstruct(double x, double y);

};

            
    private: static JavaVar<ThreadLocal<GDSceneGlobals*>*>& ACTIVE_owner();
    private: static /*final*/JavaFin<ThreadLocal<GDSceneGlobals*>*> ACTIVE;

    public: static bool hasCurrent();

    public: static GDSceneGlobals* current();


            
    public: GDSceneGlobals();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDSceneGlobals(JavaBlank javaBlank);
        
    public: virtual void deactivate();

    public: virtual void activate();

    public: /*final*/JavaFin<GDInstructionState*> instructions = {};

    public: /*final*/JavaFin<JavaArray<GameInputProcessor*>> anyKeyProcessorArray = {};

    public: /*final*/JavaFin<JavaArray<GameInputProcessor*>> inputProcessorArray = {};

    public: /*final*/JavaFin<JavaArray<GameInputProcessor*>> unmappedInputProcessorArray = {};

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDSCENEGLOBALS_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDSCENEGLOBALS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDSCENEGLOBALS_H_COMPLETE
        #if __has_include(<org/allbinary/game/input/GameInputProcessor.h>)
#include <org/allbinary/game/input/GameInputProcessor.h>
#endif
#if __has_include(<org/allbinary/game/input/InputFactory.h>)
#include <org/allbinary/game/input/InputFactory.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif

        #endif
    
