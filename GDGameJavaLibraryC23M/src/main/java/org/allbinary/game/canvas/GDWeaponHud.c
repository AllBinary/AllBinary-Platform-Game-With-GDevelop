// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDWeaponHud.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSettingsDialog.h")
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#endif


typedef struct GDWeaponHud_Slot GDWeaponHud_Slot;
struct GDWeaponHud_Slot {
    const char* name;
    int32_t magazine;
    int32_t capacity;
    int32_t reserve;
    bool locked;
};
extern const JavaRefs GDWeaponHud_Slot_refs;


GDWeaponHud_Slot* GDWeaponHud_Slot_new(void);
void GDWeaponHud_Slot_init(GDWeaponHud_Slot* this);
#define GDWeaponHud_Slot_new0 GDWeaponHud_Slot_new
#define GDWeaponHud_Slot_init0 GDWeaponHud_Slot_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDWeaponHud_Slot_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDWeaponHud_Slot_register(void);

GDWeaponHud* GDWeaponHud_EMPTY;
static constexpr int32_t GDWeaponHud_PANEL = 0x142231;
static constexpr int32_t GDWeaponHud_TEXT = 0xf3f6ff;
static constexpr int32_t GDWeaponHud_ACTIVE = 0x52dcff;
static constexpr int32_t GDWeaponHud_LOW = 0xff9455;
static constexpr int32_t GDWeaponHud_DISABLED = 0x405063;
static constexpr int32_t GDWeaponHud_FLASH_MILLIS = 120;
JAVA_REFS_OF(GDWeaponHud, nullptr, JAVA_FIELD_OFFSET(GDWeaponHud, slots), JAVA_FIELD_OFFSET(GDWeaponHud, hotkeys), JAVA_FIELD_OFFSET(GDWeaponHud, width), JAVA_FIELD_OFFSET(GDWeaponHud, height), JAVA_FIELD_OFFSET(GDWeaponHud, bounds), JAVA_FIELD_OFFSET(GDWeaponHud, selected), JAVA_FIELD_OFFSET(GDWeaponHud, changedFrame), JAVA_FIELD_OFFSET(GDWeaponHud, lastInput), JAVA_FIELD_OFFSET(GDWeaponHud, flashUntil), JAVA_FIELD_OFFSET(GDWeaponHud, flashColor), JAVA_FIELD_OFFSET(GDWeaponHud, remaining), JAVA_FIELD_OFFSET(GDWeaponHud, duration), -1);












static void GDWeaponHud_staticInitBody(void) {
    J_S(J_SET(GDWeaponHud_EMPTY, J_X(GDWeaponHud_new(0, 0, false))));
}

void GDWeaponHud_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDWeaponHud", GDWeaponHud_staticInitBody);
}

void GDWeaponHud_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDWeaponHud", nullptr);
    java_register_class_name("GDWeaponHud", "org.allbinary.game.canvas.GDWeaponHud");
    java_register_method("GDWeaponHud", "setSlot", (void*) GDWeaponHud_setSlot);
    java_register_method("GDWeaponHud", "setSlot(int|String|int|int|int|boolean|)", (void*) GDWeaponHud_setSlot);
    java_register_method("GDWeaponHud", "setSlot@7", (void*) GDWeaponHud_setSlot);
    java_register_method("GDWeaponHud", "select", (void*) GDWeaponHud_select);
    java_register_method("GDWeaponHud", "select(int|long|)", (void*) GDWeaponHud_select);
    java_register_method("GDWeaponHud", "select@3", (void*) GDWeaponHud_select);
    java_register_method("GDWeaponHud", "selected", (void*) GDWeaponHud_selected);
    java_register_method("GDWeaponHud", "selected()", (void*) GDWeaponHud_selected);
    java_register_method("GDWeaponHud", "selected@1", (void*) GDWeaponHud_selected);
    java_register_method("GDWeaponHud", "changed", (void*) GDWeaponHud_changed);
    java_register_method("GDWeaponHud", "changed(GDInstructionState|GDGameLayer|)", (void*) GDWeaponHud_changed);
    java_register_method("GDWeaponHud", "changed@3", (void*) GDWeaponHud_changed);
    java_register_method("GDWeaponHud", "ammo", (void*) GDWeaponHud_ammo4_2);
    java_register_method("GDWeaponHud", "ammo(int|int|int|)", (void*) GDWeaponHud_ammo4_2);
    java_register_method("GDWeaponHud", "ammo@4_2", (void*) GDWeaponHud_ammo4_2);
    java_register_method("GDWeaponHud", "reload", (void*) GDWeaponHud_reload);
    java_register_method("GDWeaponHud", "reload(double|double|)", (void*) GDWeaponHud_reload);
    java_register_method("GDWeaponHud", "reload@3", (void*) GDWeaponHud_reload);
    java_register_method("GDWeaponHud", "flash", (void*) GDWeaponHud_flash);
    java_register_method("GDWeaponHud", "flash(long|boolean|)", (void*) GDWeaponHud_flash);
    java_register_method("GDWeaponHud", "flash@3", (void*) GDWeaponHud_flash);
    java_register_method("GDWeaponHud", "paint", (void*) GDWeaponHud_paint);
    java_register_method("GDWeaponHud", "paint(Graphics|int|int|long|)", (void*) GDWeaponHud_paint);
    java_register_method("GDWeaponHud", "paint@5", (void*) GDWeaponHud_paint);
    registered = true;
}

