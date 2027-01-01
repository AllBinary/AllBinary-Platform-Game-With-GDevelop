// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDFlash.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/graphics/color/BasicColor.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/HashMap.h")
#include "org/allbinary/game/canvas/HashMap.h"
#endif
#if __has_include("org/allbinary/game/layer/HashMap.h")
#include "org/allbinary/game/layer/HashMap.h"
#endif
#if __has_include("org/allbinary/graphics/color/HashMap.h")
#include "org/allbinary/graphics/color/HashMap.h"
#endif
#if __has_include("java/util/HashMap.h")
#include "java/util/HashMap.h"
#elif __has_include("java/io/HashMap.h")
#include "java/io/HashMap.h"
#elif __has_include("java/lang/reflect/HashMap.h")
#include "java/lang/reflect/HashMap.h"
#elif __has_include("java/net/HashMap.h")
#include "java/net/HashMap.h"
#endif
#if __has_include("org/allbinary/game/canvas/HashMap.h")
#include "org/allbinary/game/canvas/HashMap.h"
#endif
#if __has_include("org/allbinary/game/layer/HashMap.h")
#include "org/allbinary/game/layer/HashMap.h"
#endif
#if __has_include("org/allbinary/graphics/color/HashMap.h")
#include "org/allbinary/graphics/color/HashMap.h"
#endif
#if __has_include("java/util/HashMap.h")
#include "java/util/HashMap.h"
#elif __has_include("java/io/HashMap.h")
#include "java/io/HashMap.h"
#elif __has_include("java/lang/reflect/HashMap.h")
#include "java/lang/reflect/HashMap.h"
#elif __has_include("java/net/HashMap.h")
#include "java/net/HashMap.h"
#endif


JAVA_REFS_OF(GDFlash, nullptr, JAVA_FIELD_OFFSET(GDFlash, kind), JAVA_FIELD_OFFSET(GDFlash, halfPeriod), JAVA_FIELD_OFFSET(GDFlash, elapsed), JAVA_FIELD_OFFSET(GDFlash, duration), JAVA_FIELD_OFFSET(GDFlash, running), JAVA_FIELD_OFFSET(GDFlash, original), JAVA_FIELD_OFFSET(GDFlash, opacity), JAVA_FIELD_OFFSET(GDFlash, target), JAVA_FIELD_OFFSET(GDFlash, color), JAVA_FIELD_OFFSET(GDFlash, tint), JAVA_FIELD_OFFSET(GDFlash, effect), -1);









static void GDFlash_apply(GDFlash* this, GDGameLayer* layer, GDInstructionState* state, bool on, double ease);

static void GDFlash_staticInitBody(void) {
}

void GDFlash_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDFlash", GDFlash_staticInitBody);
}

void GDFlash_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDFlash", nullptr);
    java_register_class_name("GDFlash", "org.allbinary.game.canvas.GDFlash");
    java_register_method("GDFlash", "running", (void*) GDFlash_running);
    java_register_method("GDFlash", "running()", (void*) GDFlash_running);
    java_register_method("GDFlash", "running@1", (void*) GDFlash_running);
    java_register_method("GDFlash", "period", (void*) GDFlash_period1);
    java_register_method("GDFlash", "period()", (void*) GDFlash_period1);
    java_register_method("GDFlash", "period@1", (void*) GDFlash_period1);
    java_register_method("GDFlash", "period(double|)", (void*) GDFlash_period2);
    java_register_method("GDFlash", "period@2", (void*) GDFlash_period2);
    java_register_method("GDFlash", "start", (void*) GDFlash_start);
    java_register_method("GDFlash", "start(GDGameLayer|GDInstructionState|double|BasicColor|double|String|)", (void*) GDFlash_start);
    java_register_method("GDFlash", "start@7", (void*) GDFlash_start);
    java_register_method("GDFlash", "stop", (void*) GDFlash_stop);
    java_register_method("GDFlash", "stop(GDGameLayer|GDInstructionState|)", (void*) GDFlash_stop);
    java_register_method("GDFlash", "stop@3", (void*) GDFlash_stop);
    java_register_method("GDFlash", "step", (void*) GDFlash_step);
    java_register_method("GDFlash", "step(GDGameLayer|GDInstructionState|long|)", (void*) GDFlash_step);
    java_register_method("GDFlash", "step@4", (void*) GDFlash_step);
    java_register_method("GDFlash", "apply", (void*) GDFlash_apply);
    java_register_method("GDFlash", "apply(GDGameLayer|GDInstructionState|boolean|double|)", (void*) GDFlash_apply);
    java_register_method("GDFlash", "apply@5", (void*) GDFlash_apply);
    registered = true;
}

static void GDFlash_initFields(GDFlash* this) {
    
    
    
    
    
    
    
    
    
    
    J_S(J_SET(this->effect, ""));
}


void GDFlash_init(GDFlash* this, const char* kind, double period) {
    GDFlash_register();
    GDFlash_staticInit();
    GDFlash_initFields(this);
        J_S(J_SET(this->kind, kind));
        J_S(J_SET(this->halfPeriod, period));
}

GDFlash* GDFlash_new(const char* kind, double period) {
    GDFlash* this = JAVA_NEW(GDFlash);
    GDFlash_init(this, kind, period);
    return this;
}


bool GDFlash_running(GDFlash* this) {
        return J_X(J_F(this->running));
}


double GDFlash_period1(GDFlash* this) {
        return J_X(J_F(this->halfPeriod));
}


// Java overloaded method: C needs a different name
void GDFlash_period2(GDFlash* this, double seconds) {
        J_S(J_SET(this->halfPeriod, J_X(JAVA_MAX(0.001, seconds))));
}


