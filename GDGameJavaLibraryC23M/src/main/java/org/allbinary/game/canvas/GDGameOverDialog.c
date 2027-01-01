// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDGameOverDialog.h"
#include "javax/microedition/lcdui/Font.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSettingsDialog.h")
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#endif


GDGameOverDialog* GDGameOverDialog_EMPTY;
JAVA_REFS_OF(GDGameOverDialog, nullptr, JAVA_FIELD_OFFSET(GDGameOverDialog, header), JAVA_FIELD_OFFSET(GDGameOverDialog, highScore), JAVA_FIELD_OFFSET(GDGameOverDialog, retry), JAVA_FIELD_OFFSET(GDGameOverDialog, maximum), JAVA_FIELD_OFFSET(GDGameOverDialog, bounds), JAVA_FIELD_OFFSET(GDGameOverDialog, ready), JAVA_FIELD_OFFSET(GDGameOverDialog, scoreLabel), JAVA_FIELD_OFFSET(GDGameOverDialog, challenge), -1);







static void GDGameOverDialog_staticInitBody(void) {
    J_S(J_SET(GDGameOverDialog_EMPTY, J_X(GDGameOverDialog_new("", "", "", 0, J_X(JAVA_ARRAY_NEW(int32_t, 0))))));
}

void GDGameOverDialog_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDGameOverDialog", GDGameOverDialog_staticInitBody);
}

void GDGameOverDialog_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameOverDialog", nullptr);
    java_register_class_name("GDGameOverDialog", "org.allbinary.game.canvas.GDGameOverDialog");
    java_register_method("GDGameOverDialog", "reset", (void*) GDGameOverDialog_reset);
    java_register_method("GDGameOverDialog", "reset()", (void*) GDGameOverDialog_reset);
    java_register_method("GDGameOverDialog", "reset@1", (void*) GDGameOverDialog_reset);
    java_register_method("GDGameOverDialog", "setScore", (void*) GDGameOverDialog_setScore);
    java_register_method("GDGameOverDialog", "setScore(int|)", (void*) GDGameOverDialog_setScore);
    java_register_method("GDGameOverDialog", "setScore@2", (void*) GDGameOverDialog_setScore);
    java_register_method("GDGameOverDialog", "retryClicked", (void*) GDGameOverDialog_retryClicked);
    java_register_method("GDGameOverDialog", "retryClicked(GDInstructionState|GDGameLayer|)", (void*) GDGameOverDialog_retryClicked);
    java_register_method("GDGameOverDialog", "retryClicked@3", (void*) GDGameOverDialog_retryClicked);
    java_register_method("GDGameOverDialog", "paint", (void*) GDGameOverDialog_paint);
    java_register_method("GDGameOverDialog", "paint(Graphics|int|int|int|int|)", (void*) GDGameOverDialog_paint);
    java_register_method("GDGameOverDialog", "paint@6", (void*) GDGameOverDialog_paint);
    registered = true;
}

static void GDGameOverDialog_initFields(GDGameOverDialog* this) {
    
    
    
    
    
    
    J_S(J_SET(this->scoreLabel, ""));
    J_S(J_SET(this->challenge, ""));
}


void GDGameOverDialog_init(GDGameOverDialog* this, const char* header, const char* highScore, const char* retry, int32_t maximum, int32_t* bounds) {
    GDGameOverDialog_register();
    GDGameOverDialog_staticInit();
    GDGameOverDialog_initFields(this);
        J_S(J_SET(this->header, header));
        J_S(J_SET(this->highScore, highScore));
        J_S(J_SET(this->retry, retry));
        J_S(J_SET(this->maximum, maximum));
        J_S(J_SET(this->bounds, bounds));
}

GDGameOverDialog* GDGameOverDialog_new(const char* header, const char* highScore, const char* retry, int32_t maximum, int32_t* bounds) {
    GDGameOverDialog* this = JAVA_NEW(GDGameOverDialog);
    GDGameOverDialog_init(this, header, highScore, retry, maximum, bounds);
    return this;
}


void GDGameOverDialog_reset(GDGameOverDialog* this) {
        J_S(J_SET(this->ready, false));
}


