// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDCharacterSelector.h"
#include "javax/microedition/lcdui/Font.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layer/GDWorldImage.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSettingsDialog.h")
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("javax/microedition/lcdui/Image.h")
#include "javax/microedition/lcdui/Image.h"
#endif
#if __has_include("javax/microedition/lcdui/Image.h")
#include "javax/microedition/lcdui/Image.h"
#endif
#if __has_include("org/allbinary/game/layer/Image.h")
#include "org/allbinary/game/layer/Image.h"
#endif
#if __has_include("org/allbinary/game/layer/Image.h")
#include "org/allbinary/game/layer/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("javax/microedition/lcdui/Image.h")
#include "javax/microedition/lcdui/Image.h"
#endif
#if __has_include("javax/microedition/lcdui/Image.h")
#include "javax/microedition/lcdui/Image.h"
#endif
#if __has_include("org/allbinary/game/layer/Image.h")
#include "org/allbinary/game/layer/Image.h"
#endif
#if __has_include("org/allbinary/game/layer/Image.h")
#include "org/allbinary/game/layer/Image.h"
#endif


typedef struct GDCharacterSelector_Card GDCharacterSelector_Card;
struct GDCharacterSelector_Card {
    const char* id;
    const char* name;
    const char* description;
    const char* animation;
    int32_t* stats;
    GDWorldImage** images;
    bool locked;
    int32_t price;
};
extern const JavaRefs GDCharacterSelector_Card_refs;


GDCharacterSelector_Card* GDCharacterSelector_Card_new(const char* id, const char* name, const char* description, const char* animation);
    
void GDCharacterSelector_Card_init(GDCharacterSelector_Card* this, const char* id, const char* name, const char* description, const char* animation);
#define GDCharacterSelector_Card_new4 GDCharacterSelector_Card_new
#define GDCharacterSelector_Card_init4 GDCharacterSelector_Card_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDCharacterSelector_Card_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDCharacterSelector_Card_register(void);

    
GDCharacterSelector* GDCharacterSelector_EMPTY;
JAVA_REFS_OF(GDCharacterSelector, nullptr, JAVA_FIELD_OFFSET(GDCharacterSelector, cards), JAVA_FIELD_OFFSET(GDCharacterSelector, labels), JAVA_FIELD_OFFSET(GDCharacterSelector, bounds), JAVA_FIELD_OFFSET(GDCharacterSelector, animations), JAVA_FIELD_OFFSET(GDCharacterSelector, focused), JAVA_FIELD_OFFSET(GDCharacterSelector, selected), JAVA_FIELD_OFFSET(GDCharacterSelector, lockedChoice), JAVA_FIELD_OFFSET(GDCharacterSelector, selectedFrame), JAVA_FIELD_OFFSET(GDCharacterSelector, lockedFrame), JAVA_FIELD_OFFSET(GDCharacterSelector, inputFrame), -1);




static int32_t GDCharacterSelector_find(GDCharacterSelector* this, const char* id);

static void GDCharacterSelector_add(GDCharacterSelector* this, GDInstructionState* state, GDCharacterSelector_Card* card);

static void GDCharacterSelector_confirm(GDCharacterSelector* this, GDCharacterSelector_Card* card, int64_t frame);

static void GDCharacterSelector_input(GDCharacterSelector* this, GDInstructionState* state, GDGameLayer* layer);





static void GDCharacterSelector_button(Graphics* g, int32_t* bounds, int32_t index, int32_t x, int32_t y, const char* label);


static void GDCharacterSelector_staticInitBody(void) {
    J_S(J_SET(GDCharacterSelector_EMPTY, J_X(GDCharacterSelector_new(J_X(JAVA_ARRAY_NEW(const char*, 0)), J_X(JAVA_ARRAY_NEW(int32_t, 0)), J_X(JAVA_ARRAY_NEW(const char**, 0))))));
}

void GDCharacterSelector_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDCharacterSelector", GDCharacterSelector_staticInitBody);
}

