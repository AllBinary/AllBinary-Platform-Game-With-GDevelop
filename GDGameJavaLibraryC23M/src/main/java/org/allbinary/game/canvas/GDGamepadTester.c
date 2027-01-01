// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDGamepadTester.h"
#include "javax/microedition/lcdui/Font.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layer/GDWorldImage.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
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


typedef struct GDGamepadTester_Control GDGamepadTester_Control;
struct GDGamepadTester_Control {
    const char* name;
    const char* frame;
    const char* button;
    int32_t x;
    int32_t y;
    GDWorldImage* image;
};
extern const JavaRefs GDGamepadTester_Control_refs;


GDGamepadTester_Control* GDGamepadTester_Control_new(GDInstructionState* state, const char** spec);
    
void GDGamepadTester_Control_init(GDGamepadTester_Control* this, GDInstructionState* state, const char** spec);
#define GDGamepadTester_Control_new2 GDGamepadTester_Control_new
#define GDGamepadTester_Control_init2 GDGamepadTester_Control_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGamepadTester_Control_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGamepadTester_Control_register(void);

    
GDGamepadTester** GDGamepadTester_NONE;
static constexpr int32_t GDGamepadTester_CELL = 100;
static constexpr int32_t GDGamepadTester_MARKER = 16;
static constexpr int32_t GDGamepadTester_TRAVEL = 34;
static constexpr int32_t GDGamepadTester_WHITE = 0xffffff;
JAVA_REFS_OF(GDGamepadTester, nullptr, JAVA_FIELD_OFFSET(GDGamepadTester, state), JAVA_FIELD_OFFSET(GDGamepadTester, controls), JAVA_FIELD_OFFSET(GDGamepadTester, sceneWidth), JAVA_FIELD_OFFSET(GDGamepadTester, sceneHeight), JAVA_FIELD_OFFSET(GDGamepadTester, width), JAVA_FIELD_OFFSET(GDGamepadTester, height), JAVA_FIELD_OFFSET(GDGamepadTester, player), -1);






static void GDGamepadTester_draw(GDGamepadTester* this, Graphics* graphics, GDGamepadTester_Control* control, int32_t left, int32_t top, double scale, int32_t alpha, const char* direction);


static void GDGamepadTester_staticInitBody(void) {
    J_S(J_SET(GDGamepadTester_NONE, J_X(JAVA_ARRAY_NEW(GDGamepadTester*, 0))));
}

void GDGamepadTester_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDGamepadTester", GDGamepadTester_staticInitBody);
}

void GDGamepadTester_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGamepadTester", nullptr);
    java_register_class_name("GDGamepadTester", "org.allbinary.game.canvas.GDGamepadTester");
    java_register_method("GDGamepadTester", "connected", (void*) GDGamepadTester_connected);
    java_register_method("GDGamepadTester", "connected()", (void*) GDGamepadTester_connected);
    java_register_method("GDGamepadTester", "connected@1", (void*) GDGamepadTester_connected);
    java_register_method("GDGamepadTester", "direction", (void*) GDGamepadTester_direction);
    java_register_method("GDGamepadTester", "direction()", (void*) GDGamepadTester_direction);
    java_register_method("GDGamepadTester", "direction@1", (void*) GDGamepadTester_direction);
    java_register_method("GDGamepadTester", "offset", (void*) GDGamepadTester_offset);
    java_register_method("GDGamepadTester", "offset(boolean|boolean|)", (void*) GDGamepadTester_offset);
    java_register_method("GDGamepadTester", "offset@3", (void*) GDGamepadTester_offset);
    java_register_method("GDGamepadTester", "draw", (void*) GDGamepadTester_draw);
    java_register_method("GDGamepadTester", "draw(Graphics|GDGamepadTester_Control|int|int|double|int|String|)", (void*) GDGamepadTester_draw);
    java_register_method("GDGamepadTester", "draw@8", (void*) GDGamepadTester_draw);
    java_register_method("GDGamepadTester", "paint", (void*) GDGamepadTester_paint);
    java_register_method("GDGamepadTester", "paint(Graphics|GDGameLayer|int|int|)", (void*) GDGamepadTester_paint);
    java_register_method("GDGamepadTester", "paint@5", (void*) GDGamepadTester_paint);
    registered = true;
}

