// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDDeviceVibration.h"


    
GDDeviceVibration_Output* GDDeviceVibration_output;
static bool GDDeviceVibration_platformInstalled = false;
static int32_t* GDDeviceVibration_EMPTY;
JAVA_REFS_OF(GDDeviceVibration, nullptr, JAVA_FIELD_OFFSET(GDDeviceVibration, pattern), JAVA_FIELD_OFFSET(GDDeviceVibration, index), JAVA_FIELD_OFFSET(GDDeviceVibration, remaining), JAVA_FIELD_OFFSET(GDDeviceVibration, pulseCount), JAVA_FIELD_OFFSET(GDDeviceVibration, lastPulse), -1);










static void GDDeviceVibration_play(GDDeviceVibration* this, int32_t* values);


static void GDDeviceVibration_advance3(GDDeviceVibration* this, int64_t elapsed, bool starting);

static void GDDeviceVibration_staticInitBody(void) {
    J_S(J_SET(GDDeviceVibration_output, J_X(GDDeviceVibration_Output_new())));
    J_S(J_SET(GDDeviceVibration_EMPTY, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
}

void GDDeviceVibration_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDDeviceVibration", GDDeviceVibration_staticInitBody);
}

void GDDeviceVibration_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDDeviceVibration", nullptr);
    java_register_class_name("GDDeviceVibration", "org.allbinary.game.canvas.GDDeviceVibration");
    java_register_method("GDDeviceVibration", "<new>", (void*) GDDeviceVibration_new);
    java_register_method("GDDeviceVibration", "pulseCount", (void*) GDDeviceVibration_pulseCount);
    java_register_method("GDDeviceVibration", "pulseCount()", (void*) GDDeviceVibration_pulseCount);
    java_register_method("GDDeviceVibration", "pulseCount@1", (void*) GDDeviceVibration_pulseCount);
    java_register_method("GDDeviceVibration", "lastPulse", (void*) GDDeviceVibration_lastPulse);
    java_register_method("GDDeviceVibration", "lastPulse()", (void*) GDDeviceVibration_lastPulse);
    java_register_method("GDDeviceVibration", "lastPulse@1", (void*) GDDeviceVibration_lastPulse);
    java_register_method("GDDeviceVibration", "active", (void*) GDDeviceVibration_active);
    java_register_method("GDDeviceVibration", "active()", (void*) GDDeviceVibration_active);
    java_register_method("GDDeviceVibration", "active@1", (void*) GDDeviceVibration_active);
    java_register_method("GDDeviceVibration", "stop", (void*) GDDeviceVibration_stop);
    java_register_method("GDDeviceVibration", "stop()", (void*) GDDeviceVibration_stop);
    java_register_method("GDDeviceVibration", "stop@1", (void*) GDDeviceVibration_stop);
    java_register_method("GDDeviceVibration", "start", (void*) GDDeviceVibration_start);
    java_register_method("GDDeviceVibration", "start(int|)", (void*) GDDeviceVibration_start);
    java_register_method("GDDeviceVibration", "start@2", (void*) GDDeviceVibration_start);
    java_register_method("GDDeviceVibration", "startPattern", (void*) GDDeviceVibration_startPattern);
    java_register_method("GDDeviceVibration", "startPattern(String|)", (void*) GDDeviceVibration_startPattern);
    java_register_method("GDDeviceVibration", "startPattern@2", (void*) GDDeviceVibration_startPattern);
    java_register_method("GDDeviceVibration", "play", (void*) GDDeviceVibration_play);
    java_register_method("GDDeviceVibration", "play(int[]|)", (void*) GDDeviceVibration_play);
    java_register_method("GDDeviceVibration", "play@2", (void*) GDDeviceVibration_play);
    java_register_method("GDDeviceVibration", "advance", (void*) GDDeviceVibration_advance2);
    java_register_method("GDDeviceVibration", "advance(long|)", (void*) GDDeviceVibration_advance2);
    java_register_method("GDDeviceVibration", "advance@2", (void*) GDDeviceVibration_advance2);
    java_register_method("GDDeviceVibration", "advance(long|boolean|)", (void*) GDDeviceVibration_advance3);
    java_register_method("GDDeviceVibration", "advance@3", (void*) GDDeviceVibration_advance3);
    registered = true;
}