static void GDWeaponHud_initFields(GDWeaponHud* this) {
    J_S(J_SET(this->slots, J_X(ArrayList_new())));
    
    
    
    J_S(J_SET(this->bounds, J_X(JAVA_ARRAY_NEW(int32_t, 2))));
    
    J_S(J_SET(this->changedFrame, ((int64_t) (-1))));
    J_S(J_SET(this->lastInput, ((int64_t) (-1))));
    
    
    
    
}


void GDWeaponHud_init(GDWeaponHud* this, int32_t width, int32_t height, bool hotkeys) {
    GDWeaponHud_register();
    GDWeaponHud_staticInit();
    GDWeaponHud_initFields(this);
        J_S(J_SET(this->width, width));
        J_S(J_SET(this->height, height));
        J_S(J_SET(this->hotkeys, hotkeys));
}

GDWeaponHud* GDWeaponHud_new(int32_t width, int32_t height, bool hotkeys) {
    GDWeaponHud* this = JAVA_NEW(GDWeaponHud);
    GDWeaponHud_init(this, width, height, hotkeys);
    return this;
}


void GDWeaponHud_setSlot(GDWeaponHud* this, int32_t index, const char* name, int32_t magazine, int32_t capacity, int32_t reserve, bool locked) {
        if (index < 1 || index > 64) {
            return;
        }
        while (J_X(J_X(ArrayList_size(J_F(this->slots))) < index)) {
            J_S(ArrayList_add(J_F(this->slots), J_X(GDWeaponHud_Slot_new())));
        }
        J_VAR(GDWeaponHud_Slot*, slot, J_X(ArrayList_get(J_F(this->slots), index - 1)));
        J_S(J_SET(slot->name, name));
        J_S(J_SET(slot->locked, locked));
        J_S(GDWeaponHud_ammo(slot, magazine, capacity, reserve));
        if (J_X(J_X(J_F(this->selected) == 0) && !locked)) {
            J_S(J_SET(this->selected, index));
        }
        J_S(J_SET(this->bounds, J_X(JAVA_ARRAY_NEW(int32_t, J_X(2 + J_X(J_X(ArrayList_size(J_F(this->slots))) * 4))))));
        int32_t step = J_X(J_X(java_int32_divide(J_F(this->width), J_X(ArrayList_size(J_F(this->slots))))));
        for (int32_t i = 0; J_X(i < J_X(ArrayList_size(J_F(this->slots)))); i++) {
            int32_t at = 2 + 4 * i;
            J_S(J_SET((*JAVA_AT(J_F(this->bounds), at)), step * i));
            J_S(J_SET((*JAVA_AT(J_F(this->bounds), at + 1)), J_X(J_X(J_F(this->height) * 2) / 3)));
            J_S(J_SET((*JAVA_AT(J_F(this->bounds), at + 2)), step - 2));
            J_S(J_SET((*JAVA_AT(J_F(this->bounds), at + 3)), J_X(J_F(this->height) / 3)));
        }
}


void GDWeaponHud_ammo4_1(GDWeaponHud_Slot* slot, int32_t magazine, int32_t capacity, int32_t reserve) {
    GDWeaponHud_staticInit();
        J_S(J_SET(slot->capacity, J_X(JAVA_MAX(1, capacity))));
        J_S(J_SET(slot->magazine, J_X(JAVA_MIN(J_F(slot->capacity), magazine))));
        J_S(J_SET(slot->reserve, reserve));
}


void GDWeaponHud_select(GDWeaponHud* this, int32_t index, int64_t frame) {
        if (J_X(J_X(J_X(index < 1 || J_X(index > J_X(ArrayList_size(J_F(this->slots))))) || J_X(J_F(this->selected) == index)) || J_L((J_X(((GDWeaponHud_Slot*) J_X(ArrayList_get(J_F(this->slots), index - 1)))))->locked))) {
            return;
        }
        J_S(J_SET(this->selected, index));
        J_S(J_SET(this->changedFrame, frame));
}