void GDCharacterSelector_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDCharacterSelector", nullptr);
    java_register_class_name("GDCharacterSelector", "org.allbinary.game.canvas.GDCharacterSelector");
    java_register_method("GDCharacterSelector", "reset", (void*) GDCharacterSelector_reset);
    java_register_method("GDCharacterSelector", "reset()", (void*) GDCharacterSelector_reset);
    java_register_method("GDCharacterSelector", "reset@1", (void*) GDCharacterSelector_reset);
    java_register_method("GDCharacterSelector", "find", (void*) GDCharacterSelector_find);
    java_register_method("GDCharacterSelector", "find(String|)", (void*) GDCharacterSelector_find);
    java_register_method("GDCharacterSelector", "find@2", (void*) GDCharacterSelector_find);
    java_register_method("GDCharacterSelector", "add", (void*) GDCharacterSelector_add);
    java_register_method("GDCharacterSelector", "add(GDInstructionState|GDCharacterSelector_Card|)", (void*) GDCharacterSelector_add);
    java_register_method("GDCharacterSelector", "add@3", (void*) GDCharacterSelector_add);
    java_register_method("GDCharacterSelector", "confirm", (void*) GDCharacterSelector_confirm);
    java_register_method("GDCharacterSelector", "confirm(GDCharacterSelector_Card|long|)", (void*) GDCharacterSelector_confirm);
    java_register_method("GDCharacterSelector", "confirm@3", (void*) GDCharacterSelector_confirm);
    java_register_method("GDCharacterSelector", "input", (void*) GDCharacterSelector_input);
    java_register_method("GDCharacterSelector", "input(GDInstructionState|GDGameLayer|)", (void*) GDCharacterSelector_input);
    java_register_method("GDCharacterSelector", "input@3", (void*) GDCharacterSelector_input);
    java_register_method("GDCharacterSelector", "process", (void*) GDCharacterSelector_process);
    java_register_method("GDCharacterSelector", "process(GDInstruction|GDGameLayer|String|)", (void*) GDCharacterSelector_process);
    java_register_method("GDCharacterSelector", "process@4", (void*) GDCharacterSelector_process);
    java_register_method("GDCharacterSelector", "selected", (void*) GDCharacterSelector_selected);
    java_register_method("GDCharacterSelector", "selected()", (void*) GDCharacterSelector_selected);
    java_register_method("GDCharacterSelector", "selected@1", (void*) GDCharacterSelector_selected);
    java_register_method("GDCharacterSelector", "lockedChoice", (void*) GDCharacterSelector_lockedChoice);
    java_register_method("GDCharacterSelector", "lockedChoice()", (void*) GDCharacterSelector_lockedChoice);
    java_register_method("GDCharacterSelector", "lockedChoice@1", (void*) GDCharacterSelector_lockedChoice);
    java_register_method("GDCharacterSelector", "focused", (void*) GDCharacterSelector_focused);
    java_register_method("GDCharacterSelector", "focused()", (void*) GDCharacterSelector_focused);
    java_register_method("GDCharacterSelector", "focused@1", (void*) GDCharacterSelector_focused);
    java_register_method("GDCharacterSelector", "paint", (void*) GDCharacterSelector_paint);
    java_register_method("GDCharacterSelector", "paint(Graphics|int|int|)", (void*) GDCharacterSelector_paint);
    java_register_method("GDCharacterSelector", "paint@4", (void*) GDCharacterSelector_paint);
    registered = true;
}

static void GDCharacterSelector_initFields(GDCharacterSelector* this) {
    J_S(J_SET(this->cards, J_X(ArrayList_new())));
    
    
    
    
    J_S(J_SET(this->selected, ""));
    J_S(J_SET(this->lockedChoice, ""));
    J_S(J_SET(this->selectedFrame, ((int64_t) (-1))));
    J_S(J_SET(this->lockedFrame, ((int64_t) (-1))));
    J_S(J_SET(this->inputFrame, ((int64_t) (-1))));
}