static void GDGamepadTester_initFields(GDGamepadTester* this) {
    
    J_S(J_SET(this->controls, J_X(ArrayList_new())));
    
    
    
    
    
}


void GDGamepadTester_init(GDGamepadTester* this, GDInstructionState* state, int32_t player, const char*** specs, int32_t width, int32_t height, int32_t sceneWidth, int32_t sceneHeight) {
    GDGamepadTester_register();
    GDGamepadTester_staticInit();
    GDGamepadTester_initFields(this);
        J_S(J_SET(this->state, state));
        J_S(J_SET(this->player, player));
        J_S(J_SET(this->width, width));
        J_S(J_SET(this->height, height));
        J_S(J_SET(this->sceneWidth, sceneWidth));
        J_S(J_SET(this->sceneHeight, sceneHeight));
        {
            J_VAR(void*, java_iterable_7, (void*) (specs));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(const char**, spec, java_iterator_7 == nullptr ? J_F(((const char***) java_iterable_7)[java_index_7]) : (const char**) java_iterator_next(java_iterator_7));
            if (J_X(J_X(J_X(java_array_length(spec)) == 5) && J_X(!J_X(((J_F((*JAVA_AT(spec, 2))))[0] == '\0'))))) {
                J_S(ArrayList_add(J_F(this->controls), J_X(GDGamepadTester_Control_new(state, spec))));
            }
            }
        }
}

GDGamepadTester* GDGamepadTester_new(GDInstructionState* state, int32_t player, const char*** specs, int32_t width, int32_t height, int32_t sceneWidth, int32_t sceneHeight) {
    GDGamepadTester* this = JAVA_NEW(GDGamepadTester);
    GDGamepadTester_init(this, state, player, specs, width, height, sceneWidth, sceneHeight);
    return this;
}


bool GDGamepadTester_connected(GDGamepadTester* this) {
        return J_X(J_X(!J_X(((J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_gamepadType)) java_virtual_method(c23_receiver, "gamepadType", "gamepadType(int|)", (void*) &GDInstructionState_gamepadType))(c23_receiver, J_F(this->player)); })))[0] == '\0'))));
}


const char* GDGamepadTester_direction(GDGamepadTester* this) {
        if (J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_buttonHeld)) java_virtual_method(c23_receiver, "buttonHeld", "buttonHeld(int|String|)", (void*) &GDInstructionState_buttonHeld))(c23_receiver, J_F(this->player), "Right"); }))) {
            return "Right";
        }
        if (J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_buttonHeld)) java_virtual_method(c23_receiver, "buttonHeld", "buttonHeld(int|String|)", (void*) &GDInstructionState_buttonHeld))(c23_receiver, J_F(this->player), "Left"); }))) {
            return "Left";
        }
        if (J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_buttonHeld)) java_virtual_method(c23_receiver, "buttonHeld", "buttonHeld(int|String|)", (void*) &GDInstructionState_buttonHeld))(c23_receiver, J_F(this->player), "Down"); }))) {
            return "Down";
        }
        if (J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_buttonHeld)) java_virtual_method(c23_receiver, "buttonHeld", "buttonHeld(int|String|)", (void*) &GDInstructionState_buttonHeld))(c23_receiver, J_F(this->player), "Up"); }))) {
            return "Up";
        }
        return "Default";
}


int32_t GDGamepadTester_offset(GDGamepadTester* this, bool right, bool vertical) {
        return J_X(J_X(JAVA_ROUND(J_X(((float) J_F(GDGamepadTester_TRAVEL)) * J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_axisValue)) java_virtual_method(c23_receiver, "axisValue", "axisValue(int|String|String|)", (void*) &GDInstructionState_axisValue))(c23_receiver, J_F(this->player), (right ? "Right" : "Left"), (vertical ? "Vertical" : "Horizontal")); }))))));
}


