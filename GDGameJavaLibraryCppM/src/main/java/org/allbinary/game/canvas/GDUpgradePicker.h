
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDUPGRADEPICKER_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDUPGRADEPICKER_H

        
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
        
#include <java/util/ArrayList.h>
class Font;
class Graphics;
class GDGameLayer;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class Card;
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

        // Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
class GDUpgradePicker
            : public virtual Object
             {
private: class Card;

    private: static JavaVar<GDUpgradePicker*>& EMPTY_owner();
    public: static JavaOwned<JavaVar<GDUpgradePicker*>, &EMPTY_owner> EMPTY;

//inner= member=true isStatic=static
private: class Card
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Card(JavaBlank javaBlank);
        
    public: /*final*/std::string id = {};

    public: /*final*/std::string title = {};

    public: /*final*/std::string description_ = {};

    public: /*final*/std::string icon = {};

    public: /*final*/std::string rarity = {};

    public: /*final*/std::string badge = {};

    public: /*final*/std::string stat = {};

public: Card(std::string id, std::string title, std::string description_, std::string icon, std::string rarity, std::string badge, std::string stat);
public: void javaConstruct(std::string id, std::string title, std::string description_, std::string icon, std::string rarity, std::string badge, std::string stat);

    public: int32_t color();

};

            
    private: static void description(Graphics* graphics, std::string text, int32_t center, int32_t y, int32_t width);

    public: using JavaTwoStep = void;
    public: explicit GDUpgradePicker(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<ArrayList<Card*>*> cards = {};

    private: /*final*/std::string originalTitle = {};

    private: /*final*/std::string originalSubtitle = {};

    private: /*final*/std::string originalRerollText = {};

    private: /*final*/int32_t originalCount = {};

    private: /*final*/int32_t spacing = {};

    private: /*final*/bool pause = {};

    private: /*final*/bool darken = {};

    private: /*final*/bool escape = {};

    private: int64_t lastFrame = {};

    private: int64_t pickedFrame = {};

    private: int64_t rerollFrame = {};

    private: std::string picked_ = {};

    private: int32_t focused = {};

    private: JavaArray<int32_t> bounds = {};

    private: bool opened = {};

    private: double previousScale = {};

    public: std::string title = {};

    public: std::string subtitle = {};

    public: std::string rerollText = {};

    public: int32_t rerolls = {};

public: GDUpgradePicker(std::string title, std::string subtitle, std::string rerollText, int32_t rerolls, int32_t spacing, bool pause, bool darken, bool escape);
public: void javaConstruct(std::string title, std::string subtitle, std::string rerollText, int32_t rerolls, int32_t spacing, bool pause, bool darken, bool escape);

    public: void reset();

    public: void clear();

    public: void add(std::string id, std::string title, std::string description_, std::string icon, std::string rarity, std::string badge, std::string stat);

    public: int32_t count();

    public: bool isOpen();

    public: bool rerolled(int64_t frame);

    public: bool wasPicked(int64_t frame);

    public: bool picked(int64_t frame, std::string id);

    public: void open(GDInstructionState* state);

    public: void close(GDInstructionState* state);

    private: void layout(int32_t width, int32_t height);

    public: void input(GDInstructionState* state, GDGameLayer* layer);

    public: void paint(Graphics* graphics, int32_t x, int32_t y, int32_t width, int32_t height);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDUPGRADEPICKER_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDUPGRADEPICKER_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDUPGRADEPICKER_H_COMPLETE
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
    
