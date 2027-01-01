// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDTitleMenu.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif


GDTitleMenu* GDTitleMenu_EMPTY;
JAVA_REFS_OF(GDTitleMenu, nullptr, JAVA_FIELD_OFFSET(GDTitleMenu, horizontal), JAVA_FIELD_OFFSET(GDTitleMenu, keyboard), JAVA_FIELD_OFFSET(GDTitleMenu, names), JAVA_FIELD_OFFSET(GDTitleMenu, disabled), JAVA_FIELD_OFFSET(GDTitleMenu, bounds), JAVA_FIELD_OFFSET(GDTitleMenu, selected), JAVA_FIELD_OFFSET(GDTitleMenu, clicked), JAVA_FIELD_OFFSET(GDTitleMenu, lastFrame), JAVA_FIELD_OFFSET(GDTitleMenu, focused), JAVA_FIELD_OFFSET(GDTitleMenu, initialized), JAVA_FIELD_OFFSET(GDTitleMenu, initialVisibility), -1);




static void GDTitleMenu_move(GDTitleMenu* this, int32_t step);






static void GDTitleMenu_staticInitBody(void) {
    J_S(J_SET(GDTitleMenu_EMPTY, J_X(GDTitleMenu_new(false, false, J_X(JAVA_ARRAY_NEW(const char*, 0)), J_X(JAVA_ARRAY_NEW(int32_t, 0))))));
}

void GDTitleMenu_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDTitleMenu", GDTitleMenu_staticInitBody);
}

void GDTitleMenu_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDTitleMenu", nullptr);
    java_register_class_name("GDTitleMenu", "org.allbinary.game.canvas.GDTitleMenu");
    java_register_method("GDTitleMenu", "clicked", (void*) GDTitleMenu_clicked);
    java_register_method("GDTitleMenu", "clicked()", (void*) GDTitleMenu_clicked);
    java_register_method("GDTitleMenu", "clicked@1", (void*) GDTitleMenu_clicked);
    java_register_method("GDTitleMenu", "move", (void*) GDTitleMenu_move);
    java_register_method("GDTitleMenu", "move(int|)", (void*) GDTitleMenu_move);
    java_register_method("GDTitleMenu", "move@2", (void*) GDTitleMenu_move);
    java_register_method("GDTitleMenu", "enable", (void*) GDTitleMenu_enable);
    java_register_method("GDTitleMenu", "enable(String|boolean|)", (void*) GDTitleMenu_enable);
    java_register_method("GDTitleMenu", "enable@3", (void*) GDTitleMenu_enable);
    java_register_method("GDTitleMenu", "show", (void*) GDTitleMenu_show);
    java_register_method("GDTitleMenu", "show(GDGameLayer|boolean|)", (void*) GDTitleMenu_show);
    java_register_method("GDTitleMenu", "show@3", (void*) GDTitleMenu_show);
    java_register_method("GDTitleMenu", "reset", (void*) GDTitleMenu_reset);
    java_register_method("GDTitleMenu", "reset(GDGameLayer|)", (void*) GDTitleMenu_reset);
    java_register_method("GDTitleMenu", "reset@2", (void*) GDTitleMenu_reset);
    java_register_method("GDTitleMenu", "input", (void*) GDTitleMenu_input);
    java_register_method("GDTitleMenu", "input(GDInstructionState|GDGameLayer|)", (void*) GDTitleMenu_input);
    java_register_method("GDTitleMenu", "input@3", (void*) GDTitleMenu_input);
    java_register_method("GDTitleMenu", "paint", (void*) GDTitleMenu_paint);
    java_register_method("GDTitleMenu", "paint(Graphics|int|int|)", (void*) GDTitleMenu_paint);
    java_register_method("GDTitleMenu", "paint@4", (void*) GDTitleMenu_paint);
    registered = true;
}

static void GDTitleMenu_initFields(GDTitleMenu* this) {
    
    
    
    
    
    
    J_S(J_SET(this->clicked, ""));
    J_S(J_SET(this->lastFrame, ((int64_t) (-1))));
    
    
    
}


void GDTitleMenu_init(GDTitleMenu* this, bool horizontal, bool keyboard, const char** names, int32_t* bounds) {
    GDTitleMenu_register();
    GDTitleMenu_staticInit();
    GDTitleMenu_initFields(this);
        J_S(J_SET(this->horizontal, horizontal));
        J_S(J_SET(this->keyboard, keyboard));
        J_S(J_SET(this->names, names));
        J_S(J_SET(this->disabled, J_X(JAVA_ARRAY_NEW(bool, J_X(java_array_length(names))))));
        J_S(J_SET(this->bounds, bounds));
}

GDTitleMenu* GDTitleMenu_new(bool horizontal, bool keyboard, const char** names, int32_t* bounds) {
    GDTitleMenu* this = JAVA_NEW(GDTitleMenu);
    GDTitleMenu_init(this, horizontal, keyboard, names, bounds);
    return this;
}


const char* GDTitleMenu_clicked(GDTitleMenu* this) {
        return J_X(J_F(this->clicked));
}


static void GDTitleMenu_move(GDTitleMenu* this, int32_t step) {
        for (int32_t i = 0; J_X(i < J_X(java_array_length(J_F(this->names)))); i++) {
            J_S(J_SET(this->selected, J_X(java_int32_remainder((J_X(J_X(J_F(this->selected) + step) + J_X(java_array_length(J_F(this->names))))), J_X(java_array_length(J_F(this->names)))))));
            if (J_X(!J_L((*JAVA_AT(J_F(this->disabled), J_F(this->selected)))))) {
                break;
            }
        }
}