static void GDGamepadTester_draw(GDGamepadTester* this, Graphics* graphics, GDGamepadTester_Control* control, int32_t left, int32_t top, double scale, int32_t alpha, const char* direction) {
        if (J_X(J_X(java_string_equals("Dpad", J_F(control->name))) && J_X(!J_X(java_string_equals(direction, J_F(control->frame)))))) {
            return;
        }
        bool down = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_buttonHeld)) java_virtual_method(c23_receiver, "buttonHeld", "buttonHeld(int|String|)", (void*) &GDInstructionState_buttonHeld))(c23_receiver, J_F(this->player), J_F(control->button)); })));
        int32_t x = J_X(J_F(control->x));
        int32_t y = J_X(J_F(control->y));
        int32_t w = J_X(J_F(GDGamepadTester_CELL));
        int32_t h = J_X(J_F(GDGamepadTester_CELL));
        if (J_X(java_string_equals("Cursor", J_F(control->frame)))) {
            bool right = J_X(J_X(java_string_equals("RightStick", J_F(control->name))));
            J_S(w = J_F(GDGamepadTester_MARKER));
            J_S(h = J_F(GDGamepadTester_MARKER));
            J_S(x += J_X(J_X((J_X(J_F(GDGamepadTester_CELL) - w)) / 2) + J_X(((typeof(&GDGamepadTester_offset)) java_virtual_method(this, "offset", "offset(boolean|boolean|)", (void*) &GDGamepadTester_offset))(this, right, false))));
            J_S(y += J_X(J_X((J_X(J_F(GDGamepadTester_CELL) - h)) / 2) + J_X(((typeof(&GDGamepadTester_offset)) java_virtual_method(this, "offset", "offset(boolean|boolean|)", (void*) &GDGamepadTester_offset))(this, right, true))));
        } else if (J_X(java_string_equals("Bar", J_F(control->frame)))) {
            if (!down) {
                return;
            }
            x += 14;
            y += 90;
            w = 72;
            h = 6;
        }
        int32_t screenX = J_X(J_X(left + J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(((double) x) * scale))))));
        int32_t screenY = J_X(J_X(top + J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(((double) y) * scale))))));
        int32_t screenW = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(((double) w) * scale)))));
        int32_t screenH = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(((double) h) * scale)))));
        if (J_X(down && J_X(!J_X(java_string_equals("Bar", J_F(control->frame)))))) {
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, ((int32_t) 0xfff7bd53u)); }));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_fillRect)) java_virtual_method(c23_receiver, "fillRect", "fillRect(int|int|int|int|)", (void*) &Graphics_fillRect))(c23_receiver, screenX, screenY, screenW, screenH); }));
        }
        if (J_X(J_X(alpha == 255 && J_X(screenW == J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(control->image)); ((typeof(&GDWorldImage_getSource)) java_virtual_method(c23_receiver, "getSource", "getSource()", (void*) &GDWorldImage_getSource))(c23_receiver); }))); ((typeof(&Image_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &Image_getWidth))(c23_receiver); })))) && J_X(screenH == J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(control->image)); ((typeof(&GDWorldImage_getSource)) java_virtual_method(c23_receiver, "getSource", "getSource()", (void*) &GDWorldImage_getSource))(c23_receiver); }))); ((typeof(&Image_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Image_getHeight))(c23_receiver); }))))) {
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawImage)) java_virtual_method(c23_receiver, "drawImage", "drawImage(Image|int|int|int|)", (void*) &Graphics_drawImage))(c23_receiver, J_X(({ void* c23_receiver = (void*) (J_F(control->image)); ((typeof(&GDWorldImage_getSource)) java_virtual_method(c23_receiver, "getSource", "getSource()", (void*) &GDWorldImage_getSource))(c23_receiver); })), screenX, screenY, J_X(J_LS(Graphics_staticInit(), Graphics_LEFT) | J_LS(Graphics_staticInit(), Graphics_TOP))); }));
        } else {
            J_S(({ void* c23_receiver = (void*) (J_F(control->image)); ((typeof(&GDWorldImage_draw8)) java_virtual_method(c23_receiver, "draw@8", "draw(Graphics|int|int|int|int|int|int|)", (void*) &GDWorldImage_draw8))(c23_receiver, graphics, screenX, screenY, 0, screenW, screenH, J_X(alpha << 24 | J_F(GDGamepadTester_WHITE))); }));
        }
}


