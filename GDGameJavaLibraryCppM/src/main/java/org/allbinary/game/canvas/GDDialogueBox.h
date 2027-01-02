
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUEBOX_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUEBOX_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
#include <java/util/ArrayList.h>
class Font;
class Graphics;
class GDGameLayer;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class Line;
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

        // Local queued dialogue and choices. The event sheet owns the results of each choice. 
class GDDialogueBox
            : public virtual Object
             {
private: class Line;

    private: static JavaVar<GDDialogueBox*>& EMPTY_owner();
    public: static JavaOwned<JavaVar<GDDialogueBox*>, &EMPTY_owner> EMPTY;

//inner= member=true isStatic=static
private: class Line
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Line(JavaBlank javaBlank);
        
    public: /*final*/std::string speaker_ = {};

    public: /*final*/std::string body = {};

    public: /*final*/std::string portrait_ = {};

public: Line(std::string speaker_, std::string body, std::string portrait_);
public: void javaConstruct(std::string speaker_, std::string body, std::string portrait_);

};

            
    private: static inline const /*final*/int32_t WIDTH = 0;

    private: static inline const /*final*/int32_t HEIGHT = 1;

    private: static inline const /*final*/int32_t BODY_LEFT = 2;

    private: static inline const /*final*/int32_t BODY_TOP = 3;

    private: static inline const /*final*/int32_t BODY_WIDTH = 4;

    private: static inline const /*final*/int32_t FULL_LEFT = 5;

    private: static inline const /*final*/int32_t BUTTON_WIDTH = 6;

    private: static inline const /*final*/int32_t BUTTON_HEIGHT = 7;

    private: static inline const /*final*/int32_t SIDE_MARGIN = 8;

    private: static inline const /*final*/int32_t MINIMUM_WIDTH = 9;

    private: static inline const /*final*/int32_t GAP = 10;

    public: using JavaTwoStep = void;
    public: explicit GDDialogueBox(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<ArrayList<Line*>*> lines = {};

    private: /*final*/JavaFin<ArrayList<std::string>*> ids = {};

    private: /*final*/JavaFin<ArrayList<std::string>*> labels = {};

    private: /*final*/JavaFin<ArrayList<int32_t>*> starts = {};

    private: /*final*/JavaFin<ArrayList<int32_t>*> ends = {};

    private: /*final*/double initialSpeed = {};

    private: /*final*/bool openOnAdd = {};

    private: /*final*/bool anywhere = {};

    private: /*final*/bool initialPause = {};

    private: /*final*/bool escape = {};

    private: /*final*/bool initialPortrait = {};

    private: /*final*/bool closeAtEnd = {};

    private: /*final*/bool controls = {};

    private: /*final*/std::string widthMode = {};

    private: /*final*/int32_t spacing = {};

    private: /*final*/JavaFin<JavaArray<int32_t>> style = {};

    private: JavaArray<int32_t> bounds = {};

    private: int32_t current = {};

    private: int32_t focused = {};

    private: double speed = {};

    private: double revealed = {};

    private: double priorScale = {};

    private: bool open_ = {};

    private: bool pause = {};

    private: bool portrait_ = {};

    private: bool pendingClose = {};

    private: bool layoutDirty = {};

    private: std::string picked_ = {};

    private: int64_t inputFrame = {};

    private: int64_t openedFrame = {};

    private: int64_t pickedFrame = {};

    private: int64_t advancedFrame = {};

    private: int64_t typedFrame = {};

    private: int64_t finishedFrame = {};

public: GDDialogueBox(double speed, bool openOnAdd, bool anywhere, bool pause, bool escape, bool portrait_, bool closeAtEnd, bool controls, std::string widthMode, int32_t spacing, JavaArray<int32_t> style);
public: void javaConstruct(double speed, bool openOnAdd, bool anywhere, bool pause, bool escape, bool portrait_, bool closeAtEnd, bool controls, std::string widthMode, int32_t spacing, JavaArray<int32_t> style);
    public: //array parameters by reference: temporaries

    public: void reset();

    public: void clear();

    public: void setPause(GDInstructionState* state, bool pause);

    public: void setPortrait(bool portrait_);

    public: void setSpeed(double speed);

    public: void open(GDInstructionState* state);

    public: void close(GDInstructionState* state);

    public: void addLine(GDInstructionState* state, std::string speaker_, std::string body, std::string portrait_, bool replace);

    public: void addChoice(std::string id, std::string label);

    private: void loadLine();

    public: void skip();

    public: bool typing();

    public: bool waiting();

    public: bool isOpen();

    public: bool finished(int64_t frame);

    public: bool advanced(int64_t frame);

    public: bool typed(int64_t frame);

    public: bool chose(int64_t frame);

    public: std::string picked(int64_t frame);

    public: std::string focusedChoice();

    public: std::string speaker();

    public: std::string portrait();

    public: int32_t lineIndex();

    public: int32_t lineCount();

    public: void advance(GDInstructionState* state);

    public: void input(GDInstructionState* state, GDGameLayer* layer);

    private: void choiceBounds(int32_t originY, JavaArray<int32_t> measured);
    private: //array parameters by reference: temporaries

    private: void layoutBodyText(std::string text, Font* font, int32_t width);

    public: void paint(Graphics* graphics, int32_t x, int32_t y, int32_t width, int32_t height);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUEBOX_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUEBOX_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUEBOX_H_COMPLETE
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
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSettingsDialog.h")
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#endif

        #endif
    
