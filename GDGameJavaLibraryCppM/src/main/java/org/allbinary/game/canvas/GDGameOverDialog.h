
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEOVERDIALOG_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEOVERDIALOG_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Math.h"
        
class Font;
class Graphics;
class GDGameLayer;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDInstructionState.h") && __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#else
class GDInstructionState;
#endif
#if !__has_include("org/allbinary/game/canvas/GDSettingsDialog.h") && __has_include("GDSettingsDialog.h")
#include "GDSettingsDialog.h"
#else
class GDSettingsDialog;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Score and retry controls for the GameOverDialog extension. 
class GDGameOverDialog
            : public virtual Object
             {

    private: static JavaVar<GDGameOverDialog*>& EMPTY_owner();
    public: static JavaOwned<JavaVar<GDGameOverDialog*>, &EMPTY_owner> EMPTY;

    public: using JavaTwoStep = void;
    public: explicit GDGameOverDialog(JavaBlank javaBlank);
        
    private: /*final*/std::string header = {};

    private: /*final*/std::string highScore = {};

    private: /*final*/std::string retry = {};

    private: /*final*/int32_t maximum = {};

    private: /*final*/JavaFin<JavaArray<int32_t>> bounds = {};

    private: bool ready = {};

    private: std::string scoreLabel = {};

    private: std::string challenge = {};

public: GDGameOverDialog(std::string header, std::string highScore, std::string retry, int32_t maximum, JavaArray<int32_t> bounds);
public: void javaConstruct(std::string header, std::string highScore, std::string retry, int32_t maximum, JavaArray<int32_t> bounds);
    public: //array parameters by reference: temporaries

    public: void reset();

    public: void setScore(int32_t score);

    public: bool retryClicked(GDInstructionState* state, GDGameLayer* layer);

    public: void paint(Graphics* graphics, int32_t x, int32_t y, int32_t width, int32_t height);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMEOVERDIALOG_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDGAMEOVERDIALOG_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEOVERDIALOG_H_COMPLETE
        #if __has_include(<javax/microedition/lcdui/Font.h>)
#include <javax/microedition/lcdui/Font.h>
#endif
#if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSettingsDialog.h")
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#endif

        #endif
    
