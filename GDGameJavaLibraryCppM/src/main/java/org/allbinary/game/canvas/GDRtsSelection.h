
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDRTSSELECTION_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDRTSSELECTION_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/ArrayList.h>
#include <java/util/HashSet.h>
class GDGameLayer;
class GDObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDInstructionState.h") && __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#else
class GDInstructionState;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Tracks the drag preview independently of the committed selection. 
class GDRtsSelection
            : public virtual Object
             {


            
    public: GDRtsSelection();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDRtsSelection(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<HashSet<GDGameLayer*>*> selected = {};

    private: /*final*/JavaFin<HashSet<GDGameLayer*>*> preview = {};

    private: int32_t startX = {};

    private: int32_t startY = {};

    private: bool dragging = {};

    private: bool additive = {};

    private: bool subtractive = {};

    public: void reset();

    public: bool contains(GDGameLayer* unit, bool pending);

                //@Throws(Exception.constructor)
            
    public: void update(GDInstructionState* state, ArrayList<GDGameLayer*>* units, GDGameLayer* painter, int32_t x, int32_t y, std::string button, std::string add, std::string subtract, int32_t color);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDRTSSELECTION_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDRTSSELECTION_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDRTSSELECTION_H_COMPLETE
        #if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<java/util/HashSet.h>)
#include <java/util/HashSet.h>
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

        #endif
    
