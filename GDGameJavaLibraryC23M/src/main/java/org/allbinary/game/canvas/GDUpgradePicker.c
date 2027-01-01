// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDUpgradePicker.h"
#include "javax/microedition/lcdui/Font.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSettingsDialog.h")
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#endif


typedef struct GDUpgradePicker_Card GDUpgradePicker_Card;
struct GDUpgradePicker_Card {
    const char* id;
    const char* title;
    const char* description;
    const char* icon;
    const char* rarity;
    const char* badge;
    const char* stat;
};
extern const JavaRefs GDUpgradePicker_Card_refs;


GDUpgradePicker_Card* GDUpgradePicker_Card_new(const char* id, const char* title, const char* description, const char* icon, const char* rarity, const char* badge, const char* stat);
    
void GDUpgradePicker_Card_init(GDUpgradePicker_Card* this, const char* id, const char* title, const char* description, const char* icon, const char* rarity, const char* badge, const char* stat);
    
int32_t GDUpgradePicker_Card_color(GDUpgradePicker_Card* this);
#define GDUpgradePicker_Card_new7 GDUpgradePicker_Card_new
#define GDUpgradePicker_Card_init7 GDUpgradePicker_Card_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDUpgradePicker_Card_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDUpgradePicker_Card_register(void);

    
    
GDUpgradePicker* GDUpgradePicker_EMPTY;
JAVA_REFS_OF(GDUpgradePicker, nullptr, JAVA_FIELD_OFFSET(GDUpgradePicker, cards), JAVA_FIELD_OFFSET(GDUpgradePicker, originalTitle), JAVA_FIELD_OFFSET(GDUpgradePicker, originalSubtitle), JAVA_FIELD_OFFSET(GDUpgradePicker, originalRerollText), JAVA_FIELD_OFFSET(GDUpgradePicker, originalCount), JAVA_FIELD_OFFSET(GDUpgradePicker, spacing), JAVA_FIELD_OFFSET(GDUpgradePicker, pause), JAVA_FIELD_OFFSET(GDUpgradePicker, darken), JAVA_FIELD_OFFSET(GDUpgradePicker, escape), JAVA_FIELD_OFFSET(GDUpgradePicker, lastFrame), JAVA_FIELD_OFFSET(GDUpgradePicker, pickedFrame), JAVA_FIELD_OFFSET(GDUpgradePicker, rerollFrame), JAVA_FIELD_OFFSET(GDUpgradePicker, picked), JAVA_FIELD_OFFSET(GDUpgradePicker, focused), JAVA_FIELD_OFFSET(GDUpgradePicker, bounds), JAVA_FIELD_OFFSET(GDUpgradePicker, opened), JAVA_FIELD_OFFSET(GDUpgradePicker, previousScale), JAVA_FIELD_OFFSET(GDUpgradePicker, title), JAVA_FIELD_OFFSET(GDUpgradePicker, subtitle), JAVA_FIELD_OFFSET(GDUpgradePicker, rerollText), JAVA_FIELD_OFFSET(GDUpgradePicker, rerolls), -1);













static void GDUpgradePicker_layout(GDUpgradePicker* this, int32_t width, int32_t height);


static void GDUpgradePicker_description(Graphics* graphics, const char* text, int32_t center, int32_t y, int32_t width);


static void GDUpgradePicker_staticInitBody(void) {
    J_S(J_SET(GDUpgradePicker_EMPTY, J_X(GDUpgradePicker_new("", "", "", 0, 0, false, false, false))));
}

void GDUpgradePicker_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDUpgradePicker", GDUpgradePicker_staticInitBody);
}