int32_t GDWeaponHud_selected(GDWeaponHud* this) {
        return J_X(J_F(this->selected));
}


bool GDWeaponHud_changed(GDWeaponHud* this, GDInstructionState* state, GDGameLayer* layer) {
        int64_t frame = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); })));
        if (J_X(J_X(J_F(this->lastInput) != frame) && J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_layerVisible)) java_virtual_method(c23_receiver, "layerVisible", "layerVisible(String|)", (void*) &GDInstructionState_layerVisible))(c23_receiver, J_L(J_F(layer->gdObject)->gdLayerName)); })))) {
            J_S(J_SET(this->lastInput, frame));
            int32_t hit = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_titleHit)) java_virtual_method(c23_receiver, "titleHit", "titleHit(GDGameLayer|int[]|)", (void*) &GDInstructionState_titleHit))(c23_receiver, layer, J_F(this->bounds)); })));
            if (hit >= 0) {
                J_S(((typeof(&GDWeaponHud_select)) java_virtual_method(this, "select", "select(int|long|)", (void*) &GDWeaponHud_select))(this, hit + 1, frame));
            } else if (J_F(this->hotkeys)) {
                if (J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "q"); })) && J_X(!J_X(ArrayList_isEmpty(J_F(this->slots)))))) {
                    J_S(((typeof(&GDWeaponHud_select)) java_virtual_method(this, "select", "select(int|long|)", (void*) &GDWeaponHud_select))(this, J_X(J_X(({ auto jo1 = J_X(J_F(this->selected)); java_int32_remainder(jo1, J_X(ArrayList_size(J_F(this->slots)))); })) + 1), frame));
                }
                for (int32_t i = 1; J_X(i <= J_X(ArrayList_size(J_F(this->slots)))); i++) {
                    if (J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, J_X(java_concat("Num", java_string_of(i)))); }))) {
                        J_S(((typeof(&GDWeaponHud_select)) java_virtual_method(this, "select", "select(int|long|)", (void*) &GDWeaponHud_select))(this, i, frame));
                    }
                }
            }
        }
        return J_X(J_X(J_F(this->changedFrame) == frame));
}


// Java overloaded method: C needs a different name
void GDWeaponHud_ammo4_2(GDWeaponHud* this, int32_t magazine, int32_t capacity, int32_t reserve) {
        if (J_X(J_F(this->selected) > 0)) {
            J_S(({ auto jo1 = J_X(J_X(ArrayList_get(J_F(this->slots), J_X(J_F(this->selected) - 1)))); GDWeaponHud_ammo(jo1, magazine, capacity, reserve); }));
        }
}


void GDWeaponHud_reload(GDWeaponHud* this, double remaining, double duration) {
        J_S(J_SET(this->remaining, J_X(JAVA_MAX(0, remaining))));
        J_S(J_SET(this->duration, J_X(JAVA_MAX(0, duration))));
}


void GDWeaponHud_flash(GDWeaponHud* this, int64_t now, bool empty) {
        J_S(J_SET(this->flashUntil, J_X(now + ((int64_t) J_F(GDWeaponHud_FLASH_MILLIS)))));
        J_S(J_SET(this->flashColor, J_X((empty ? J_F(GDWeaponHud_LOW) : J_F(GDWeaponHud_TEXT)))));
}


