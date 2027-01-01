
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDDUNGEONGENERATOR_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDDUNGEONGENERATOR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
#include <java/util/ArrayList.h>
#include <java/util/HashMap.h>
#include <java/util/Random.h>
class GDGameLayer;
class GDObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDInstructionOperands.h") && __has_include("GDInstructionOperands.h")
#include "GDInstructionOperands.h"
#else
class GDInstructionOperands;
#endif
#if !__has_include("org/allbinary/game/canvas/GDInstructionState.h") && __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#else
class GDInstructionState;
#endif
#if !__has_include("org/allbinary/game/canvas/GDInstruction.h") && __has_include("GDInstruction.h")
#include "GDInstruction.h"
#else
class GDInstruction;
#endif
#if !__has_include("org/allbinary/game/canvas/GDExtensionObjectList.h") && __has_include("GDExtensionObjectList.h")
#include "GDExtensionObjectList.h"
#else
class GDExtensionObjectList;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Event extension implemented with tile coordinates. Positive cells are one-based room IDs. 
class GDDungeonGenerator
            : public virtual Object
             {

    public: static inline const /*final*/int32_t CORRIDOR =  -1;

    public: static inline const /*final*/int32_t FLOOR =  -2;

    private: static inline const /*final*/int32_t MAX_CELLS = 65536;

    private: static bool enabled(std::string value);

                //@Throws(Exception.constructor)
            
    public: static bool generate(GDInstruction* call, bool cave, HashMap<std::string, GDExtensionObjectList*>* objects, HashMap<std::string, std::string>* images);

                //@Throws(Exception.constructor)
            
    private: static GDGameLayer* place(GDInstructionState* state, GDExtensionObjectList* factory, std::string image, std::string layer, int32_t x, int32_t y, int32_t width, int32_t height);

    public: using JavaTwoStep = void;
    public: explicit GDDungeonGenerator(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<Random*> random = {};

    public: /*final*/int32_t width = {};

    public: /*final*/int32_t height = {};

    public: /*final*/JavaFin<JavaArray<int32_t>> tiles = {};

    public: /*final*/JavaFin<ArrayList<JavaArray<int32_t>>*> rooms_ = {};

    public: int32_t steps = {};

    public: int32_t restarts = {};

public: GDDungeonGenerator(int32_t width, int32_t height, Random* random);
public: void javaConstruct(int32_t width, int32_t height, Random* random);

    private: int32_t range(int32_t min, int32_t max);

    private: bool free(int32_t x, int32_t y, int32_t w, int32_t h);

    public: void rooms(int32_t count, int32_t minW, int32_t maxW, int32_t minH, int32_t maxH, int32_t attempts, int32_t thickness, bool loop, int32_t extra);

    private: void join(int32_t from, int32_t to, int32_t thickness);

    public: void cave(double fraction, int32_t brush, int32_t border);

    public: int32_t neighbors(int32_t cell);

    public: bool entrance(int32_t cell);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDDUNGEONGENERATOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDDUNGEONGENERATOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDDUNGEONGENERATOR_H_COMPLETE
        #if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<java/util/HashMap.h>)
#include <java/util/HashMap.h>
#endif
#if __has_include(<java/util/Random.h>)
#include <java/util/Random.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionOperands.h")
#include "org/allbinary/game/canvas/GDInstructionOperands.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDExtensionObjectList.h")
#include "org/allbinary/game/canvas/GDExtensionObjectList.h"
#endif

        #endif
    