// throws Exception
void GDFlash_start(GDFlash* this, GDGameLayer* layer, GDInstructionState* state, double seconds, BasicColor* tint, double target, const char* effect) {
        if (J_X(J_F(this->running) && J_X(!J_X(java_string_equals(J_F(this->effect), effect))))) {
            J_S(((typeof(&GDFlash_stop)) java_virtual_method(this, "stop", "stop(GDGameLayer|GDInstructionState|)", (void*) &GDFlash_stop))(this, layer, state));
        }
        if (J_X(!J_F(this->running))) {
            J_S(J_SET(this->color, J_L(J_F(layer->gdObject)->basicColor)));
            J_S(J_SET(this->opacity, J_L(J_F(layer->gdObject)->opacity)));
            J_S(J_SET(this->original, J_X((J_X(java_string_equals(J_F(this->kind), "FlashEffect")) ? J_X((strcmp(J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_effects)) java_virtual_method(c23_receiver, "effects", "effects(GDGameLayer|)", (void*) &GDInstructionState_effects))(c23_receiver, layer); }))); HashMap_getOrDefault(jo1, effect, "false"); })), "true") == 0)) : J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_isVisible)) java_virtual_method(c23_receiver, "isVisible", "isVisible()", (void*) &AllBinaryLayer_isVisible))(c23_receiver); }))))));
            J_S(J_SET(this->running, true));
            J_S(J_SET(this->elapsed, 0LL));
        }
        J_S(J_SET(this->tint, tint));
        J_S(J_SET(this->effect, effect));
        J_S(J_SET(this->target, J_X(JAVA_MAX(0, J_X(JAVA_MIN(255, target))))));
        J_S(J_SET(this->duration, J_X((seconds > 0.0 ? J_X(J_F(this->elapsed) + J_X(JAVA_MAX(1LL, J_X(JAVA_ROUND(seconds * 1000.0))))) : 0))));
        J_S(((typeof(&GDFlash_step)) java_virtual_method(this, "step", "step(GDGameLayer|GDInstructionState|long|)", (void*) &GDFlash_step))(this, layer, state, 0));
}


// throws Exception
void GDFlash_stop(GDFlash* this, GDGameLayer* layer, GDInstructionState* state) {
        if (J_F(this->running)) {
            J_S(J_SET(this->running, false));
            J_S(GDFlash_apply(this, layer, state, false, 0));
        }
}


// throws Exception
void GDFlash_step(GDFlash* this, GDGameLayer* layer, GDInstructionState* state, int64_t delta) {
        if (J_X(!J_F(this->running))) {
            return;
        }
        this->elapsed += delta;
        if (J_X(J_X(J_F(this->duration) > 0LL) && J_X(J_F(this->elapsed) >= J_F(this->duration)))) {
            J_S(((typeof(&GDFlash_stop)) java_virtual_method(this, "stop", "stop(GDGameLayer|GDInstructionState|)", (void*) &GDFlash_stop))(this, layer, state));
            return;
        }
        double phase = J_X(J_X(JAVA_REMAINDER(J_X(JAVA_DIVIDE(J_F(this->elapsed), J_X(JAVA_MAX(1.0, J_X(1000.0 * J_F(this->halfPeriod)))))), 2)));
        double t = (phase <= 1.0 ? phase : 2.0 - phase);
        double ease = (t < 0.5 ? 4.0 * t * t * t : 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t));
        J_S(GDFlash_apply(this, layer, state, ((bool) ((bool) (phase < 1.0))), ease));
}


// throws Exception
static void GDFlash_apply(GDFlash* this, GDGameLayer* layer, GDInstructionState* state, bool on, double ease) {
        {
            J_VAR(const char*, c23Text1, J_F(this->kind));
            switch (J_X((J_X(java_string_equals(c23Text1, "Flash")) ? 0 : J_X((J_X(java_string_equals(c23Text1, "FlashColor")) ? 1 : J_X((J_X(java_string_equals(c23Text1, "FlashOpacity")) ? 2 : J_X((J_X(java_string_equals(c23Text1, "FlashEffect")) ? 3 : -1))))))))) {
                case 0:
                    J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_setVisible)) java_virtual_method(c23_receiver, "setVisible", "setVisible(boolean|)", (void*) &AllBinaryLayer_setVisible))(c23_receiver, J_X(((bool) ((bool) (on != J_F(this->original)))))); }));
                    break;
                case 1:
                    J_S(J_SET(J_F(layer->gdObject)->basicColor, J_X((on ? J_F(this->tint) : J_F(this->color)))));
                    J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_setBasicColor)) java_virtual_method(c23_receiver, "setBasicColor", "setBasicColor(BasicColor|)", (void*) &GDGameLayer_setBasicColor))(c23_receiver, J_L(J_F(layer->gdObject)->basicColor)); }));
                    break;
                case 2:
                    J_S(J_SET(J_F(layer->gdObject)->opacity, J_X(((float) (J_X(((double) J_F(this->opacity)) + J_X((J_X(J_F(this->target) - ((double) J_F(this->opacity)))) * ease)))))));
                    J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(c23_receiver, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(c23_receiver, 0); }));
                    break;
                case 3:
                    J_S(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_effects)) java_virtual_method(c23_receiver, "effects", "effects(GDGameLayer|)", (void*) &GDInstructionState_effects))(c23_receiver, layer); }))); HashMap_put(jo1, J_F(this->effect), J_X(java_string_of(J_X(((bool) ((bool) (on != J_F(this->original)))))))); }));
                    break;
            }
        }
}