void GDGameOverDialog_setScore(GDGameOverDialog* this, int32_t score) {
        J_S(J_SET(this->scoreLabel, J_X(java_concat(J_X(java_concat("You got ", java_string_of(score))), " points!"))));
        J_S(J_SET(this->challenge, J_X((J_X(score < J_F(this->maximum)) ? J_X(java_concat(J_X(java_concat("Can you get ", java_string_of(J_F(this->maximum)))), " points?")) : J_F(this->highScore)))));
        J_S(J_SET(this->ready, true));
}


bool GDGameOverDialog_retryClicked(GDGameOverDialog* this, GDInstructionState* state, GDGameLayer* layer) {
        return J_X(J_X(J_X(J_F(this->ready) && J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_isVisible)) java_virtual_method(c23_receiver, "isVisible", "isVisible()", (void*) &AllBinaryLayer_isVisible))(c23_receiver); }))) && J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_titleHit)) java_virtual_method(c23_receiver, "titleHit", "titleHit(GDGameLayer|int[]|)", (void*) &GDInstructionState_titleHit))(c23_receiver, layer, J_F(this->bounds)); })) == 0)));
}


void GDGameOverDialog_paint(GDGameOverDialog* this, Graphics* graphics, int32_t x, int32_t y, int32_t width, int32_t height) {
        if (J_X(J_X(J_X(J_X(J_X(!J_F(this->ready)) || width <= 0) || height <= 0) || J_X(J_L((*JAVA_AT(J_F(this->bounds), 0))) <= 0)) || J_X(J_L((*JAVA_AT(J_F(this->bounds), 1))) <= 0))) {
            return;
        }
        J_VAR(Font*, font, J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getFont)) java_virtual_method(c23_receiver, "getFont", "getFont()", (void*) &Graphics_getFont))(c23_receiver); })));
        int32_t color = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getColor)) java_virtual_method(c23_receiver, "getColor", "getColor()", (void*) &Graphics_getColor))(c23_receiver); })));
        {
        JAVA_TRY_BEGIN(jtry1);
        if (setjmp(jtry1.jumpBuffer) == 0) {
            int32_t center = x + width / 2;
            J_S(GDSettingsDialog_box(graphics, x, y, width, height, 0x20213b));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, J_X(Font_getFont(J_LS(Font_staticInit(), Font_FACE_SYSTEM), J_LS(Font_staticInit(), Font_STYLE_BOLD), J_X(JAVA_MAX(12, height / 11))))); }));
            J_S(GDSettingsDialog_center(graphics, J_F(this->header), center, y + height / 4));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, J_X(Font_getFont(J_LS(Font_staticInit(), Font_FACE_SYSTEM), J_LS(Font_staticInit(), Font_STYLE_PLAIN), J_X(JAVA_MAX(10, height / 16))))); }));
            J_S(GDSettingsDialog_center(graphics, J_F(this->scoreLabel), center, y + height * 2 / 5));
            J_S(GDSettingsDialog_center(graphics, J_F(this->challenge), center, y + height * 3 / 5));
            int32_t left = J_X(J_X(x + J_X(java_int32_divide(J_X(J_L((*JAVA_AT(J_F(this->bounds), 2))) * width), J_L((*JAVA_AT(J_F(this->bounds), 0)))))));
            int32_t top = J_X(J_X(y + J_X(java_int32_divide(J_X(J_L((*JAVA_AT(J_F(this->bounds), 3))) * height), J_L((*JAVA_AT(J_F(this->bounds), 1)))))));
            int32_t w = J_X(J_X(java_int32_divide(J_X(J_L((*JAVA_AT(J_F(this->bounds), 4))) * width), J_L((*JAVA_AT(J_F(this->bounds), 0))))));
            int32_t h = J_X(J_X(java_int32_divide(J_X(J_L((*JAVA_AT(J_F(this->bounds), 5))) * height), J_L((*JAVA_AT(J_F(this->bounds), 1))))));
            J_S(GDSettingsDialog_box(graphics, left, top, w, h, 0x783ac2));
            J_S(GDSettingsDialog_center(graphics, J_F(this->retry), left + w / 2, top + h / 2));
        }
        java_try_leave(&jtry1);
        {
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, font); }));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, color); }));
        }
        java_try_rethrow(&jtry1);
        }
}

