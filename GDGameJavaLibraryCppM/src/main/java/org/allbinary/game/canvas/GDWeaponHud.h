
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDWEAPONHUD_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDWEAPONHUD_H

        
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
class Graphics;
class GDGameLayer;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class Slot;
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

        // Local weapon HUD. The firing behavior remains the source of ammunition counts. 
class GDWeaponHud
            : public virtual Object
             {
private: class Slot;

    private: static JavaVar<GDWeaponHud*>& EMPTY_owner();
    public: static JavaOwned<JavaVar<GDWeaponHud*>, &EMPTY_owner> EMPTY;

    private: static inline const /*final*/int32_t PANEL = 0x142231;

    private: static inline const /*final*/int32_t TEXT = 0xf3f6ff;

    private: static inline const /*final*/int32_t ACTIVE = 0x52dcff;

    private: static inline const /*final*/int32_t LOW = 0xff9455;

    private: static inline const /*final*/int32_t DISABLED = 0x405063;

    private: static inline const /*final*/int32_t FLASH_MILLIS = 120;

//inner= member=true isStatic=static
private: class Slot
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: Slot();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit Slot(JavaBlank javaBlank);
        
    public: std::string name = {};

    public: int32_t magazine = {};

    public: int32_t capacity = {};

    public: int32_t reserve = {};

    public: bool locked = {};

    public: void javaFields();

};

            
    private: static void ammo(Slot* slot, int32_t magazine, int32_t capacity, int32_t reserve);

    public: using JavaTwoStep = void;
    public: explicit GDWeaponHud(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<ArrayList<Slot*>*> slots = {};

    private: /*final*/bool hotkeys = {};

    private: /*final*/int32_t width = {};

    private: /*final*/int32_t height = {};

    private: JavaArray<int32_t> bounds = {};

    private: int32_t selected_ = {};

    private: int64_t changedFrame = {};

    private: int64_t lastInput = {};

    private: int64_t flashUntil = {};

    private: int32_t flashColor = {};

    private: double remaining = {};

    private: double duration = {};

public: GDWeaponHud(int32_t width, int32_t height, bool hotkeys);
public: void javaConstruct(int32_t width, int32_t height, bool hotkeys);

    public: void setSlot(int32_t index, std::string name, int32_t magazine, int32_t capacity, int32_t reserve, bool locked);

    public: void select(int32_t index, int64_t frame);

    public: int32_t selected();

    public: bool changed(GDInstructionState* state, GDGameLayer* layer);

    public: void ammo(int32_t magazine, int32_t capacity, int32_t reserve);

    public: void reload(double remaining, double duration);

    public: void flash(int64_t now, bool empty);

    public: void paint(Graphics* graphics, int32_t x, int32_t y, int64_t now);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDWEAPONHUD_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDWEAPONHUD_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDWEAPONHUD_H_COMPLETE
        #if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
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
    
