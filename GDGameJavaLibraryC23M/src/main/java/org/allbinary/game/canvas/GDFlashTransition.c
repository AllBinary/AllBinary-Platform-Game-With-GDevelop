// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDFlashTransition.h"
#include "javax/microedition/lcdui/Graphics.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif


GDFlashTransition** GDFlashTransition_NONE;
JAVA_REFS_OF(GDFlashTransition, nullptr, JAVA_FIELD_OFFSET(GDFlashTransition, clock), JAVA_FIELD_OFFSET(GDFlashTransition, start), JAVA_FIELD_OFFSET(GDFlashTransition, duration), JAVA_FIELD_OFFSET(GDFlashTransition, color), JAVA_FIELD_OFFSET(GDFlashTransition, opacity), JAVA_FIELD_OFFSET(GDFlashTransition, type), JAVA_FIELD_OFFSET(GDFlashTransition, direction), JAVA_FIELD_OFFSET(GDFlashTransition, row), -1);






static void GDFlashTransition_staticInitBody(void) {
    J_S(J_SET(GDFlashTransition_NONE, J_X(JAVA_ARRAY_NEW(GDFlashTransition*, 0))));
}

void GDFlashTransition_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDFlashTransition", GDFlashTransition_staticInitBody);
}

void GDFlashTransition_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDFlashTransition", nullptr);
    java_register_class_name("GDFlashTransition", "org.allbinary.game.canvas.GDFlashTransition");
    java_register_method("GDFlashTransition", "ended", (void*) GDFlashTransition_ended);
    java_register_method("GDFlashTransition", "ended()", (void*) GDFlashTransition_ended);
    java_register_method("GDFlashTransition", "ended@1", (void*) GDFlashTransition_ended);
    java_register_method("GDFlashTransition", "progress", (void*) GDFlashTransition_progress);
    java_register_method("GDFlashTransition", "progress()", (void*) GDFlashTransition_progress);
    java_register_method("GDFlashTransition", "progress@1", (void*) GDFlashTransition_progress);
    java_register_method("GDFlashTransition", "paint", (void*) GDFlashTransition_paint);
    java_register_method("GDFlashTransition", "paint(Graphics|)", (void*) GDFlashTransition_paint);
    java_register_method("GDFlashTransition", "paint@2", (void*) GDFlashTransition_paint);
    registered = true;
}

static void GDFlashTransition_initFields(GDFlashTransition* this) {
    
    
    
    
    
    
    
    J_S(J_SET(this->row, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
}


void GDFlashTransition_init(GDFlashTransition* this, GDInstructionState* clock, int32_t color, double seconds, const char* type, const char* direction, int32_t opacity) {
    GDFlashTransition_register();
    GDFlashTransition_staticInit();
    GDFlashTransition_initFields(this);
        J_S(J_SET(this->clock, clock));
        J_S(J_SET(this->start, J_X(({ void* c23_receiver = (void*) (clock); ((typeof(&GDInstructionState_sceneTime)) java_virtual_method(c23_receiver, "sceneTime", "sceneTime()", (void*) &GDInstructionState_sceneTime))(c23_receiver); }))));
        J_S(J_SET(this->duration, J_X(JAVA_MAX(0LL, J_X(JAVA_ROUND(seconds * 1000.0))))));
        J_S(J_SET(this->color, color & 0xffffff));
        J_S(J_SET(this->opacity, J_X((opacity <= 0 ? 255 : J_X(JAVA_MIN(255, opacity))))));
        J_S(J_SET(this->type, J_X((J_X((type[0] == '\0')) ? "Flash" : type))));
        J_S(J_SET(this->direction, direction));
}

GDFlashTransition* GDFlashTransition_new(GDInstructionState* clock, int32_t color, double seconds, const char* type, const char* direction, int32_t opacity) {
    GDFlashTransition* this = JAVA_NEW(GDFlashTransition);
    GDFlashTransition_init(this, clock, color, seconds, type, direction, opacity);
    return this;
}


bool GDFlashTransition_ended(GDFlashTransition* this) {
        return J_X(J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->clock)); ((typeof(&GDInstructionState_sceneTime)) java_virtual_method(c23_receiver, "sceneTime", "sceneTime()", (void*) &GDInstructionState_sceneTime))(c23_receiver); })) - J_F(this->start)) >= J_F(this->duration)));
}