void GDCharacterSelector_init(GDCharacterSelector* this, const char** labels, int32_t* bounds, const char*** animations) {
    GDCharacterSelector_register();
    GDCharacterSelector_staticInit();
    GDCharacterSelector_initFields(this);
        J_S(J_SET(this->labels, labels));
        J_S(J_SET(this->bounds, bounds));
        J_S(J_SET(this->animations, animations));
}

GDCharacterSelector* GDCharacterSelector_new(const char** labels, int32_t* bounds, const char*** animations) {
    GDCharacterSelector* this = JAVA_NEW(GDCharacterSelector);
    GDCharacterSelector_init(this, labels, bounds, animations);
    return this;
}


void GDCharacterSelector_reset(GDCharacterSelector* this) {
        J_S(ArrayList_clear(J_F(this->cards)));
        J_S(J_SET(this->focused, 0));
        J_S(J_SET(this->selected, ""));
        J_S(J_SET(this->lockedChoice, ""));
        J_S(J_SET(this->selectedFrame, ((int64_t) (-1))));
        J_S(J_SET(this->lockedFrame, ((int64_t) (-1))));
        J_S(J_SET(this->inputFrame, ((int64_t) (-1))));
}


static int32_t GDCharacterSelector_find(GDCharacterSelector* this, const char* id) {
        for (int32_t index = 0; J_X(index < J_X(ArrayList_size(J_F(this->cards)))); index++) {
            if (J_X(java_string_equals(id, J_L((J_X(((GDCharacterSelector_Card*) J_X(ArrayList_get(J_F(this->cards), index)))))->id)))) {
                return index;
            }
        }
        return -1;
}


// throws Exception
static void GDCharacterSelector_add(GDCharacterSelector* this, GDInstructionState* state, GDCharacterSelector_Card* card) {
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->animations)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(const char**, frames, java_iterator_7 == nullptr ? J_F(((const char***) java_iterable_7)[java_index_7]) : (const char**) java_iterator_next(java_iterator_7));
            if (J_X(J_X(J_X(java_array_length(frames)) > 1) && J_X(java_object_equals(J_F((*JAVA_AT(frames, 0))), JAVA_BOX(J_F(card->animation)))))) {
                J_S(J_SET(card->images, J_X(JAVA_ARRAY_NEW(GDWorldImage*, J_X(J_X(java_array_length(frames)) - 1)))));
                for (int32_t i = 1; J_X(i < J_X(java_array_length(frames))); i++) {
                    J_S(({ auto jo1 = J_X(J_F(card->images)); J_SET((*JAVA_AT(jo1, i - 1)), J_L((*JAVA_AT(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_worldImage)) java_virtual_method(c23_receiver, "worldImage", "worldImage(String|)", (void*) &GDInstructionState_worldImage))(c23_receiver, J_F((*JAVA_AT(frames, i)))); })), 0)))); }));
                }
                break;
            }
            }
        }
        int32_t index = J_X(J_X(GDCharacterSelector_find(this, J_F(card->id))));
        if (index < 0) {
            J_S(ArrayList_add(J_F(this->cards), card));
        } else {
            J_S(ArrayList_set(J_F(this->cards), index, card));
        }
}


static void GDCharacterSelector_confirm(GDCharacterSelector* this, GDCharacterSelector_Card* card, int64_t frame) {
        if (J_F(card->locked)) {
            J_S(J_SET(this->lockedChoice, J_F(card->id)));
            J_S(J_SET(this->lockedFrame, frame));
        } else {
            J_S(J_SET(this->selected, J_F(card->id)));
            J_S(J_SET(this->selectedFrame, frame));
        }
}


