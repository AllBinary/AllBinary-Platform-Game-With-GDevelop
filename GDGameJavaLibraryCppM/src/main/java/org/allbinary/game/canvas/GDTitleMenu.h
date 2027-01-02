
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDTITLEMENU_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDTITLEMENU_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class Graphics;
class GDGameLayer;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDInstructionState.h") && __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#else
class GDInstructionState;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Selection and hit areas for a sprite-backed GDevelop title menu. 
class GDTitleMenu
            : public virtual Object
             {

    private: static JavaVar<GDTitleMenu*>& EMPTY_owner();
    public: static JavaOwned<JavaVar<GDTitleMenu*>, &EMPTY_owner> EMPTY;

    public: using JavaTwoStep = void;
    public: explicit GDTitleMenu(JavaBlank javaBlank);
        
    private: /*final*/bool horizontal = {};

    private: /*final*/bool keyboard = {};

    private: /*final*/JavaFin<JavaArray<std::string>> names = {};

    private: /*final*/JavaFin<JavaArray<bool>> disabled = {};

    private: /*final*/JavaFin<JavaArray<int32_t>> bounds = {};

    private: int32_t selected = {};

    private: std::string clicked_ = {};

    private: int64_t lastFrame = {};

    private: bool focused = {};

    private: bool initialized = {};

    private: bool initialVisibility = {};

public: GDTitleMenu(bool horizontal, bool keyboard, JavaArray<std::string> names, JavaArray<int32_t> bounds);
public: void javaConstruct(bool horizontal, bool keyboard, JavaArray<std::string> names, JavaArray<int32_t> bounds);
    public: //array parameters by reference: temporaries

    public: std::string clicked();

    private: void move(int32_t step);

    public: void enable(std::string name, bool enabled);

    public: void show(GDGameLayer* layer, bool visible);

    public: void reset(GDGameLayer* layer);

    public: bool input(GDInstructionState* state, GDGameLayer* layer);

    public: void paint(Graphics* graphics, int32_t x, int32_t y);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDTITLEMENU_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDTITLEMENU_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDTITLEMENU_H_COMPLETE
        #if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif

        #endif
    