void GDWeaponHud_paint(GDWeaponHud* this, Graphics* graphics, int32_t x, int32_t y, int64_t now) {
        if (J_X(J_F(this->selected) == 0)) {
            return;
        }
        J_VAR(GDWeaponHud_Slot*, slot, J_X(ArrayList_get(J_F(this->slots), J_X(J_F(this->selected) - 1))));
        int32_t color = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getColor)) java_virtual_method(c23_receiver, "getColor", "getColor()", (void*) &Graphics_getColor))(c23_receiver); })));
        int32_t accent = J_X(J_X((J_X(now < J_F(this->flashUntil)) ? J_F(this->flashColor) : J_X((J_X(J_X(J_F(slot->magazine) >= 0) && J_X(J_X(J_F(slot->magazine) * 4) <= J_F(slot->capacity))) ? J_F(GDWeaponHud_LOW) : J_F(GDWeaponHud_ACTIVE))))));
        J_S(GDSettingsDialog_box(graphics, x, y, J_F(this->width), J_F(this->height), J_F(GDWeaponHud_PANEL)));
        J_VAR(const char*, label, J_X((J_X(J_F(slot->magazine) < 0) ? "Unlimited" : J_X(({ auto jo1 = J_X(J_X(java_concat(java_string_of(J_F(slot->magazine)), " / "))); java_concat(jo1, java_string_of((J_X((J_X(J_F(slot->reserve) < 0) ? "Unlimited" : J_X(JAVA_BOX(J_F(slot->reserve)))))))); })))));
        J_S(GDSettingsDialog_text(graphics, J_F(slot->name), x + 8, J_X(y + J_X(J_F(this->height) / 6)), J_F(GDWeaponHud_TEXT)));
        J_S(GDSettingsDialog_text(graphics, label, x + 8, J_X(y + J_X(J_X(J_F(this->height) * 2) / 5)), accent));
        double fill = J_X(J_X((J_X(J_X(J_F(this->remaining) > 0.0) && J_X(J_F(this->duration) > 0.0)) ? J_X(JAVA_MAX(0, J_X(1.0 - J_X(J_F(this->remaining) / J_F(this->duration))))) : J_X((J_X(J_F(slot->magazine) < 0) ? 1 : J_X(J_X(((double) J_F(slot->magazine))) / J_F(slot->capacity)))))));
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, ((int32_t) 0xff000000u) | accent); }));
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_fillRect)) java_virtual_method(c23_receiver, "fillRect", "fillRect(int|int|int|int|)", (void*) &Graphics_fillRect))(c23_receiver, x + 8, J_X(y + J_X(J_X(J_F(this->height) * 11) / 20)), J_X(java_double_to_int32((J_X(((double) (J_X(J_F(this->width) - 16))) * fill)))), 4); }));
        for (int32_t i = 0; J_X(i < J_X(ArrayList_size(J_F(this->slots)))); i++) {
            int32_t at = 2 + 4 * i;
            int32_t left = J_X(J_X(x + J_L((*JAVA_AT(J_F(this->bounds), at)))));
            int32_t top = J_X(J_X(y + J_L((*JAVA_AT(J_F(this->bounds), at + 1)))));
            int32_t w = J_X(J_L((*JAVA_AT(J_F(this->bounds), at + 2))));
            int32_t h = J_X(J_L((*JAVA_AT(J_F(this->bounds), at + 3))));
            J_S(GDSettingsDialog_box(graphics, left, top, w, h, J_X((J_X(J_F(this->selected) == i + 1) ? accent : J_F(GDWeaponHud_DISABLED)))));
            J_S(({ auto jo2 = J_X(J_X((J_L((J_X(((GDWeaponHud_Slot*) J_X(ArrayList_get(J_F(this->slots), i)))))->locked) ? "-" : J_X(java_string_of(i + 1))))); GDSettingsDialog_text(graphics, jo2, left + w / 2 - 4, top + h / 2, J_X((J_X(J_F(this->selected) == i + 1) ? J_F(GDWeaponHud_PANEL) : J_F(GDWeaponHud_TEXT)))); }));
        }
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, color); }));
}


JAVA_REFS_OF(GDWeaponHud_Slot, nullptr, JAVA_FIELD_OFFSET(GDWeaponHud_Slot, name), JAVA_FIELD_OFFSET(GDWeaponHud_Slot, magazine), JAVA_FIELD_OFFSET(GDWeaponHud_Slot, capacity), JAVA_FIELD_OFFSET(GDWeaponHud_Slot, reserve), JAVA_FIELD_OFFSET(GDWeaponHud_Slot, locked), -1);


static void GDWeaponHud_Slot_staticInitBody(void) {
}

void GDWeaponHud_Slot_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDWeaponHud$Slot", GDWeaponHud_Slot_staticInitBody);
}

void GDWeaponHud_Slot_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDWeaponHud_Slot", nullptr);
    java_register_class_name("GDWeaponHud_Slot", "org.allbinary.game.canvas.GDWeaponHud$Slot");
    java_register_method("GDWeaponHud_Slot", "<new>", (void*) GDWeaponHud_Slot_new);
    registered = true;
}

static void GDWeaponHud_Slot_initFields(GDWeaponHud_Slot* this) {
        J_S(J_SET(this->name, ""));
        
        
        
        
}

void GDWeaponHud_Slot_init(GDWeaponHud_Slot* this) {
    GDWeaponHud_Slot_register();
    GDWeaponHud_Slot_staticInit();
    GDWeaponHud_Slot_initFields(this);
}

GDWeaponHud_Slot* GDWeaponHud_Slot_new(void) {
    GDWeaponHud_Slot* this = JAVA_NEW(GDWeaponHud_Slot);
    GDWeaponHud_Slot_init(this);
    return this;
}