static void GDDeviceVibration_initFields(GDDeviceVibration* this) {
    J_S(J_SET(this->pattern, J_LS(GDDeviceVibration_staticInit(), GDDeviceVibration_EMPTY)));
    
    
    
    
}

void GDDeviceVibration_init(GDDeviceVibration* this) {
    GDDeviceVibration_register();
    GDDeviceVibration_staticInit();
    GDDeviceVibration_initFields(this);
}

GDDeviceVibration* GDDeviceVibration_new(void) {
    GDDeviceVibration* this = JAVA_NEW(GDDeviceVibration);
    GDDeviceVibration_init(this);
    return this;
}


void GDDeviceVibration_installPlatform(GDDeviceVibration_Output* output) {
    GDDeviceVibration_staticInit();
        J_S(J_SET(GDDeviceVibration_output, output));
        J_S(J_SET(GDDeviceVibration_platformInstalled, true));
}


void GDDeviceVibration_installDisplay(GDDeviceVibration_Output* output) {
    GDDeviceVibration_staticInit();
        if (J_X(!J_F(GDDeviceVibration_platformInstalled))) {
            J_S(J_SET(GDDeviceVibration_output, output));
        }
}


int32_t GDDeviceVibration_pulseCount(GDDeviceVibration* this) {
        return J_X(J_F(this->pulseCount));
}


int32_t GDDeviceVibration_lastPulse(GDDeviceVibration* this) {
        return J_X(J_F(this->lastPulse));
}


bool GDDeviceVibration_active(GDDeviceVibration* this) {
        return J_X(J_X(J_F(this->index) < J_X(java_array_length(J_F(this->pattern)))));
}


void GDDeviceVibration_stop(GDDeviceVibration* this) {
        if (J_X(((typeof(&GDDeviceVibration_active)) java_virtual_method(this, "active", "active()", (void*) &GDDeviceVibration_active))(this))) {
            J_S(({ void* c23_receiver = (void*) (J_LS(GDDeviceVibration_staticInit(), GDDeviceVibration_output)); ((typeof(&GDDeviceVibration_Output_vibrate)) java_virtual_method(c23_receiver, "vibrate", "vibrate(int|)", (void*) &GDDeviceVibration_Output_vibrate))(c23_receiver, 0); }));
        }
        J_S(J_SET(this->pattern, J_LS(GDDeviceVibration_staticInit(), GDDeviceVibration_EMPTY)));
        J_S(J_SET(this->index, 0));
        J_S(J_SET(this->remaining, 0));
}


void GDDeviceVibration_start(GDDeviceVibration* this, int32_t duration) {
        J_S(((typeof(&GDDeviceVibration_stop)) java_virtual_method(this, "stop", "stop()", (void*) &GDDeviceVibration_stop))(this));
        if (duration > 0) {
            J_S(GDDeviceVibration_play(this, J_X(((int32_t*) JAVA_ARRAY_FROM(int32_t, 1, (int32_t[]){ duration })))));
        }
}


void GDDeviceVibration_startPattern(GDDeviceVibration* this, const char* text) {
        J_VAR(const char**, parts, J_X(java_string_split(text, ",", -1)));
        J_VAR(int32_t*, values, J_X(JAVA_ARRAY_NEW(int32_t, J_X(java_array_length(parts)))));
        for (int32_t i = 0; J_X(i < J_X(java_array_length(parts))); i++) {
            { JAVA_TRY_BEGIN(jtry1); if (setjmp(jtry1.jumpBuffer) == 0) {
                J_S(J_SET((*JAVA_AT(values, i)), J_X(JAVA_MAX(0, J_X(java_parse_int32(J_X(java_string_trim(J_F((*JAVA_AT(parts, i))))), 10))))));
            } else if (java_catches(&jtry1, "NumberFormatException")) { JAVA_CATCH_BEGIN(invalid, jtry1);
                return;
            } else { java_throw_exception(jtry1.exception); } }
        }
        J_S(((typeof(&GDDeviceVibration_stop)) java_virtual_method(this, "stop", "stop()", (void*) &GDDeviceVibration_stop))(this));
        J_S(GDDeviceVibration_play(this, values));
}


