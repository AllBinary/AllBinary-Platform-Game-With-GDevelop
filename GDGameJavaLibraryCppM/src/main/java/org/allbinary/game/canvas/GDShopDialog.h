
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDSHOPDIALOG_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDSHOPDIALOG_H

        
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
        
            #include "java/lang/Integer.h"
        
#include <java/util/ArrayList.h>
#include <java/util/HashMap.h>
class Font;
class Graphics;
class GDGameLayer;
class GDWorldImage;
class JSONObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class Item;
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

        // An in-memory inventory and dialog for game tokens, with no payment or network API. 
class GDShopDialog
            : public virtual Object
             {
public: class Item;

    private: static JavaVar<GDShopDialog*>& EMPTY_owner();
    public: static JavaOwned<JavaVar<GDShopDialog*>, &EMPTY_owner> EMPTY;

//inner= member=true isStatic=static
public: class Item
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Item(JavaBlank javaBlank);
        
    public: /*final*/std::string id = {};

    public: /*final*/std::string title = {};

    public: /*final*/std::string description = {};

    public: /*final*/std::string icon_ = {};

    public: /*final*/std::string category = {};

    public: /*final*/int32_t base = {};

    public: std::string currency = {};

    public: std::string lockReason = {};

    public: double multiplier = {};

    public: int32_t level_ = {};

    public: int32_t max = {};

    public: bool equip_ = {};

    public: bool locked = {};

public: Item(std::string id, std::string title, std::string description, int32_t price, std::string icon_, std::string category);
public: void javaConstruct(std::string id, std::string title, std::string description, int32_t price, std::string icon_, std::string category);

    public: int32_t price();

    public: bool maxed();

    public: void javaFields();

};

            
    public: static void paintNotice(Graphics* g, int32_t x, int32_t y, std::string message);

    public: using JavaTwoStep = void;
    public: explicit GDShopDialog(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<ArrayList<Item*>*> items = {};

    private: /*final*/JavaFin<ArrayList<std::string>*> groups = {};

    private: /*final*/JavaFin<HashMap<std::string, Item*>*> byId = {};

    private: /*final*/JavaFin<HashMap<std::string, std::string>*> equipped_ = {};

    private: /*final*/JavaFin<HashMap<std::string, int32_t>*> balances = {};

    private: /*final*/JavaFin<HashMap<std::string, JavaArray<GDWorldImage*>>*> icons = {};

    private: /*final*/JavaFin<JavaArray<int32_t>> bounds = {};

    private: /*final*/std::string title = {};

    private: /*final*/bool counter = {};

    private: /*final*/bool autoEquip = {};

    private: int32_t page = {};

    private: int32_t offset = {};

    private: int32_t amount_ = {};

    private: int64_t last = {};

    private: int64_t closed_ = {};

    private: std::string bought_ = {};

    private: std::string failure_ = {};

public: GDShopDialog(std::string title, bool counter, bool autoEquip, JavaArray<int32_t> bounds);
public: void javaConstruct(std::string title, bool counter, bool autoEquip, JavaArray<int32_t> bounds);
    public: //array parameters by reference: temporaries

    public: void icon(std::string key, JavaArray<GDWorldImage*> texture);
    public: //array parameters by reference: temporaries

    public: int32_t money(std::string currency);

    public: int32_t amount();

    public: int32_t count();

    public: int32_t level(std::string id);

    public: std::string image(std::string id);

    public: std::string equipped(std::string group);

    public: std::string failure();

    public: std::string bought();

    public: bool closed(int64_t frame);

    public: bool known(std::string id);

    public: Item* item(std::string id);

    public: void money(std::string currency, int32_t total);

    public: void amount(int32_t total);

    public: void reset(GDGameLayer* layer);

    public: void add(std::string id, std::string title, std::string description, int32_t price, std::string icon_, std::string category);

    public: void equip(Item* item);

                //@Throws(Exception.constructor)
            
    public: std::string save();

                //@Throws(Exception.constructor)
            
    public: void load(std::string saved);

    public: void open(GDGameLayer* layer, int64_t frame);

    private: void spendTokens(Item* item);

    private: bool current(Item* item);

    private: int32_t columns();

    private: int32_t rowHeight();

    private: int32_t capacity();

    private: int32_t left(int32_t index);

    private: int32_t top(int32_t index);

    private: int32_t visibleCount();

    public: void input(GDInstructionState* state, GDGameLayer* layer);

    private: void glyph(Graphics* g, std::string key, int32_t x, int32_t y, int32_t size);

    private: void paintRow(Graphics* g, Item* item, int32_t left, int32_t top);

    public: void paint(Graphics* g, int32_t x, int32_t y);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDSHOPDIALOG_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDSHOPDIALOG_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDSHOPDIALOG_H_COMPLETE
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
#if __has_include(<org/allbinary/game/layer/GDWorldImage.h>)
#include <org/allbinary/game/layer/GDWorldImage.h>
#endif
#if __has_include(<org/json/me/JSONObject.h>)
#include <org/json/me/JSONObject.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSettingsDialog.h")
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#endif

        #endif
    