void GDGamepadTester_paint(GDGamepadTester* this, Graphics* graphics, GDGameLayer* layer, int32_t x, int32_t y) {
        int32_t alpha = J_X(J_X(JAVA_TO_INT32(J_L(J_F(layer->gdObject)->opacity))));
        if (alpha <= 0) {
            return;
        }
        int32_t availableWidth = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipWidth)) java_virtual_method(c23_receiver, "getClipWidth", "getClipWidth()", (void*) &Graphics_getClipWidth))(c23_receiver); })));
        int32_t availableHeight = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipHeight)) java_virtual_method(c23_receiver, "getClipHeight", "getClipHeight()", (void*) &Graphics_getClipHeight))(c23_receiver); })));
        double scale = J_X(J_X((J_X(J_X(J_X(J_X(J_F(this->sceneWidth) > 0) && J_X(J_F(this->sceneHeight) > 0)) && availableWidth > 0) && availableHeight > 0) ? J_X(JAVA_MIN(1.0, J_X(JAVA_MIN(J_X(((double) availableWidth) / ((double) J_F(this->sceneWidth))), J_X(((double) availableHeight) / ((double) J_F(this->sceneHeight))))))) : 1)));
        int32_t left = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(((double) x) * scale)))));
        int32_t top = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(((double) y) * scale)))));
        int32_t oldColor = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getColor)) java_virtual_method(c23_receiver, "getColor", "getColor()", (void*) &Graphics_getColor))(c23_receiver); })));
        J_VAR(Font*, oldFont, J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getFont)) java_virtual_method(c23_receiver, "getFont", "getFont()", (void*) &Graphics_getFont))(c23_receiver); })));
        {
        JAVA_TRY_BEGIN(jtry1);
        if (setjmp(jtry1.jumpBuffer) == 0) {
            bool online = J_X(J_X(((typeof(&GDGamepadTester_connected)) java_virtual_method(this, "connected", "connected()", (void*) &GDGamepadTester_connected))(this)));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, (online ? ((int32_t) 0xff404040u) : ((int32_t) 0xff292929u))); }));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_fillRect)) java_virtual_method(c23_receiver, "fillRect", "fillRect(int|int|int|int|)", (void*) &Graphics_fillRect))(c23_receiver, left, top, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(((double) J_F(this->width)) * scale))))), J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(((double) J_F(this->height)) * scale)))))); }));
            J_VAR(const char*, direction, J_X(((typeof(&GDGamepadTester_direction)) java_virtual_method(this, "direction", "direction()", (void*) &GDGamepadTester_direction))(this)));
            {
                J_VAR(void*, java_iterable_10, (void*) (J_F(this->controls)));
                J_VAR(void*, java_iterator_10, java_is_array(java_iterable_10) ? nullptr : java_iterator_of(java_iterable_10));
                const int32_t java_length_10 = java_iterator_10 == nullptr ? java_array_length(java_iterable_10) : 0;
                for (int32_t java_index_10 = 0; java_iterator_10 == nullptr ? java_index_10 < java_length_10 : java_iterator_hasNext(java_iterator_10); java_index_10++) {
                    J_VAR(GDGamepadTester_Control*, control, java_iterator_10 == nullptr ? J_F(((GDGamepadTester_Control**) java_iterable_10)[java_index_10]) : (GDGamepadTester_Control*) java_iterator_next(java_iterator_10));
                J_S(GDGamepadTester_draw(this, graphics, control, left, top, scale, alpha, direction));
                }
            }
            int32_t center = J_X(J_X(left + J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(65.0 * scale))))));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, (online ? ((int32_t) 0xffe4e4e4u) : ((int32_t) 0xff989898u))); }));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, J_X(Font_getFont(J_LS(Font_staticInit(), Font_FACE_SYSTEM), J_LS(Font_staticInit(), Font_STYLE_BOLD), J_X(JAVA_MAX(12, J_X(java_double_to_int32((46.0 * scale)))))))); }));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawString)) java_virtual_method(c23_receiver, "drawString", "drawString(String|int|int|int|)", (void*) &Graphics_drawString))(c23_receiver, J_X(java_concat("P", java_string_of(J_F(this->player)))), center, J_X(top + J_X(java_double_to_int32((53.0 * scale)))), J_X(J_LS(Graphics_staticInit(), Graphics_HCENTER) | J_LS(Graphics_staticInit(), Graphics_TOP))); }));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, J_X(Font_getFont(J_LS(Font_staticInit(), Font_FACE_SYSTEM), J_LS(Font_staticInit(), Font_STYLE_PLAIN), J_X(JAVA_MAX(9, J_X(java_double_to_int32((16.0 * scale)))))))); }));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawString)) java_virtual_method(c23_receiver, "drawString", "drawString(String|int|int|int|)", (void*) &Graphics_drawString))(c23_receiver, (online ? "Connected" : "Disconnected"), center, J_X(top + J_X(java_double_to_int32((123.0 * scale)))), J_X(J_LS(Graphics_staticInit(), Graphics_HCENTER) | J_LS(Graphics_staticInit(), Graphics_TOP))); }));
        }
        java_try_leave(&jtry1);
        {
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, oldFont); }));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, oldColor); }));
        }
        java_try_rethrow(&jtry1);
        }
}


