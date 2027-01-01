
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEPADTESTER_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEPADTESTER_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Double.h"
        
#include <java/util/ArrayList.h>
class Font;
class Graphics;
class GDGameLayer;
class GDWorldImage;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDInstructionState.h") && __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#else
class GDInstructionState;
#endif
//class Control;

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Passive GamepadTester row. Only the local input adapter updates controller state. 
class GDGamepadTester
            : public virtual Object
             {
private: class Control;

    public: static /*final*/JavaFin<JavaArray<GDGamepadTester*>> NONE;

    private: static inline const /*final*/int32_t CELL = 100;

    private: static inline const /*final*/int32_t MARKER = 16;

    private: static inline const /*final*/int32_t TRAVEL = 34;

    private: static inline const /*final*/int32_t WHITE = 0xffffff;

//inner= member=true isStatic=static
private: class Control
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Control(JavaBlank javaBlank);
        
    public: /*final*/std::string name = {};

    public: /*final*/std::string frame = {};

    public: /*final*/std::string button = {};

    public: /*final*/int32_t x = {};

    public: /*final*/int32_t y = {};

    public: /*final*/JavaFin<GDWorldImage*> image = {};

public: Control(GDInstructionState* state, JavaArray<std::string> spec);
public: void javaConstruct(GDInstructionState* state, JavaArray<std::string> spec);
    public: //array parameters by reference: temporaries

};

            
    public: using JavaTwoStep = void;
    public: explicit GDGamepadTester(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<GDInstructionState*> state = {};

    private: /*final*/JavaFin<ArrayList<Control*>*> controls = {};

    private: /*final*/int32_t sceneWidth = {};

    private: /*final*/int32_t sceneHeight = {};

    private: /*final*/int32_t width = {};

    private: /*final*/int32_t height = {};

    public: /*final*/int32_t player = {};

public: GDGamepadTester(GDInstructionState* state, int32_t player, JavaArray<JavaArray<std::string>> specs, int32_t width, int32_t height, int32_t sceneWidth, int32_t sceneHeight);
public: void javaConstruct(GDInstructionState* state, int32_t player, JavaArray<JavaArray<std::string>> specs, int32_t width, int32_t height, int32_t sceneWidth, int32_t sceneHeight);
    public: //array parameters by reference: temporaries

    public: bool connected();

    public: std::string direction();

    public: int32_t offset(bool right, bool vertical);

    private: void draw(Graphics* graphics, Control* control, int32_t left, int32_t top, double scale, int32_t alpha, std::string direction);

    public: void paint(Graphics* graphics, GDGameLayer* layer, int32_t x, int32_t y);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMEPADTESTER_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDGAMEPADTESTER_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEPADTESTER_H_COMPLETE
        #if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<javax/microedition/lcdui/Font.h>)
#include <javax/microedition/lcdui/Font.h>
#endif
#if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDWorldImage.h>)
#include <org/allbinary/game/layer/GDWorldImage.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif

        #endif
    
