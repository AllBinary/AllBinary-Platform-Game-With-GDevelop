
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDABSORBUS_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDABSORBUS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/ArrayList.h>
class GDGameLayer;
class GDObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDPhysicsWorld.h") && __has_include("GDPhysicsWorld.h")
#include "GDPhysicsWorld.h"
#else
class GDPhysicsWorld;
#endif
#if !__has_include("org/allbinary/game/canvas/GDInstruction.h") && __has_include("GDInstruction.h")
#include "GDInstruction.h"
#else
class GDInstruction;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Native implementation of the supplied Absorbus event functions. 
class GDAbsorbus
            : public virtual Object
             {

    private: static inline const /*final*/float REFERENCE_DIAMETER = 124.0f;

    private: static GDGameLayer* selected(ArrayList<GDGameLayer*>* candidates, JavaArray<GDGameLayer*> picked, int32_t slot, bool newest);
    private: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    public: static bool execute(GDInstruction* data, std::string action, JavaArray<GDGameLayer*> picked, int32_t sourceSlot, int32_t targetSlot);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    private: static void center(GDGameLayer* layer, int32_t x, int32_t y);

                //@Throws(Exception.constructor)
            
    private: static void resize(GDPhysicsWorld* physics, GDGameLayer* layer, int32_t size);

    public: using JavaTwoStep = void;
    public: explicit GDAbsorbus(JavaBlank javaBlank);
        
private: GDAbsorbus();
public: void javaConstruct();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDABSORBUS_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDABSORBUS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDABSORBUS_H_COMPLETE
        #if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#endif

        #endif
    