JAVA_REFS_OF(GDGamepadTester_Control, nullptr, JAVA_FIELD_OFFSET(GDGamepadTester_Control, name), JAVA_FIELD_OFFSET(GDGamepadTester_Control, frame), JAVA_FIELD_OFFSET(GDGamepadTester_Control, button), JAVA_FIELD_OFFSET(GDGamepadTester_Control, x), JAVA_FIELD_OFFSET(GDGamepadTester_Control, y), JAVA_FIELD_OFFSET(GDGamepadTester_Control, image), -1);

    

static void GDGamepadTester_Control_staticInitBody(void) {
}

void GDGamepadTester_Control_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDGamepadTester$Control", GDGamepadTester_Control_staticInitBody);
}

void GDGamepadTester_Control_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGamepadTester_Control", nullptr);
    java_register_class_name("GDGamepadTester_Control", "org.allbinary.game.canvas.GDGamepadTester$Control");
    registered = true;
}

static void GDGamepadTester_Control_initFields(GDGamepadTester_Control* this) {
        
        
        
        
        
        
}
    

    void GDGamepadTester_Control_init(GDGamepadTester_Control* this, GDInstructionState* state, const char** spec) {
    GDGamepadTester_Control_register();
    GDGamepadTester_Control_staticInit();
        GDGamepadTester_Control_initFields(this);
            J_S(J_SET(this->name, J_F((*JAVA_AT(spec, 0)))));
            J_S(J_SET(this->frame, J_F((*JAVA_AT(spec, 1)))));
            J_S(J_SET(this->image, J_L((*JAVA_AT(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_worldImage)) java_virtual_method(c23_receiver, "worldImage", "worldImage(String|)", (void*) &GDInstructionState_worldImage))(c23_receiver, J_F((*JAVA_AT(spec, 2)))); })), 0)))));
            J_S(J_SET(this->x, J_X(java_double_to_int32(J_X(java_parse_double(J_F((*JAVA_AT(spec, 3)))))))));
            J_S(J_SET(this->y, J_X(java_double_to_int32(J_X(java_parse_double(J_F((*JAVA_AT(spec, 4)))))))));
            if (J_X(java_string_endsWith(J_F(this->name), "_Button"))) {
                J_S(J_SET(this->button, J_X(java_substring(J_F(this->name), 0, J_X(J_X(((int32_t) strlen(J_F(this->name)))) - 7)))));
            } else if (J_X(java_string_equals("LeftTrigger", J_F(this->name)))) {
                J_S(J_SET(this->button, "LT"));
            } else if (J_X(java_string_equals("RightTrigger", J_F(this->name)))) {
                J_S(J_SET(this->button, "RT"));
            } else {
                J_S(J_SET(this->button, J_F(this->name)));
            }
    }

    GDGamepadTester_Control* GDGamepadTester_Control_new(GDInstructionState* state, const char** spec) {
        GDGamepadTester_Control* this = JAVA_NEW(GDGamepadTester_Control);
        GDGamepadTester_Control_init(this, state, spec);
        return this;
    }