double GDFlashTransition_progress(GDFlashTransition* this) {
        int64_t elapsed = J_X(J_X(JAVA_MAX(0LL, J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->clock)); ((typeof(&GDInstructionState_sceneTime)) java_virtual_method(c23_receiver, "sceneTime", "sceneTime()", (void*) &GDInstructionState_sceneTime))(c23_receiver); })) - J_F(this->start)))));
        double t = J_X(J_X((J_X(J_F(this->duration) == 0LL) ? 1 : J_X(JAVA_MIN(1.0, J_X(((double) elapsed) / ((double) J_F(this->duration))))))));
        if (J_X(java_string_equals(J_F(this->direction), "Backward"))) {
            return 1.0 - t;
        }
        if (J_X(java_string_equals(J_F(this->direction), "Both"))) {
            return J_X(J_X(JAVA_MIN(2.0 * t, 2.0 * (1.0 - t))));
        }
        return t;
}


void GDFlashTransition_paint(GDFlashTransition* this, Graphics* graphics) {
        double progress = J_X(J_X(((typeof(&GDFlashTransition_progress)) java_virtual_method(this, "progress", "progress()", (void*) &GDFlashTransition_progress))(this)));
        if (progress <= 0.0) {
            return;
        }
        int32_t left = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipX)) java_virtual_method(c23_receiver, "getClipX", "getClipX()", (void*) &Graphics_getClipX))(c23_receiver); })));
        int32_t top = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipY)) java_virtual_method(c23_receiver, "getClipY", "getClipY()", (void*) &Graphics_getClipY))(c23_receiver); })));
        int32_t width = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipWidth)) java_virtual_method(c23_receiver, "getClipWidth", "getClipWidth()", (void*) &Graphics_getClipWidth))(c23_receiver); })));
        int32_t height = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipHeight)) java_virtual_method(c23_receiver, "getClipHeight", "getClipHeight()", (void*) &Graphics_getClipHeight))(c23_receiver); })));
        if (width <= 0 || height <= 0) {
            return;
        }
        int32_t alpha = J_X(J_X((J_X(java_string_equals(J_F(this->type), "Flash")) ? J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(progress * ((double) J_F(this->opacity))))))) : J_F(this->opacity))));
        if (alpha == 0) {
            return;
        }
        int32_t w = J_X(J_X((J_X(java_string_equals(J_F(this->type), "Horizontal")) ? J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(progress * ((double) width))))) : width)));
        int32_t h = J_X(J_X((J_X(java_string_equals(J_F(this->type), "Vertical")) ? J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(progress * ((double) height))))) : height)));
        if (w == 0 || h == 0) {
            return;
        }
        bool circle = J_X(J_X(J_X(java_string_equals(J_F(this->type), "Circular")) && progress < 1.0));
        int32_t radius = J_X(J_X(java_double_to_int32(J_X(ceil(J_X((J_X(J_X(J_X(hypot(width, height)) * 0.5) + 1.0)) * progress))))));
        if (alpha == 255) {
            int32_t original = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getColor)) java_virtual_method(c23_receiver, "getColor", "getColor()", (void*) &Graphics_getColor))(c23_receiver); })));
            {
            JAVA_TRY_BEGIN(jtry1);
            if (setjmp(jtry1.jumpBuffer) == 0) {
                J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, J_X(((int32_t) 0xff000000u) | J_F(this->color))); }));
                if (circle) {
                    J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_fillArc)) java_virtual_method(c23_receiver, "fillArc", "fillArc(int|int|int|int|int|int|)", (void*) &Graphics_fillArc))(c23_receiver, left + width / 2 - radius, top + height / 2 - radius, radius * 2, radius * 2, 0, 360); }));
                } else {
                    J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_fillRect)) java_virtual_method(c23_receiver, "fillRect", "fillRect(int|int|int|int|)", (void*) &Graphics_fillRect))(c23_receiver, left, top, w, h); }));
                }
            }
            java_try_leave(&jtry1);
            {
                J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, original); }));
            }
            java_try_rethrow(&jtry1);
            }
            return;
        }
        if (J_X(J_X(java_array_length(J_F(this->row))) < w)) {
            J_S(J_SET(this->row, J_X(JAVA_ARRAY_NEW(int32_t, w))));
        }
        J_S(Arrays_fill(J_F(this->row), J_X((alpha << 24) | J_F(this->color))));
        for (int32_t y = 0; y < h; y++) {
            int32_t inset = 0;
            if (circle) {
                int32_t dy = y - height / 2;
                if (J_X(J_X(JAVA_ABS(dy)) >= radius)) {
                    continue;
                }
                int32_t half = J_X(J_X(java_double_to_int32(J_X(sqrt(((double) radius) * ((double) radius) - ((double) dy) * ((double) dy))))));
                J_S(inset = J_X(JAVA_MAX(0, width / 2 - half)));
            }
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->row), 0, w, left + inset, top + y, w - 2 * inset, 1, true); }));
        }
}