void GDUpgradePicker_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDUpgradePicker", nullptr);
    java_register_class_name("GDUpgradePicker", "org.allbinary.game.canvas.GDUpgradePicker");
    java_register_method("GDUpgradePicker", "reset", (void*) GDUpgradePicker_reset);
    java_register_method("GDUpgradePicker", "reset()", (void*) GDUpgradePicker_reset);
    java_register_method("GDUpgradePicker", "reset@1", (void*) GDUpgradePicker_reset);
    java_register_method("GDUpgradePicker", "clear", (void*) GDUpgradePicker_clear);
    java_register_method("GDUpgradePicker", "clear()", (void*) GDUpgradePicker_clear);
    java_register_method("GDUpgradePicker", "clear@1", (void*) GDUpgradePicker_clear);
    java_register_method("GDUpgradePicker", "add", (void*) GDUpgradePicker_add);
    java_register_method("GDUpgradePicker", "add(String|String|String|String|String|String|String|)", (void*) GDUpgradePicker_add);
    java_register_method("GDUpgradePicker", "add@8", (void*) GDUpgradePicker_add);
    java_register_method("GDUpgradePicker", "count", (void*) GDUpgradePicker_count);
    java_register_method("GDUpgradePicker", "count()", (void*) GDUpgradePicker_count);
    java_register_method("GDUpgradePicker", "count@1", (void*) GDUpgradePicker_count);
    java_register_method("GDUpgradePicker", "isOpen", (void*) GDUpgradePicker_isOpen);
    java_register_method("GDUpgradePicker", "isOpen()", (void*) GDUpgradePicker_isOpen);
    java_register_method("GDUpgradePicker", "isOpen@1", (void*) GDUpgradePicker_isOpen);
    java_register_method("GDUpgradePicker", "rerolled", (void*) GDUpgradePicker_rerolled);
    java_register_method("GDUpgradePicker", "rerolled(long|)", (void*) GDUpgradePicker_rerolled);
    java_register_method("GDUpgradePicker", "rerolled@2", (void*) GDUpgradePicker_rerolled);
    java_register_method("GDUpgradePicker", "wasPicked", (void*) GDUpgradePicker_wasPicked);
    java_register_method("GDUpgradePicker", "wasPicked(long|)", (void*) GDUpgradePicker_wasPicked);
    java_register_method("GDUpgradePicker", "wasPicked@2", (void*) GDUpgradePicker_wasPicked);
    java_register_method("GDUpgradePicker", "picked", (void*) GDUpgradePicker_picked);
    java_register_method("GDUpgradePicker", "picked(long|String|)", (void*) GDUpgradePicker_picked);
    java_register_method("GDUpgradePicker", "picked@3", (void*) GDUpgradePicker_picked);
    java_register_method("GDUpgradePicker", "open", (void*) GDUpgradePicker_open);
    java_register_method("GDUpgradePicker", "open(GDInstructionState|)", (void*) GDUpgradePicker_open);
    java_register_method("GDUpgradePicker", "open@2", (void*) GDUpgradePicker_open);
    java_register_method("GDUpgradePicker", "close", (void*) GDUpgradePicker_close);
    java_register_method("GDUpgradePicker", "close(GDInstructionState|)", (void*) GDUpgradePicker_close);
    java_register_method("GDUpgradePicker", "close@2", (void*) GDUpgradePicker_close);
    java_register_method("GDUpgradePicker", "layout", (void*) GDUpgradePicker_layout);
    java_register_method("GDUpgradePicker", "layout(int|int|)", (void*) GDUpgradePicker_layout);
    java_register_method("GDUpgradePicker", "layout@3", (void*) GDUpgradePicker_layout);
    java_register_method("GDUpgradePicker", "input", (void*) GDUpgradePicker_input);
    java_register_method("GDUpgradePicker", "input(GDInstructionState|GDGameLayer|)", (void*) GDUpgradePicker_input);
    java_register_method("GDUpgradePicker", "input@3", (void*) GDUpgradePicker_input);
    java_register_method("GDUpgradePicker", "paint", (void*) GDUpgradePicker_paint);
    java_register_method("GDUpgradePicker", "paint(Graphics|int|int|int|int|)", (void*) GDUpgradePicker_paint);
    java_register_method("GDUpgradePicker", "paint@6", (void*) GDUpgradePicker_paint);
    registered = true;
}