void GDTitleMenu_enable(GDTitleMenu* this, const char* name, bool enabled) {
        for (int32_t i = 0; J_X(i < J_X(java_array_length(J_F(this->names)))); i++) {
            if (J_X(java_object_equals(J_L((*JAVA_AT(J_F(this->names), i))), JAVA_BOX(name)))) {
                J_S(J_SET((*JAVA_AT(J_F(this->disabled), i)), !enabled));
                if (J_X(!enabled && J_X(J_F(this->selected) == i))) {
                    J_S(GDTitleMenu_move(this, 1));
                }
            }
        }
}


void GDTitleMenu_show(GDTitleMenu* this, GDGameLayer* layer, bool visible) {
        if (J_X(!J_F(this->initialized))) {
            J_S(J_SET(this->initialVisibility, visible));
            J_S(J_SET(this->initialized, true));
        }
        J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_setVisible)) java_virtual_method(c23_receiver, "setVisible", "setVisible(boolean|)", (void*) &AllBinaryLayer_setVisible))(c23_receiver, visible); }));
        J_S(J_SET(this->clicked, ""));
        J_S(J_SET(this->focused, false));
        J_S(J_SET(this->selected, 0));
        if (J_X(J_X(J_X(java_array_length(J_F(this->disabled))) > 0) && J_L((*JAVA_AT(J_F(this->disabled), 0))))) {
            J_S(GDTitleMenu_move(this, 1));
        }
}


void GDTitleMenu_reset(GDTitleMenu* this, GDGameLayer* layer) {
        J_S(J_SET(this->lastFrame, ((int64_t) (-1))));
        for (int32_t i = 0; J_X(i < J_X(java_array_length(J_F(this->disabled)))); i++) {
            J_S(J_SET((*JAVA_AT(J_F(this->disabled), i)), false));
        }
        J_S(((typeof(&GDTitleMenu_show)) java_virtual_method(this, "show", "show(GDGameLayer|boolean|)", (void*) &GDTitleMenu_show))(this, layer, J_F(this->initialVisibility)));
}


bool GDTitleMenu_input(GDTitleMenu* this, GDInstructionState* state, GDGameLayer* layer) {
        if (J_X(J_X(!J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_isVisible)) java_virtual_method(c23_receiver, "isVisible", "isVisible()", (void*) &AllBinaryLayer_isVisible))(c23_receiver); }))) || J_X(J_X(java_array_length(J_F(this->names))) == 0))) {
            return false;
        }
        if (J_X(J_F(this->lastFrame) == J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); })))) {
            return J_X(J_X(!J_X((J_F(this->clicked)[0] == '\0'))));
        }
        J_S(J_SET(this->lastFrame, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); }))));
        J_S(J_SET(this->clicked, ""));
        int32_t hit = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_titleHit)) java_virtual_method(c23_receiver, "titleHit", "titleHit(GDGameLayer|int[]|)", (void*) &GDInstructionState_titleHit))(c23_receiver, layer, J_F(this->bounds)); })));
        if (J_X(hit >= 0 && J_X(!J_L((*JAVA_AT(J_F(this->disabled), hit)))))) {
            J_S(J_SET(this->selected, hit));
            J_S(J_SET(this->focused, true));
            J_S(J_SET(this->clicked, J_L((*JAVA_AT(J_F(this->names), hit)))));
        } else if (J_F(this->keyboard)) {
            bool next = J_X(J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, J_X((J_F(this->horizontal) ? "Right" : "Down"))); })) || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, J_X((J_F(this->horizontal) ? "d" : "s"))); }))));
            bool previous = J_X(J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, J_X((J_F(this->horizontal) ? "Left" : "Up"))); })) || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, J_X((J_F(this->horizontal) ? "a" : "w"))); }))));
            if (next || previous) {
                J_S(GDTitleMenu_move(this, (next ? 1 : -1)));
                J_S(J_SET(this->focused, true));
            }
            if (J_X(J_X(!J_L((*JAVA_AT(J_F(this->disabled), J_F(this->selected))))) && (J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Return"); })) || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Space"); })))))) {
                J_S(J_SET(this->clicked, J_L((*JAVA_AT(J_F(this->names), J_F(this->selected))))));
            }
        }
        return J_X(J_X(!J_X((J_F(this->clicked)[0] == '\0'))));
}


void GDTitleMenu_paint(GDTitleMenu* this, Graphics* graphics, int32_t x, int32_t y) {
        for (int32_t i = 0; J_X(i < J_X(java_array_length(J_F(this->names)))); i++) {
            int32_t index = 2 + 4 * i;
            int32_t left = J_X(J_X(x + J_L((*JAVA_AT(J_F(this->bounds), index)))));
            int32_t top = J_X(J_X(y + J_L((*JAVA_AT(J_F(this->bounds), index + 1)))));
            int32_t width = J_X(J_L((*JAVA_AT(J_F(this->bounds), index + 2))));
            int32_t height = J_X(J_L((*JAVA_AT(J_F(this->bounds), index + 3))));
            if (J_L((*JAVA_AT(J_F(this->disabled), i)))) {
                J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, 0x393939); }));
                for (int32_t row = 0; row < height; row += 3) {
                    J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_fillRect)) java_virtual_method(c23_receiver, "fillRect", "fillRect(int|int|int|int|)", (void*) &Graphics_fillRect))(c23_receiver, left, top + row, width, 1); }));
                }
            } else if (J_X(J_F(this->focused) && J_X(i == J_F(this->selected)))) {
                J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, 0xffffff); }));
                J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRect)) java_virtual_method(c23_receiver, "drawRect", "drawRect(int|int|int|int|)", (void*) &Graphics_drawRect))(c23_receiver, left - 2, top - 2, width + 3, height + 3); }));
            }
        }
}

