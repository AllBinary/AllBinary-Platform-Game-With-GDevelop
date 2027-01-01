
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDFLASH_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDFLASH_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Boolean.h"
        
class GDGameLayer;
class BasicColor;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDInstructionState.h") && __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#else
class GDInstructionState;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // One running flash per behavior and object, advanced in layer time. 
class GDFlash
            : public virtual Object
             {

    public: using JavaTwoStep = void;
    public: explicit GDFlash(JavaBlank javaBlank);
        
    private: /*final*/std::string kind = {};

    private: double halfPeriod = {};

    private: int64_t elapsed = {};

    private: int64_t duration = {};

    private: bool running_ = {};

    private: bool original = {};

    private: float opacity = {};

    private: double target = {};

    private: JavaVar<BasicColor*> color = {};

    private: JavaVar<BasicColor*> tint = {};

    private: std::string effect = {};

public: GDFlash(std::string kind, double period);
public: void javaConstruct(std::string kind, double period);

    public: bool running();

    public: double period();

    public: void period(double seconds);

                //@Throws(Exception.constructor)
            
    public: void start(GDGameLayer* layer, GDInstructionState* state, double seconds, BasicColor* tint, double target, std::string effect);

                //@Throws(Exception.constructor)
            
    public: void stop(GDGameLayer* layer, GDInstructionState* state);

                //@Throws(Exception.constructor)
            
    public: void step(GDGameLayer* layer, GDInstructionState* state, int64_t delta);

                //@Throws(Exception.constructor)
            
    private: void apply(GDGameLayer* layer, GDInstructionState* state, bool on, double ease);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDFLASH_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDFLASH_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDFLASH_H_COMPLETE
        #if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColor.h>)
#include <org/allbinary/graphics/color/BasicColor.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif

        #endif
    