static void GDUpgradePicker_initFields(GDUpgradePicker* this) {
    J_S(J_SET(this->cards, J_X(ArrayList_new())));
    
    
    
    
    
    
    
    
    J_S(J_SET(this->lastFrame, ((int64_t) (-1))));
    J_S(J_SET(this->pickedFrame, ((int64_t) (-1))));
    J_S(J_SET(this->rerollFrame, ((int64_t) (-1))));
    J_S(J_SET(this->picked, ""));
    
    J_S(J_SET(this->bounds, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    
    J_S(J_SET(this->previousScale, 1.0));
    
    
    
    
}


void GDUpgradePicker_init(GDUpgradePicker* this, const char* title, const char* subtitle, const char* rerollText, int32_t rerolls, int32_t spacing, bool pause, bool darken, bool escape) {
    GDUpgradePicker_register();
    GDUpgradePicker_staticInit();
    GDUpgradePicker_initFields(this);
        J_S(J_SET(this->originalTitle, title));
        J_S(J_SET(this->originalSubtitle, subtitle));
        J_S(J_SET(this->originalRerollText, rerollText));
        J_S(J_SET(this->originalCount, J_X(JAVA_MAX(0, rerolls))));
        J_S(J_SET(this->spacing, J_X(JAVA_MAX(0, spacing))));
        J_S(J_SET(this->pause, pause));
        J_S(J_SET(this->darken, darken));
        J_S(J_SET(this->escape, escape));
        J_S(((typeof(&GDUpgradePicker_reset)) java_virtual_method(this, "reset", "reset()", (void*) &GDUpgradePicker_reset))(this));
}

GDUpgradePicker* GDUpgradePicker_new(const char* title, const char* subtitle, const char* rerollText, int32_t rerolls, int32_t spacing, bool pause, bool darken, bool escape) {
    GDUpgradePicker* this = JAVA_NEW(GDUpgradePicker);
    GDUpgradePicker_init(this, title, subtitle, rerollText, rerolls, spacing, pause, darken, escape);
    return this;
}


void GDUpgradePicker_reset(GDUpgradePicker* this) {
        J_S(((typeof(&GDUpgradePicker_clear)) java_virtual_method(this, "clear", "clear()", (void*) &GDUpgradePicker_clear))(this));
        J_S(J_SET(this->title, J_F(this->originalTitle)));
        J_S(J_SET(this->subtitle, J_F(this->originalSubtitle)));
        J_S(J_SET(this->rerollText, J_F(this->originalRerollText)));
        J_S(J_SET(this->rerolls, J_F(this->originalCount)));
        J_S(J_SET(this->opened, false));
        J_S(J_SET(this->lastFrame, ((int64_t) (-1))));
        J_S(J_SET(this->pickedFrame, ((int64_t) (-1))));
        J_S(J_SET(this->rerollFrame, ((int64_t) (-1))));
        J_S(J_SET(this->picked, ""));
}


void GDUpgradePicker_clear(GDUpgradePicker* this) {
        J_S(ArrayList_clear(J_F(this->cards)));
        J_S(J_SET(this->focused, 0));
        J_S(J_SET(this->bounds, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
}


void GDUpgradePicker_add(GDUpgradePicker* this, const char* id, const char* title, const char* description, const char* icon, const char* rarity, const char* badge, const char* stat) {
        J_S(ArrayList_add(J_F(this->cards), J_X(GDUpgradePicker_Card_new(id, title, description, icon, rarity, badge, stat))));
}


int32_t GDUpgradePicker_count(GDUpgradePicker* this) {
        return J_X(J_X(ArrayList_size(J_F(this->cards))));
}


bool GDUpgradePicker_isOpen(GDUpgradePicker* this) {
        return J_X(J_F(this->opened));
}


bool GDUpgradePicker_rerolled(GDUpgradePicker* this, int64_t frame) {
        return J_X(J_X(J_F(this->rerollFrame) == frame));
}


bool GDUpgradePicker_wasPicked(GDUpgradePicker* this, int64_t frame) {
        return J_X(J_X(J_F(this->pickedFrame) == frame));
}


bool GDUpgradePicker_picked(GDUpgradePicker* this, int64_t frame, const char* id) {
        return J_X(J_X(J_X(((typeof(&GDUpgradePicker_wasPicked)) java_virtual_method(this, "wasPicked", "wasPicked(long|)", (void*) &GDUpgradePicker_wasPicked))(this, frame)) && J_X(java_string_equals(J_F(this->picked), id))));
}


void GDUpgradePicker_open(GDUpgradePicker* this, GDInstructionState* state) {
        if (J_X(J_X(!J_F(this->opened)) && J_F(this->pause))) {
            J_S(J_SET(this->previousScale, J_F(state->timeScale)));
            J_S(J_SET(state->timeScale, 0.0));
        }
        J_S(J_SET(this->opened, true));
        J_S(J_SET(this->lastFrame, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); }))));
        J_S(J_SET(this->focused, 0));
}