static void GDDeviceVibration_play(GDDeviceVibration* this, int32_t* values) {
        J_S(J_SET(this->pattern, values));
        J_S(J_SET(this->remaining, J_F((*JAVA_AT(values, 0)))));
        J_S(GDDeviceVibration_advance(this, 0, true));
}


void GDDeviceVibration_advance2(GDDeviceVibration* this, int64_t elapsed) {
        if (elapsed > 0LL) {
            J_S(GDDeviceVibration_advance(this, elapsed, false));
        }
}


// Java overloaded method: C needs a different name
static void GDDeviceVibration_advance3(GDDeviceVibration* this, int64_t elapsed, bool starting) {
        if (J_X(!J_X(((typeof(&GDDeviceVibration_active)) java_virtual_method(this, "active", "active()", (void*) &GDDeviceVibration_active))(this)))) {
            return;
        }
        int32_t previous = J_X(J_F(this->index));
        int64_t delta = J_X(J_X(JAVA_MAX(0LL, elapsed)));
        while (J_X(J_X(((typeof(&GDDeviceVibration_active)) java_virtual_method(this, "active", "active()", (void*) &GDDeviceVibration_active))(this)) && J_X(delta >= ((int64_t) J_F(this->remaining))))) {
            J_S(delta -= J_F(this->remaining));
            this->index++;
            if (J_X(((typeof(&GDDeviceVibration_active)) java_virtual_method(this, "active", "active()", (void*) &GDDeviceVibration_active))(this))) {
                J_S(J_SET(this->remaining, J_L((*JAVA_AT(J_F(this->pattern), J_F(this->index))))));
            }
        }
        if (J_X(!J_X(((typeof(&GDDeviceVibration_active)) java_virtual_method(this, "active", "active()", (void*) &GDDeviceVibration_active))(this)))) {
            return;
        }
        this->remaining -= ((int32_t) delta);
        if (J_X(J_X((J_X(J_F(this->index) & 1)) == 0) && (J_X(J_X(previous != J_F(this->index)) || starting)))) {
            this->pulseCount++;
            J_S(J_SET(this->lastPulse, J_L((*JAVA_AT(J_F(this->pattern), J_F(this->index))))));
            J_S(({ void* c23_receiver = (void*) (J_LS(GDDeviceVibration_staticInit(), GDDeviceVibration_output)); ((typeof(&GDDeviceVibration_Output_vibrate)) java_virtual_method(c23_receiver, "vibrate", "vibrate(int|)", (void*) &GDDeviceVibration_Output_vibrate))(c23_receiver, J_F(this->remaining)); }));
        }
}


JAVA_REFS_OF(GDDeviceVibration_Output, nullptr, -1);

    

static void GDDeviceVibration_Output_staticInitBody(void) {
}

void GDDeviceVibration_Output_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDDeviceVibration$Output", GDDeviceVibration_Output_staticInitBody);
}

void GDDeviceVibration_Output_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDDeviceVibration_Output", nullptr);
    java_register_class_name("GDDeviceVibration_Output", "org.allbinary.game.canvas.GDDeviceVibration$Output");
    java_register_method("GDDeviceVibration_Output", "<new>", (void*) GDDeviceVibration_Output_new);
    java_register_method("GDDeviceVibration_Output", "vibrate", (void*) GDDeviceVibration_Output_vibrate);
    java_register_method("GDDeviceVibration_Output", "vibrate(int|)", (void*) GDDeviceVibration_Output_vibrate);
    java_register_method("GDDeviceVibration_Output", "vibrate@2", (void*) GDDeviceVibration_Output_vibrate);
    registered = true;
}

void GDDeviceVibration_Output_init(GDDeviceVibration_Output* this) {
    GDDeviceVibration_Output_register();
    GDDeviceVibration_Output_staticInit();
}

GDDeviceVibration_Output* GDDeviceVibration_Output_new(void) {
    GDDeviceVibration_Output* this = JAVA_NEW(GDDeviceVibration_Output);
    GDDeviceVibration_Output_init(this);
    return this;
}
    

    void GDDeviceVibration_Output_vibrate(GDDeviceVibration_Output* this, int32_t milliseconds) {
    }

