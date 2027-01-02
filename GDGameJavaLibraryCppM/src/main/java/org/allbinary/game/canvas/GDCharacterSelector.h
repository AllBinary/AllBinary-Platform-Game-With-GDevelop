
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDCHARACTERSELECTOR_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDCHARACTERSELECTOR_H

        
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
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/ArrayList.h>
class Font;
class Graphics;
class GDGameLayer;
class GDWorldImage;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class Card;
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
#if !__has_include("org/allbinary/game/canvas/GDSettingsDialog.h") && __has_include("GDSettingsDialog.h")
#include "GDSettingsDialog.h"
#else
class GDSettingsDialog;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // CharacterSelector carousel. The selected item is distinct from the currently focused card. 
class GDCharacterSelector
            : public virtual Object
             {
private: class Card;

    private: static JavaVar<GDCharacterSelector*>& EMPTY_owner();
    public: static JavaOwned<JavaVar<GDCharacterSelector*>, &EMPTY_owner> EMPTY;

//inner= member=true isStatic=static
private: class Card
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Card(JavaBlank javaBlank);
        
    public: /*final*/std::string id = {};

    public: /*final*/std::string name = {};

    public: /*final*/std::string description = {};

    public: /*final*/std::string animation = {};

    public: /*final*/JavaFin<JavaArray<int32_t>> stats = {};

    public: JavaArray<GDWorldImage*> images = {};

    public: bool locked = {};

    public: int32_t price = {};

public: Card(std::string id, std::string name, std::string description, std::string animation);
public: void javaConstruct(std::string id, std::string name, std::string description, std::string animation);

    public: void javaFields();

};

            
    private: static void button(Graphics* g, JavaArray<int32_t> bounds, int32_t index, int32_t x, int32_t y, std::string label);
    private: //array parameters by reference: temporaries

    public: using JavaTwoStep = void;
    public: explicit GDCharacterSelector(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<ArrayList<Card*>*> cards = {};

    private: /*final*/JavaFin<JavaArray<std::string>> labels = {};

    private: /*final*/JavaFin<JavaArray<int32_t>> bounds = {};

    private: /*final*/JavaFin<JavaArray<JavaArray<std::string>>> animations = {};

    private: int32_t focused_ = {};

    private: std::string selected_ = {};

    private: std::string lockedChoice_ = {};

    private: int64_t selectedFrame = {};

    private: int64_t lockedFrame = {};

    private: int64_t inputFrame = {};

public: GDCharacterSelector(JavaArray<std::string> labels, JavaArray<int32_t> bounds, JavaArray<JavaArray<std::string>> animations);
public: void javaConstruct(JavaArray<std::string> labels, JavaArray<int32_t> bounds, JavaArray<JavaArray<std::string>> animations);
    public: //array parameters by reference: temporaries

    public: void reset();

    private: int32_t find(std::string id);

                //@Throws(Exception.constructor)
            
    private: void add(GDInstructionState* state, Card* card);

    private: void confirm(Card* card, int64_t frame);

    private: void input(GDInstructionState* state, GDGameLayer* layer);

                //@Throws(Exception.constructor)
            
    public: bool process(GDInstruction* data, GDGameLayer* layer, std::string operation);

    public: std::string selected();

    public: std::string lockedChoice();

    public: std::string focused();

    public: void paint(Graphics* g, int32_t x, int32_t y);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDCHARACTERSELECTOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDCHARACTERSELECTOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDCHARACTERSELECTOR_H_COMPLETE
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
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSettingsDialog.h")
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#endif

        #endif
    
