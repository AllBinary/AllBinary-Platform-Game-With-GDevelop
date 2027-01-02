
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDABILITYBAR_H
        #define ORG_ALLBINARY_GAME_LAYER_GDABILITYBAR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/Character.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/IllegalStateException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Long.h"
        
#include <java/util/ArrayList.h>
class Graphics;
class Image;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class Slot;
#if !__has_include("org/allbinary/game/layer/GDWorldImage.h") && __has_include("GDWorldImage.h")
#include "GDWorldImage.h"
#else
class GDWorldImage;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 
class GDAbilityBar
            : public virtual Object
             {
private: class Slot;

    private: static JavaVar<GDAbilityBar*>& EMPTY_owner();
    public: static JavaOwned<JavaVar<GDAbilityBar*>, &EMPTY_owner> EMPTY;

//inner= member=true isStatic=static
private: class Slot
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: Slot();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit Slot(JavaBlank javaBlank);
        
    public: std::string id = {};

    public: std::string name = {};

    public: std::string key_ = {};

    public: int32_t icon = {};

    public: int64_t interval = {};

    public: int64_t deadline = {};

    public: int32_t maximum = {};

    public: int32_t charges_ = {};

    public: bool locked_ = {};

    public: bool highlighted = {};

    public: bool triggered_ = {};

    public: bool held = {};

    public: void reset();

    public: void advance(int64_t now);

    public: void trigger(int64_t now);

    public: void javaFields();

};

            
    public: using JavaTwoStep = void;
    public: explicit GDAbilityBar(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<ArrayList<Slot*>*> slots = {};

    private: /*final*/JavaFin<ArrayList<std::string>*> icons = {};

    private: int32_t startX = {};

    private: int32_t startY = {};

    private: int32_t stepX = {};

    private: int32_t stepY = {};

    private: int32_t size = {};

    private: int32_t width = {};

    private: int32_t height = {};

    private: int32_t stride = {};

    private: JavaArray<int32_t> pixels = {};

    private: bool useKeys = {};

    private: int64_t time = {};

private: GDAbilityBar();
public: void javaConstruct();

public: GDAbilityBar(std::string atlas, std::string names, int32_t width, int32_t height, int32_t x, int32_t y, int32_t size, int32_t spacing, bool vertical, bool keys);
public: void javaConstruct(std::string atlas, std::string names, int32_t width, int32_t height, int32_t x, int32_t y, int32_t size, int32_t spacing, bool vertical, bool keys);

    private: Slot* slot(std::string id);

    public: void add(std::string id, std::string name, std::string icon, std::string key_, double seconds, int32_t maximum);

    public: void reset();

    public: void lock(std::string id, bool locked_);

    public: void highlight(std::string id, bool active);

    public: bool triggered(std::string id);

    public: bool locked(std::string id);

    public: int32_t charges(std::string id);

    public: int32_t count();

    public: std::string key(int32_t index);

    public: bool keys();

    public: int64_t remaining(std::string id);

    public: void begin(int64_t now);

    public: void input(int32_t index, bool held, bool pressed);

    private: int32_t at(int32_t x, int32_t y);

    public: void click(int32_t x1, int32_t y1, int32_t x2, int32_t y2);

    private: void draw(Graphics* graphics, int32_t index, int32_t x, int32_t y, int32_t rows);

    private: void label(Graphics* graphics, std::string value, int32_t kind, int32_t x, int32_t y);

    public: void paint(Graphics* graphics, int32_t x, int32_t y);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDABILITYBAR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDABILITYBAR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDABILITYBAR_H_COMPLETE
        #if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include(<javax/microedition/lcdui/Image.h>)
#include <javax/microedition/lcdui/Image.h>
#endif
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif

        #endif
    