void GDUpgradePicker_close(GDUpgradePicker* this, GDInstructionState* state) {
        if (J_X(J_F(this->opened) && J_F(this->pause))) {
            J_S(J_SET(state->timeScale, J_F(this->previousScale)));
        }
        J_S(J_SET(this->opened, false));
}


static void GDUpgradePicker_layout(GDUpgradePicker* this, int32_t width, int32_t height) {
        int32_t count = J_X(J_X(ArrayList_size(J_F(this->cards))));
        int32_t length = 2 + 4 * (count + 1);
        if (J_X(J_X(J_X(J_X(java_array_length(J_F(this->bounds))) == length) && J_X(J_L((*JAVA_AT(J_F(this->bounds), 0))) == width)) && J_X(J_L((*JAVA_AT(J_F(this->bounds), 1))) == height))) {
            return;
        }
        J_S(J_SET(this->bounds, J_X(JAVA_ARRAY_NEW(int32_t, length))));
        J_S(J_SET((*JAVA_AT(J_F(this->bounds), 0)), width));
        J_S(J_SET((*JAVA_AT(J_F(this->bounds), 1)), height));
        int32_t gap = J_X(J_X(JAVA_MIN(J_F(this->spacing), J_X(java_int32_divide(width, (3 * (count + 1)))))));
        int32_t cardWidth = J_X(J_X(JAVA_DIVIDE((width - (count + 1) * gap), J_X(JAVA_MAX(1, count)))));
        for (int32_t i = 0; i < count; i++) {
            int32_t start = 2 + 4 * i;
            J_S(J_SET((*JAVA_AT(J_F(this->bounds), start)), gap + i * (cardWidth + gap)));
            J_S(J_SET((*JAVA_AT(J_F(this->bounds), start + 1)), height / 5));
            J_S(J_SET((*JAVA_AT(J_F(this->bounds), start + 2)), cardWidth));
            J_S(J_SET((*JAVA_AT(J_F(this->bounds), start + 3)), height * 3 / 5));
        }
        J_S(J_SET((*JAVA_AT(J_F(this->bounds), length - 4)), width / 3));
        J_S(J_SET((*JAVA_AT(J_F(this->bounds), length - 3)), height * 5 / 6));
        J_S(J_SET((*JAVA_AT(J_F(this->bounds), length - 2)), width / 3));
        J_S(J_SET((*JAVA_AT(J_F(this->bounds), length - 1)), height / 8));
}


