
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDOBJECTSPAWNER_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDOBJECTSPAWNER_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include <java/util/ArrayList.h>
class GDGameLayer;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDInstructionState.h") && __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#else
class GDInstructionState;
#endif
#if !__has_include("org/allbinary/game/canvas/GDExtensionObjectList.h") && __has_include("GDExtensionObjectList.h")
#include "GDExtensionObjectList.h"
#else
class GDExtensionObjectList;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 
class GDObjectSpawner
            : public virtual Object
             {


            
    public: GDObjectSpawner();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDObjectSpawner(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<ArrayList<GDGameLayer*>*> children = {};

    private: int32_t maximum = {};

    private: int32_t offsetX = {};

    private: int32_t offsetY = {};

    private: int64_t last = {};

    private: bool full = {};

    private: bool unlimited = {};

    public: int32_t capacity_ = {};

    public: double period_ = {};

    public: bool spawned = {};

    public: void configure(double period_, int32_t capacity_, int32_t maximum, int32_t offsetX, int32_t offsetY, bool unlimited);

    public: int32_t capacity();

    public: double period();

    public: int32_t active();

                //@Throws(Exception.constructor)
            
    public: void spawn(GDInstructionState* state, GDGameLayer* owner, GDExtensionObjectList* target);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDOBJECTSPAWNER_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDOBJECTSPAWNER_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDOBJECTSPAWNER_H_COMPLETE
        #if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDExtensionObjectList.h")
#include "org/allbinary/game/canvas/GDExtensionObjectList.h"
#endif

        #endif
    