static void GDCharacterSelector_input(GDCharacterSelector* this, GDInstructionState* state, GDGameLayer* layer) {
        int64_t frame = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); })));
        if (J_X(J_X(J_X(J_F(this->inputFrame) == frame) || J_X(ArrayList_isEmpty(J_F(this->cards)))) || J_X(!J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_isVisible)) java_virtual_method(c23_receiver, "isVisible", "isVisible()", (void*) &AllBinaryLayer_isVisible))(c23_receiver); }))))) {
            return;
        }
        J_S(J_SET(this->inputFrame, frame));
        int32_t hit = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_titleHit)) java_virtual_method(c23_receiver, "titleHit", "titleHit(GDGameLayer|int[]|)", (void*) &GDInstructionState_titleHit))(c23_receiver, layer, J_F(this->bounds)); })));
        if (J_X(J_X(hit == 0 || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Left"); }))) || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "a"); })))) {
            J_S(J_SET(this->focused, J_X(({ auto jo2 = J_X((J_X(J_X(({ auto jo3 = J_X(J_F(this->focused)); jo3 + J_X(ArrayList_size(J_F(this->cards))); })) - 1))); java_int32_remainder(jo2, J_X(ArrayList_size(J_F(this->cards)))); }))));
        } else if (J_X(J_X(hit == 1 || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Right"); }))) || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "d"); })))) {
            J_S(J_SET(this->focused, J_X(({ auto jo1 = J_X((J_X(J_F(this->focused) + 1))); java_int32_remainder(jo1, J_X(ArrayList_size(J_F(this->cards)))); }))));
        }
        if (J_X(J_X(J_X(hit == 2 || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Return"); }))) || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Space"); }))) || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "NumpadReturn"); })))) {
            J_S(GDCharacterSelector_confirm(this, J_X(ArrayList_get(J_F(this->cards), J_F(this->focused))), frame));
        }
}


// throws Exception
bool GDCharacterSelector_process(GDCharacterSelector* this, GDInstruction* data, GDGameLayer* layer, const char* operation) {
        int64_t frame = J_X(J_X(({ void* c23_receiver = (void*) (J_F(data->base.state)); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); })));
        if (J_X(J_X(java_string_equals("WasItemSelected", operation)) || J_X(java_string_equals("WasLockedItemChosen", operation)))) {
            J_S(GDCharacterSelector_input(this, J_F(data->base.state), layer));
            return J_X(J_X(((bool) (J_X(java_string_equals("WasItemSelected", operation)) ? J_X(J_F(this->selectedFrame) == frame) : J_X(J_F(this->lockedFrame) == frame)))));
        }
        J_VAR(const char*, id, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 1); }))); })));
        if (J_X(java_string_equals("AddItem", operation))) {
            J_S(({ auto jo1 = J_X(J_F(data->base.state)); GDCharacterSelector_add(this, jo1, J_X(({ GDCharacterSelector_Card_staticInit(); auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 2); }))); }))); auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 3); }))); }))); GDCharacterSelector_Card_new(id, jo2, jo3, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 4); }))); }))); }))); }));
            return true;
        }
        int32_t index = J_X(J_X(GDCharacterSelector_find(this, id)));
        if (index < 0) {
            return false;
        }
        J_VAR(GDCharacterSelector_Card*, card, J_X(ArrayList_get(J_F(this->cards), index)));
        {
            J_VAR(const char*, c23Text1, operation);
            switch (J_X((J_X(java_string_equals(c23Text1, "SetItemStats")) ? 0 : J_X((J_X(java_string_equals(c23Text1, "LockItem")) ? 1 : J_X((J_X(java_string_equals(c23Text1, "SelectItem")) ? 2 : J_X((J_X(java_string_equals(c23Text1, "FocusItem")) ? 3 : J_X((J_X(java_string_equals(c23Text1, "ChooseItem")) ? 4 : J_X((J_X(java_string_equals(c23Text1, "IsItemLocked")) ? 5 : -1))))))))))))) {
                case 0:
                    for (int32_t i = 0; J_X(i < J_X(java_array_length(J_F(card->stats)))); i++) {
                        J_S(({ auto jo4 = J_X(J_F(card->stats)); J_SET((*JAVA_AT(jo4, i)), J_X(JAVA_MAX(0, J_X(JAVA_MIN(100, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, i + 2); }))))))))))); }));
                    }
                    break;
                case 1:
                    J_S(J_SET(card->locked, J_X(J_X(java_string_equalsIgnoreCase("yes", J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 2); })))) || J_X(java_string_equalsIgnoreCase("true", J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 2); })))))));
                    J_S(J_SET(card->price, J_X(java_double_to_int32(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 3); }))))));
                    break;
                case 2:
                    J_S(J_SET(this->selected, id));
                    J_S(J_SET(this->focused, index));
                    break;
                case 3:
                    J_S(J_SET(this->focused, index));
                    break;
                case 4:
                    J_S(GDCharacterSelector_confirm(this, card, frame));
                    break;
                case 5:
                    return J_X(J_F(card->locked));
                default:
                    return false;
            }
        }
        return true;
}


