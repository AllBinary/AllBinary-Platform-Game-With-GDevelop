
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDFLASHTRANSITION_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDFLASHTRANSITION_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/Arrays.h>
class Graphics;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDInstructionState.h") && __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#else
class GDInstructionState;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // The FlashTransitionPainter object paints in camera space even if its origin is off screen. 
class GDFlashTransition
            : public virtual Object
             {

    public: static /*final*/JavaFin<JavaArray<GDFlashTransition*>> NONE;

    public: using JavaTwoStep = void;
    public: explicit GDFlashTransition(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<GDInstructionState*> clock = {};

    private: /*final*/int64_t start = {};

    private: /*final*/int64_t duration = {};

    private: /*final*/int32_t color = {};

    private: /*final*/int32_t opacity = {};

    private: /*final*/std::string type = {};

    private: /*final*/std::string direction = {};

    private: JavaArray<int32_t> row = {};

public: GDFlashTransition(GDInstructionState* clock, int32_t color, double seconds, std::string type, std::string direction, int32_t opacity);
public: void javaConstruct(GDInstructionState* clock, int32_t color, double seconds, std::string type, std::string direction, int32_t opacity);

    public: bool ended();

    public: double progress();

    public: void paint(Graphics* graphics);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDFLASHTRANSITION_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDFLASHTRANSITION_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDFLASHTRANSITION_H_COMPLETE
        #if __has_include(<java/util/Arrays.h>)
#include <java/util/Arrays.h>
#endif
#if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif

        #endif
    
