
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDSETTINGSDIALOG_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDSETTINGSDIALOG_H

        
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
        
            #include "java/lang/IndexOutOfBoundsException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Long.h"
        
            #include "java/lang/Double.h"
        
#include <java/util/ArrayList.h>
#include <java/util/HashMap.h>
class Font;
class Graphics;
class GDGameLayer;
class AbeClientInformationInterface;
class JSONObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class Item;
#if !__has_include("org/allbinary/game/canvas/GDInstructionState.h") && __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#else
class GDInstructionState;
#endif
//class Row;

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Original dialog bounds and labels, shared settings by storage name. 
class GDSettingsDialog
            : public virtual Object
             {
public: class Values;
private: class Item;
private: class Row;

    private: static JavaVar<GDSettingsDialog*>& EMPTY_owner();
    public: static JavaOwned<JavaVar<GDSettingsDialog*>, &EMPTY_owner> EMPTY;

    private: static inline const /*final*/int32_t SLIDER = 0;

    private: static inline const /*final*/int32_t TOGGLE = 1;

    private: static inline const /*final*/int32_t CHOICE = 2;

//inner= member=true isStatic=static
public: class Values
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: Values();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit Values(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<HashMap<std::string, Item*>*> settings = {};

    public: std::string active = {};

    public: JavaVar<AbeClientInformationInterface*> client = {};

    public: void bind(AbeClientInformationInterface* client);

    public: void clear();

                //@Throws(Exception.constructor)
            
    public: Item* register_(GDInstructionState* state, GDSettingsDialog* dialog, Item* item);

                //@Throws(Exception.constructor)
            
    public: void write(GDInstructionState* state, GDSettingsDialog* dialog, Item* item);

    public: double number(std::string id);

    public: std::string label(std::string id);

    public: void javaFields();

};

            
//inner= member=true isStatic=static
private: class Item
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Item(JavaBlank javaBlank);
        
    public: /*final*/int32_t kind = {};

    public: /*final*/std::string id = {};

    public: /*final*/double low = {};

    public: /*final*/double high = {};

    public: /*final*/double step = {};

    public: /*final*/double initial = {};

    public: /*final*/JavaFin<JavaArray<std::string>> choices = {};

    public: /*final*/std::string suffix = {};

    public: double value = {};

public: Item(int32_t kind, std::string id, double low, double high, double step, double initial, JavaArray<std::string> choices, std::string suffix);
public: void javaConstruct(int32_t kind, std::string id, double low, double high, double step, double initial, JavaArray<std::string> choices, std::string suffix);
    public: //array parameters by reference: temporaries

    public: void assign(double requested);

    public: std::string label();

};

            
//inner= member=true isStatic=static
private: class Row
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Row(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<Item*> item = {};

    public: /*final*/std::string caption = {};

    public: /*final*/std::string category = {};

    public: std::string description = {};

public: Row(Item* item, std::string caption, std::string category);
public: void javaConstruct(Item* item, std::string caption, std::string category);

    public: void javaFields();

};

            
    private: static bool contains(JavaArray<int32_t> bounds, int32_t offset, int32_t x, int32_t y);
    private: //array parameters by reference: temporaries

    public: static void box(Graphics* g, int32_t left, int32_t top, int32_t w, int32_t h, int32_t color);

    public: static void text(Graphics* g, std::string label, int32_t left, int32_t middle, int32_t color);

    public: static void center(Graphics* g, std::string label, int32_t x, int32_t middle);

    public: using JavaTwoStep = void;
    public: explicit GDSettingsDialog(JavaBlank javaBlank);
        
    private: /*final*/bool pause = {};

    private: /*final*/bool freeze = {};

    private: /*final*/bool save = {};

    private: /*final*/bool closeOnEscape = {};

    private: /*final*/std::string title = {};

    private: /*final*/std::string storage = {};

    private: /*final*/std::string resetLabel = {};

    private: /*final*/JavaFin<JavaArray<int32_t>> bounds = {};

    private: /*final*/JavaFin<JavaArray<std::string>> buttons = {};

    private: /*final*/JavaFin<ArrayList<Row*>*> rows = {};

    private: /*final*/JavaFin<ArrayList<std::string>*> categories = {};

    private: int32_t page_ = {};

    private: int32_t selection = {};

    private: int32_t first = {};

    private: double previousScale = {};

    private: int64_t lastInput = {};

    private: int64_t changed_ = {};

    private: int64_t moved_ = {};

    private: int64_t closed = {};

    private: std::string clicked_ = {};

public: GDSettingsDialog(bool pause, bool freeze, bool save, bool closeOnEscape, std::string title, std::string storage, std::string resetLabel, JavaArray<int32_t> bounds, JavaArray<std::string> buttons);
public: void javaConstruct(bool pause, bool freeze, bool save, bool closeOnEscape, std::string title, std::string storage, std::string resetLabel, JavaArray<int32_t> bounds, JavaArray<std::string> buttons);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    private: void add(GDInstructionState* state, Item* item, std::string caption, std::string category);

                //@Throws(Exception.constructor)
            
    public: void slider(GDInstructionState* state, std::string id, std::string label, double low, double high, double initial, double step, std::string suffix, std::string group);

                //@Throws(Exception.constructor)
            
    public: void toggle(GDInstructionState* state, std::string id, std::string label, bool on, std::string group);

                //@Throws(Exception.constructor)
            
    public: void choice(GDInstructionState* state, std::string id, std::string label, std::string values, int32_t initial, std::string group);

    public: void describe(std::string id, std::string text);

    public: void reset(GDGameLayer* layer);

    public: void open(GDInstructionState* state, GDGameLayer* layer);

    private: void close(GDInstructionState* state, GDGameLayer* layer);

    public: int32_t page();

    public: int32_t rowCount();

    public: bool wasClosed(int64_t frame);

    public: bool moved(int64_t frame);

    public: bool changed(int64_t frame);

    public: bool clicked(std::string name);

    private: int32_t count();

    private: Row* row(int32_t index);

    private: int32_t capacity();

    private: int32_t top(int32_t index);

                //@Throws(Exception.constructor)
            
    private: void adjust(GDInstructionState* state, Item* item, double desired);

    private: void select(GDInstructionState* state, int32_t index);

                //@Throws(Exception.constructor)
            
    public: void input(GDInstructionState* state, GDGameLayer* layer);

    public: void paint(Graphics* graphics, int32_t x, int32_t y);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDSETTINGSDIALOG_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDSETTINGSDIALOG_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDSETTINGSDIALOG_H_COMPLETE
        #if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<java/util/HashMap.h>)
#include <java/util/HashMap.h>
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
#if __has_include(<org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h>)
#include <org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h>
#endif
#if __has_include(<org/json/me/JSONObject.h>)
#include <org/json/me/JSONObject.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif

        #endif
    