const char* GDCharacterSelector_selected(GDCharacterSelector* this) {
        return J_X(J_F(this->selected));
}


const char* GDCharacterSelector_lockedChoice(GDCharacterSelector* this) {
        return J_X(J_F(this->lockedChoice));
}


const char* GDCharacterSelector_focused(GDCharacterSelector* this) {
        return J_X(J_X((J_X(ArrayList_isEmpty(J_F(this->cards))) ? "" : J_L((J_X(((GDCharacterSelector_Card*) J_X(ArrayList_get(J_F(this->cards), J_F(this->focused))))))->id))));
}


static void GDCharacterSelector_button(Graphics* g, int32_t* bounds, int32_t index, int32_t x, int32_t y, const char* label) {
    GDCharacterSelector_staticInit();
        int32_t start = 2 + index * 4;
        int32_t left = J_X(J_X(x + J_F((*JAVA_AT(bounds, start)))));
        int32_t top = J_X(J_X(y + J_F((*JAVA_AT(bounds, start + 1)))));
        int32_t width = J_X(J_F((*JAVA_AT(bounds, start + 2))));
        int32_t height = J_X(J_F((*JAVA_AT(bounds, start + 3))));
        J_S(GDSettingsDialog_box(g, left, top, width, height, 0x3967a0));
        J_S(GDSettingsDialog_center(g, label, left + width / 2, top + height / 2));
}


