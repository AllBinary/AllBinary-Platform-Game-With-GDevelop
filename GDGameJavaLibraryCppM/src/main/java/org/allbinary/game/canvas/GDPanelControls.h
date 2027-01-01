
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDPANELCONTROLS_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDPANELCONTROLS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Double.h"
        
#include <java/util/WeakHashMap.h>
class GDGameLayer;
class BasicArrayList;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class Range;
#if !__has_include("org/allbinary/game/canvas/GDInstructionState.h") && __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#else
class GDInstructionState;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Translate panel slider limits and steps to the native 0..100 thumb position. 
class GDPanelControls
            : public virtual Object
             {
private: class Range;

//inner= member=true isStatic=static
private: class Range
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Range(JavaBlank javaBlank);
        
    public: /*final*/double min = {};

    public: /*final*/double max = {};

    public: /*final*/double step = {};

    public: double value = {};

    public: int32_t percent = {};

public: Range(double min, double max, double step);
public: void javaConstruct(double min, double max, double step);

    public: void assign(GDGameLayer* layer, double input);

};

            

            
    public: GDPanelControls();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDPanelControls(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<WeakHashMap<GDGameLayer*, Range*>*> values = {};

    private: /*final*/JavaFin<WeakHashMap<GDGameLayer*, double>*> pending = {};

    public: void update(GDInstructionState* state, BasicArrayList* sliders, double min, double max, double step, double initial);

    public: void set(GDGameLayer* layer, double value);

    public: double get(GDGameLayer* layer);

    public: void reset();

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDPANELCONTROLS_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDPANELCONTROLS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDPANELCONTROLS_H_COMPLETE
        #if __has_include(<java/util/WeakHashMap.h>)
#include <java/util/WeakHashMap.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif

        #endif
    