void GDUpgradePicker_input(GDUpgradePicker* this, GDInstructionState* state, GDGameLayer* layer) {
        int64_t frame = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); })));
        if (J_X(J_X(J_X(J_X(!J_F(this->opened)) || J_X(J_F(this->lastFrame) == frame)) || J_X(ArrayList_isEmpty(J_F(this->cards)))) || J_X(!J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_isVisible)) java_virtual_method(c23_receiver, "isVisible", "isVisible()", (void*) &AllBinaryLayer_isVisible))(c23_receiver); }))))) {
            return;
        }
        J_S(J_SET(this->lastFrame, frame));
        J_S(GDUpgradePicker_layout(this, J_L(J_F(layer->gdObject)->width), J_L(J_F(layer->gdObject)->height)));
        int32_t hit = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_titleHit)) java_virtual_method(c23_receiver, "titleHit", "titleHit(GDGameLayer|int[]|)", (void*) &GDInstructionState_titleHit))(c23_receiver, layer, J_F(this->bounds)); })));
        int32_t count = J_X(J_X(ArrayList_size(J_F(this->cards))));
        if (J_X(J_F(this->escape) && J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Escape"); })))) {
            J_S(((typeof(&GDUpgradePicker_close)) java_virtual_method(this, "close", "close(GDInstructionState|)", (void*) &GDUpgradePicker_close))(this, state));
            return;
        }
        int32_t selection = hit;
        if (selection < 0) {
            for (int32_t i = 0; J_X(i < J_X(JAVA_MIN(4, count))); i++) {
                if (J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, J_X(java_concat("Num", java_string_of((i + 1))))); }))) {
                    selection = i;
                    break;
                }
            }
        }
        if (J_X(J_X(J_F(this->rerolls) > 0) && (J_X(hit == count || (J_X(selection < 0 && J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "r"); })))))))) {
            this->rerolls--;
            J_S(J_SET(this->rerollFrame, frame));
            return;
        }
        if (selection < 0) {
            if (J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Right"); })) || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "d"); })))) {
                J_S(J_SET(this->focused, J_X(java_int32_remainder((J_X(J_F(this->focused) + 1)), count))));
            } else if (J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Left"); })) || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "a"); })))) {
                J_S(J_SET(this->focused, J_X(java_int32_remainder((J_X(J_X(J_F(this->focused) + count) - 1)), count))));
            }
            if (J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Space"); })) || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Return"); })))) {
                J_S(selection = J_F(this->focused));
            }
        }
        if (selection >= 0 && selection < count) {
            J_S(J_SET(this->picked, J_L((J_X(((GDUpgradePicker_Card*) J_X(ArrayList_get(J_F(this->cards), selection)))))->id)));
            J_S(J_SET(this->pickedFrame, frame));
            J_S(((typeof(&GDUpgradePicker_close)) java_virtual_method(this, "close", "close(GDInstructionState|)", (void*) &GDUpgradePicker_close))(this, state));
        }
}


static void GDUpgradePicker_description(Graphics* graphics, const char* text, int32_t center, int32_t y, int32_t width) {
    GDUpgradePicker_staticInit();
        J_VAR(Font*, font, J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getFont)) java_virtual_method(c23_receiver, "getFont", "getFont()", (void*) &Graphics_getFont))(c23_receiver); })));
        int32_t start = 0;
        for (int32_t row = 0; J_X(row < 3 && J_X(start < J_X(((int32_t) strlen(text))))); row++) {
            int32_t end = J_X(J_X(((int32_t) strlen(text))));
            while (J_X(end > start + 1 && J_X(J_X(({ void* c23_receiver = (void*) (font); ((typeof(&Font_stringWidth)) java_virtual_method(c23_receiver, "stringWidth", "stringWidth(String|)", (void*) &Font_stringWidth))(c23_receiver, J_X(java_substring(text, start, end))); })) > width))) {
                end--;
            }
            if (J_X(end < J_X(((int32_t) strlen(text))))) {
                int32_t space = J_X(J_X(java_string_lastIndexOf(text, u' ', end)));
                if (space > start) {
                    end = space;
                }
            }
            J_S(GDSettingsDialog_center(graphics, J_X(java_substring(text, start, end)), center, J_X(y + J_X(row * J_X(({ void* c23_receiver = (void*) (font); ((typeof(&Font_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Font_getHeight))(c23_receiver); }))))));
            start = end;
            while (J_X(J_X(start < J_X(((int32_t) strlen(text)))) && J_X(J_X(java_string_charAt(text, start)) == u' '))) {
                start++;
            }
        }
}