void GDCharacterSelector_paint(GDCharacterSelector* this, Graphics* g, int32_t x, int32_t y) {
        if (J_X(ArrayList_isEmpty(J_F(this->cards)))) {
            return;
        }
        J_VAR(Font*, original, J_X(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_getFont)) java_virtual_method(c23_receiver, "getFont", "getFont()", (void*) &Graphics_getFont))(c23_receiver); })));
        int32_t color = J_X(J_X(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_getColor)) java_virtual_method(c23_receiver, "getColor", "getColor()", (void*) &Graphics_getColor))(c23_receiver); })));
        {
        JAVA_TRY_BEGIN(jtry1);
        if (setjmp(jtry1.jumpBuffer) == 0) {
            int32_t center = J_X(J_X(x + J_X(J_L((*JAVA_AT(J_F(this->bounds), 0))) / 2)));
            J_S(GDSettingsDialog_box(g, x, y, J_L((*JAVA_AT(J_F(this->bounds), 0))), J_L((*JAVA_AT(J_F(this->bounds), 1))), 0x14263e));
            J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, J_X(Font_getFont(J_LS(Font_staticInit(), Font_FACE_SYSTEM), J_LS(Font_staticInit(), Font_STYLE_BOLD), 32))); }));
            J_S(GDSettingsDialog_center(g, J_L((*JAVA_AT(J_F(this->labels), 0))), center, y + 66));
            for (int32_t delta = -1; delta <= 1; delta++) {
                if (J_X(J_X(JAVA_ABS(delta)) >= J_X(ArrayList_size(J_F(this->cards))))) {
                    continue;
                }
                J_VAR(GDCharacterSelector_Card*, card, J_X(ArrayList_get(J_F(this->cards), J_X(({ auto jo1 = J_X(J_X(J_F(this->focused) + delta)); java_math_floorMod(jo1, J_X(ArrayList_size(J_F(this->cards)))); })))));
                int32_t mid = center + delta * 258;
                int32_t top = J_X(J_X(y + 128 + J_X(28 * J_X(JAVA_ABS(delta)))));
                int32_t width = (delta == 0 ? 268 : 190);
                int32_t height = (delta == 0 ? 362 : 304);
                J_S(GDSettingsDialog_box(g, mid - width / 2 - 3, top - 3, width + 6, height + 6, (delta == 0 ? 0xe9c064 : 0x344869)));
                J_S(GDSettingsDialog_box(g, mid - width / 2, top, width, height, 0x223957));
                if (J_X(J_X(java_array_length(J_F(card->images))) > 0)) {
                    J_VAR(GDWorldImage*, image, J_X(({ auto jo2 = J_X(J_F(card->images)); J_L((*JAVA_AT(jo2, J_X(((int32_t) (J_X(({ auto jo3 = J_X((J_X(J_X(java_current_time_millis()) / 120LL))); java_int64_remainder(jo3, ((int64_t) J_X(java_array_length(J_F(card->images))))); })))))))); })));
                    int32_t size = (delta == 0 ? 128 : 92);
                    int32_t imageWidth = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (image); ((typeof(&GDWorldImage_getSource)) java_virtual_method(c23_receiver, "getSource", "getSource()", (void*) &GDWorldImage_getSource))(c23_receiver); }))); ((typeof(&Image_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &Image_getWidth))(c23_receiver); })));
                    int32_t imageHeight = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (image); ((typeof(&GDWorldImage_getSource)) java_virtual_method(c23_receiver, "getSource", "getSource()", (void*) &GDWorldImage_getSource))(c23_receiver); }))); ((typeof(&Image_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Image_getHeight))(c23_receiver); })));
                    int32_t largest = J_X(J_X(JAVA_MAX(1, J_X(JAVA_MAX(imageWidth, imageHeight)))));
                    int32_t w = J_X(J_X(java_int32_divide(imageWidth * size, largest)));
                    int32_t h = J_X(J_X(java_int32_divide(imageHeight * size, largest)));
                    J_S(({ void* c23_receiver = (void*) (image); ((typeof(&GDWorldImage_draw7)) java_virtual_method(c23_receiver, "draw@7", "draw(Graphics|int|int|int|int|int|)", (void*) &GDWorldImage_draw7))(c23_receiver, g, mid - w / 2, top + 20 + (size - h) / 2, 0, w, h); }));
                }
                J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, J_X(Font_getFont(J_LS(Font_staticInit(), Font_FACE_SYSTEM), J_LS(Font_staticInit(), Font_STYLE_BOLD), 21))); }));
                J_S(GDSettingsDialog_center(g, J_F(card->name), mid, top + height - 176));
                J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, J_X(Font_getFont(J_LS(Font_staticInit(), Font_FACE_SYSTEM), J_LS(Font_staticInit(), Font_STYLE_PLAIN), 15))); }));
                J_S(GDSettingsDialog_center(g, J_F(card->description), mid, top + height - 148));
                for (int32_t i = 0; J_X(i < J_X(java_array_length(J_F(card->stats)))); i++) {
                    int32_t row = top + height - 112 + 27 * i;
                    int32_t start = mid - width / 2 + 82;
                    J_S(GDSettingsDialog_center(g, J_L((*JAVA_AT(J_F(this->labels), i + 1))), mid - width / 2 + 44, row));
                    J_S(GDSettingsDialog_box(g, start, row - 5, width - 100, 10, 0x14263e));
                    J_S(GDSettingsDialog_box(g, start, row - 5, J_X(J_X((width - 100) * J_L((*JAVA_AT(J_F(card->stats), i)))) / 100), 10, 0x50d6bc));
                }
                if (J_X(J_F(card->locked) || J_X(java_string_equals(J_F(this->selected), J_F(card->id))))) {
                    J_S(GDSettingsDialog_center(g, J_X((J_F(card->locked) ? J_X(java_concat(J_X(java_concat(J_L((*JAVA_AT(J_F(this->labels), 6))), " ")), java_string_of(J_F(card->price)))) : J_L((*JAVA_AT(J_F(this->labels), 5))))), mid, top + height - 24));
                }
            }
            J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, J_X(Font_getFont(J_LS(Font_staticInit(), Font_FACE_SYSTEM), J_LS(Font_staticInit(), Font_STYLE_BOLD), 23))); }));
            J_S(GDCharacterSelector_button(g, J_F(this->bounds), 0, x, y, "<"));
            J_S(GDCharacterSelector_button(g, J_F(this->bounds), 1, x, y, ">"));
            J_S(GDCharacterSelector_button(g, J_F(this->bounds), 2, x, y, J_X((J_L((J_X(((GDCharacterSelector_Card*) J_X(ArrayList_get(J_F(this->cards), J_F(this->focused))))))->locked) ? J_L((*JAVA_AT(J_F(this->labels), 6))) : J_L((*JAVA_AT(J_F(this->labels), 4)))))));
        }
        java_try_leave(&jtry1);
        {
            J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, original); }));
            J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, color); }));
        }
        java_try_rethrow(&jtry1);
        }
}


