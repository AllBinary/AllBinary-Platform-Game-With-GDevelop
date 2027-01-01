
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDSHADOWCLONES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDSHADOWCLONES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
#include <java/util/ArrayList.h>
class GDGameLayer;
class GDObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class Pose;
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

        // Per-emitter history in update frames, independent of render frequency. 
class GDShadowClones
            : public virtual Object
             {
private: class Pose;

//inner= member=true isStatic=static
private: class Pose
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: Pose();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit Pose(JavaBlank javaBlank);
        
    public: int32_t x = {};

    public: int32_t y = {};

    public: int16_t angle = {};

    public: float scaleX = {};

    public: float scaleY = {};

    public: int32_t animation = {};

    public: int32_t frame = {};

    public: void read(GDGameLayer* owner);

};

            
    private: static float scale(float value, double end, double ratio, bool copyScale, bool copyFlip);

    public: using JavaTwoStep = void;
    public: explicit GDShadowClones(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<GDGameLayer*> owner = {};

    private: /*final*/JavaFin<ArrayList<GDGameLayer*>*> clones = {};

    private: /*final*/JavaFin<ArrayList<Pose*>*> history = {};

    private: int32_t head = {};

public: GDShadowClones(GDGameLayer* owner);
public: void javaConstruct(GDGameLayer* owner);

                //@Throws(Exception.constructor)
            
    private: void trim(int32_t count);

                //@Throws(Exception.constructor)
            
    public: bool expired();

                //@Throws(Exception.constructor)
            
    public: void animate(GDInstructionState* state, GDExtensionObjectList* factory, int32_t count, int32_t gap, double start, double end, double targetScale, bool scaleX, bool scaleY, bool angle, bool animation, bool frame, bool horizontal, bool vertical);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDSHADOWCLONES_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDSHADOWCLONES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDSHADOWCLONES_H_COMPLETE
        #if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDExtensionObjectList.h")
#include "org/allbinary/game/canvas/GDExtensionObjectList.h"
#endif

        #endif
    