void GDUpgradePicker_paint(GDUpgradePicker* this, Graphics* graphics, int32_t x, int32_t y, int32_t width, int32_t height) {
        if (J_X(J_X(J_X(!J_F(this->opened)) || width <= 0) || height <= 0)) {
            return;
        }
        J_S(GDUpgradePicker_layout(this, width, height));
        J_VAR(Font*, font, J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getFont)) java_virtual_method(c23_receiver, "getFont", "getFont()", (void*) &Graphics_getFont))(c23_receiver); })));
        int32_t color = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getColor)) java_virtual_method(c23_receiver, "getColor", "getColor()", (void*) &Graphics_getColor))(c23_receiver); })));
        {
        JAVA_TRY_BEGIN(jtry1);
        if (setjmp(jtry1.jumpBuffer) == 0) {
            if (J_F(this->darken)) {
                J_S(GDSettingsDialog_box(graphics, x, y, width, height, 0x141a30));
            }
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, J_X(Font_getFont(J_LS(Font_staticInit(), Font_FACE_SYSTEM), J_LS(Font_staticInit(), Font_STYLE_BOLD), J_X(JAVA_MAX(12, height / 16))))); }));
            J_S(GDSettingsDialog_center(graphics, J_F(this->title), x + width / 2, y + height / 15));
            J_VAR(Font*, regular, J_X(Font_getFont(J_LS(Font_staticInit(), Font_FACE_SYSTEM), J_LS(Font_staticInit(), Font_STYLE_PLAIN), J_X(JAVA_MAX(10, height / 30)))));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, regular); }));
            J_S(GDSettingsDialog_center(graphics, J_F(this->subtitle), x + width / 2, y + height / 7));
            for (int32_t i = 0; J_X(i < J_X(ArrayList_size(J_F(this->cards)))); i++) {
                J_VAR(GDUpgradePicker_Card*, card, J_X(ArrayList_get(J_F(this->cards), i)));
                int32_t offset = 2 + 4 * i;
                int32_t left = J_X(J_X(x + J_L((*JAVA_AT(J_F(this->bounds), offset)))));
                int32_t top = J_X(J_X(y + J_L((*JAVA_AT(J_F(this->bounds), offset + 1)))));
                int32_t w = J_X(J_L((*JAVA_AT(J_F(this->bounds), offset + 2))));
                int32_t h = J_X(J_L((*JAVA_AT(J_F(this->bounds), offset + 3))));
                int32_t center = left + w / 2;
                J_S(GDSettingsDialog_box(graphics, left, top, w, h, J_X((J_X(i == J_F(this->focused)) ? 0xffffff : J_X(({ void* c23_receiver = (void*) (card); ((typeof(&GDUpgradePicker_Card_color)) java_virtual_method(c23_receiver, "color", "color()", (void*) &GDUpgradePicker_Card_color))(c23_receiver); }))))));
                J_S(GDSettingsDialog_box(graphics, left + 4, top + 4, w - 8, h - 8, J_X((J_X(i == J_F(this->focused)) ? 0x394575 : 0x283253))));
                J_S(({ auto jo1 = J_X(J_X(java_concat(J_X(java_concat(java_string_of((i + 1)), "  ")), J_F(card->rarity)))); GDSettingsDialog_text(graphics, jo1, left + 14, top + h / 10, J_X(({ void* c23_receiver = (void*) (card); ((typeof(&GDUpgradePicker_Card_color)) java_virtual_method(c23_receiver, "color", "color()", (void*) &GDUpgradePicker_Card_color))(c23_receiver); }))); }));
                J_S(GDSettingsDialog_center(graphics, J_F(card->badge), center, top + h / 4));
                J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, J_X(Font_getFont(J_LS(Font_staticInit(), Font_FACE_SYSTEM), J_LS(Font_staticInit(), Font_STYLE_BOLD), J_X(JAVA_MAX(11, J_X(JAVA_MIN(w / 10, h / 13))))))); }));
                J_S(GDSettingsDialog_center(graphics, J_F(card->title), center, top + h * 2 / 5));
                J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, regular); }));
                J_S(GDUpgradePicker_description(graphics, J_F(card->description), center, top + h * 11 / 20, w - 26));
                J_S(GDSettingsDialog_center(graphics, J_F(card->stat), center, top + h * 7 / 8));
            }
            int32_t button = J_X(J_X(J_X(java_array_length(J_F(this->bounds))) - 4));
            J_S(GDSettingsDialog_box(graphics, J_X(x + J_L((*JAVA_AT(J_F(this->bounds), button)))), J_X(y + J_L((*JAVA_AT(J_F(this->bounds), button + 1)))), J_L((*JAVA_AT(J_F(this->bounds), button + 2))), J_L((*JAVA_AT(J_F(this->bounds), button + 3))), J_X((J_X(J_F(this->rerolls) > 0) ? 0x395d90 : 0x3e4353))));
            J_S(GDSettingsDialog_center(graphics, J_X(java_concat(J_X(java_concat(J_X(java_concat(J_F(this->rerollText), " (")), java_string_of(J_F(this->rerolls)))), ")")), x + width / 2, J_X(J_X(y + J_L((*JAVA_AT(J_F(this->bounds), button + 1)))) + J_X(J_L((*JAVA_AT(J_F(this->bounds), button + 3))) / 2))));
        }
        java_try_leave(&jtry1);
        {
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, font); }));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, color); }));
        }
        java_try_rethrow(&jtry1);
        }
}