JAVA_REFS_OF(GDCharacterSelector_Card, nullptr, JAVA_FIELD_OFFSET(GDCharacterSelector_Card, id), JAVA_FIELD_OFFSET(GDCharacterSelector_Card, name), JAVA_FIELD_OFFSET(GDCharacterSelector_Card, description), JAVA_FIELD_OFFSET(GDCharacterSelector_Card, animation), JAVA_FIELD_OFFSET(GDCharacterSelector_Card, stats), JAVA_FIELD_OFFSET(GDCharacterSelector_Card, images), JAVA_FIELD_OFFSET(GDCharacterSelector_Card, locked), JAVA_FIELD_OFFSET(GDCharacterSelector_Card, price), -1);

    

static void GDCharacterSelector_Card_staticInitBody(void) {
}

void GDCharacterSelector_Card_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDCharacterSelector$Card", GDCharacterSelector_Card_staticInitBody);
}

void GDCharacterSelector_Card_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDCharacterSelector_Card", nullptr);
    java_register_class_name("GDCharacterSelector_Card", "org.allbinary.game.canvas.GDCharacterSelector$Card");
    registered = true;
}

static void GDCharacterSelector_Card_initFields(GDCharacterSelector_Card* this) {
        
        
        
        
        J_S(J_SET(this->stats, J_X(JAVA_ARRAY_NEW(int32_t, 3))));
        J_S(J_SET(this->images, J_X(JAVA_ARRAY_NEW(GDWorldImage*, 0))));
        
        
}
    

    void GDCharacterSelector_Card_init(GDCharacterSelector_Card* this, const char* id, const char* name, const char* description, const char* animation) {
    GDCharacterSelector_Card_register();
    GDCharacterSelector_Card_staticInit();
        GDCharacterSelector_Card_initFields(this);
            J_S(J_SET(this->id, id));
            J_S(J_SET(this->name, name));
            J_S(J_SET(this->description, description));
            J_S(J_SET(this->animation, animation));
    }

    GDCharacterSelector_Card* GDCharacterSelector_Card_new(const char* id, const char* name, const char* description, const char* animation) {
        GDCharacterSelector_Card* this = JAVA_NEW(GDCharacterSelector_Card);
        GDCharacterSelector_Card_init(this, id, name, description, animation);
        return this;
    }