JAVA_REFS_OF(GDUpgradePicker_Card, nullptr, JAVA_FIELD_OFFSET(GDUpgradePicker_Card, id), JAVA_FIELD_OFFSET(GDUpgradePicker_Card, title), JAVA_FIELD_OFFSET(GDUpgradePicker_Card, description), JAVA_FIELD_OFFSET(GDUpgradePicker_Card, icon), JAVA_FIELD_OFFSET(GDUpgradePicker_Card, rarity), JAVA_FIELD_OFFSET(GDUpgradePicker_Card, badge), JAVA_FIELD_OFFSET(GDUpgradePicker_Card, stat), -1);

    
    

static void GDUpgradePicker_Card_staticInitBody(void) {
}

void GDUpgradePicker_Card_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDUpgradePicker$Card", GDUpgradePicker_Card_staticInitBody);
}

void GDUpgradePicker_Card_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDUpgradePicker_Card", nullptr);
    java_register_class_name("GDUpgradePicker_Card", "org.allbinary.game.canvas.GDUpgradePicker$Card");
    java_register_method("GDUpgradePicker_Card", "color", (void*) GDUpgradePicker_Card_color);
    java_register_method("GDUpgradePicker_Card", "color()", (void*) GDUpgradePicker_Card_color);
    java_register_method("GDUpgradePicker_Card", "color@1", (void*) GDUpgradePicker_Card_color);
    registered = true;
}

static void GDUpgradePicker_Card_initFields(GDUpgradePicker_Card* this) {
        
        
        
        
        
        
        
}
    

    void GDUpgradePicker_Card_init(GDUpgradePicker_Card* this, const char* id, const char* title, const char* description, const char* icon, const char* rarity, const char* badge, const char* stat) {
    GDUpgradePicker_Card_register();
    GDUpgradePicker_Card_staticInit();
        GDUpgradePicker_Card_initFields(this);
            J_S(J_SET(this->id, id));
            J_S(J_SET(this->title, title));
            J_S(J_SET(this->description, description));
            J_S(J_SET(this->icon, icon));
            J_S(J_SET(this->rarity, rarity));
            J_S(J_SET(this->badge, badge));
            J_S(J_SET(this->stat, stat));
    }

    GDUpgradePicker_Card* GDUpgradePicker_Card_new(const char* id, const char* title, const char* description, const char* icon, const char* rarity, const char* badge, const char* stat) {
        GDUpgradePicker_Card* this = JAVA_NEW(GDUpgradePicker_Card);
        GDUpgradePicker_Card_init(this, id, title, description, icon, rarity, badge, stat);
        return this;
    }
    

    int32_t GDUpgradePicker_Card_color(GDUpgradePicker_Card* this) {
            if (J_X(java_string_equalsIgnoreCase("Legendary", J_F(this->rarity)))) {
                return 0xffbd42;
            }
            if (J_X(java_string_equalsIgnoreCase("Epic", J_F(this->rarity)))) {
                return 0xc48aff;
            }
            if (J_X(java_string_equalsIgnoreCase("Rare", J_F(this->rarity)))) {
                return 0x61c9ff;
            }
            return 0x7be3b2;
    }

