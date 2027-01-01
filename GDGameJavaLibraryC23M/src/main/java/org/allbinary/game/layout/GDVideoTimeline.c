// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDVideoTimeline.h"


GDVideoTimeline* GDVideoTimeline_EMPTY;
JAVA_REFS_OF(GDVideoTimeline, nullptr, JAVA_FIELD_OFFSET(GDVideoTimeline, frames), JAVA_FIELD_OFFSET(GDVideoTimeline, stripSize), JAVA_FIELD_OFFSET(GDVideoTimeline, rate), JAVA_FIELD_OFFSET(GDVideoTimeline, time), JAVA_FIELD_OFFSET(GDVideoTimeline, playing), JAVA_FIELD_OFFSET(GDVideoTimeline, loop), JAVA_FIELD_OFFSET(GDVideoTimeline, muted), JAVA_FIELD_OFFSET(GDVideoTimeline, toggleHeld), JAVA_FIELD_OFFSET(GDVideoTimeline, playingAtToggle), JAVA_FIELD_OFFSET(GDVideoTimeline, volume), -1);


















static int32_t GDVideoTimeline_frame(GDVideoTimeline* this);



static void GDVideoTimeline_staticInitBody(void) {
    J_S(J_SET(GDVideoTimeline_EMPTY, J_X(GDVideoTimeline_new(0, 1, 1, false, 0))));
}

void GDVideoTimeline_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layout.GDVideoTimeline", GDVideoTimeline_staticInitBody);
}

void GDVideoTimeline_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDVideoTimeline", nullptr);
    java_register_class_name("GDVideoTimeline", "org.allbinary.game.layout.GDVideoTimeline");
    java_register_method("GDVideoTimeline", "toggleRequested", (void*) GDVideoTimeline_toggleRequested);
    java_register_method("GDVideoTimeline", "toggleRequested(boolean|)", (void*) GDVideoTimeline_toggleRequested);
    java_register_method("GDVideoTimeline", "toggleRequested@2", (void*) GDVideoTimeline_toggleRequested);
    java_register_method("GDVideoTimeline", "play", (void*) GDVideoTimeline_play);
    java_register_method("GDVideoTimeline", "play()", (void*) GDVideoTimeline_play);
    java_register_method("GDVideoTimeline", "play@1", (void*) GDVideoTimeline_play);
    java_register_method("GDVideoTimeline", "pause", (void*) GDVideoTimeline_pause);
    java_register_method("GDVideoTimeline", "pause()", (void*) GDVideoTimeline_pause);
    java_register_method("GDVideoTimeline", "pause@1", (void*) GDVideoTimeline_pause);
    java_register_method("GDVideoTimeline", "playing", (void*) GDVideoTimeline_playing);
    java_register_method("GDVideoTimeline", "playing()", (void*) GDVideoTimeline_playing);
    java_register_method("GDVideoTimeline", "playing@1", (void*) GDVideoTimeline_playing);
    java_register_method("GDVideoTimeline", "wasPlaying", (void*) GDVideoTimeline_wasPlaying);
    java_register_method("GDVideoTimeline", "wasPlaying()", (void*) GDVideoTimeline_wasPlaying);
    java_register_method("GDVideoTimeline", "wasPlaying@1", (void*) GDVideoTimeline_wasPlaying);
    java_register_method("GDVideoTimeline", "looping", (void*) GDVideoTimeline_looping);
    java_register_method("GDVideoTimeline", "looping()", (void*) GDVideoTimeline_looping);
    java_register_method("GDVideoTimeline", "looping@1", (void*) GDVideoTimeline_looping);
    java_register_method("GDVideoTimeline", "muted", (void*) GDVideoTimeline_muted);
    java_register_method("GDVideoTimeline", "muted()", (void*) GDVideoTimeline_muted);
    java_register_method("GDVideoTimeline", "muted@1", (void*) GDVideoTimeline_muted);
    java_register_method("GDVideoTimeline", "loop", (void*) GDVideoTimeline_loop);
    java_register_method("GDVideoTimeline", "loop(boolean|)", (void*) GDVideoTimeline_loop);
    java_register_method("GDVideoTimeline", "loop@2", (void*) GDVideoTimeline_loop);
    java_register_method("GDVideoTimeline", "mute", (void*) GDVideoTimeline_mute);
    java_register_method("GDVideoTimeline", "mute(boolean|)", (void*) GDVideoTimeline_mute);
    java_register_method("GDVideoTimeline", "mute@2", (void*) GDVideoTimeline_mute);
    java_register_method("GDVideoTimeline", "volume", (void*) GDVideoTimeline_volume2);
    java_register_method("GDVideoTimeline", "volume(double|)", (void*) GDVideoTimeline_volume2);
    java_register_method("GDVideoTimeline", "volume@2", (void*) GDVideoTimeline_volume2);
    java_register_method("GDVideoTimeline", "volume()", (void*) GDVideoTimeline_volume1);
    java_register_method("GDVideoTimeline", "volume@1", (void*) GDVideoTimeline_volume1);
    java_register_method("GDVideoTimeline", "duration", (void*) GDVideoTimeline_duration);
    java_register_method("GDVideoTimeline", "duration()", (void*) GDVideoTimeline_duration);
    java_register_method("GDVideoTimeline", "duration@1", (void*) GDVideoTimeline_duration);
    java_register_method("GDVideoTimeline", "time", (void*) GDVideoTimeline_time);
    java_register_method("GDVideoTimeline", "time()", (void*) GDVideoTimeline_time);
    java_register_method("GDVideoTimeline", "time@1", (void*) GDVideoTimeline_time);
    java_register_method("GDVideoTimeline", "seek", (void*) GDVideoTimeline_seek);
    java_register_method("GDVideoTimeline", "seek(double|)", (void*) GDVideoTimeline_seek);
    java_register_method("GDVideoTimeline", "seek@2", (void*) GDVideoTimeline_seek);
    java_register_method("GDVideoTimeline", "advance", (void*) GDVideoTimeline_advance);
    java_register_method("GDVideoTimeline", "advance(long|)", (void*) GDVideoTimeline_advance);
    java_register_method("GDVideoTimeline", "advance@2", (void*) GDVideoTimeline_advance);
    java_register_method("GDVideoTimeline", "frame", (void*) GDVideoTimeline_frame);
    java_register_method("GDVideoTimeline", "frame()", (void*) GDVideoTimeline_frame);
    java_register_method("GDVideoTimeline", "frame@1", (void*) GDVideoTimeline_frame);
    java_register_method("GDVideoTimeline", "strip", (void*) GDVideoTimeline_strip);
    java_register_method("GDVideoTimeline", "strip()", (void*) GDVideoTimeline_strip);
    java_register_method("GDVideoTimeline", "strip@1", (void*) GDVideoTimeline_strip);
    java_register_method("GDVideoTimeline", "offset", (void*) GDVideoTimeline_offset);
    java_register_method("GDVideoTimeline", "offset()", (void*) GDVideoTimeline_offset);
    java_register_method("GDVideoTimeline", "offset@1", (void*) GDVideoTimeline_offset);
    registered = true;
}

static void GDVideoTimeline_initFields(GDVideoTimeline* this) {
    
    
    
    
    
    
    
    
    
    
}


void GDVideoTimeline_init(GDVideoTimeline* this, int32_t frames, int32_t stripSize, double rate, bool loop, double volume) {
    GDVideoTimeline_register();
    GDVideoTimeline_staticInit();
    GDVideoTimeline_initFields(this);
        if (frames < 0 || stripSize < 1 || !(rate > 0.0)) {
            java_throw(J_X(java_exception_new("IllegalArgumentException", "Invalid video dimensions")));
        }
        J_S(J_SET(this->frames, frames));
        J_S(J_SET(this->stripSize, stripSize));
        J_S(J_SET(this->rate, rate));
        J_S(J_SET(this->loop, loop));
        J_S(J_SET(this->volume, J_X(JAVA_MAX(0, J_X(JAVA_MIN(100, volume))))));
}

GDVideoTimeline* GDVideoTimeline_new(int32_t frames, int32_t stripSize, double rate, bool loop, double volume) {
    GDVideoTimeline* this = JAVA_NEW(GDVideoTimeline);
    GDVideoTimeline_init(this, frames, stripSize, rate, loop, volume);
    return this;
}


bool GDVideoTimeline_toggleRequested(GDVideoTimeline* this, bool down) {
        bool edge = J_X(J_X(J_X(down && J_X(!J_F(this->toggleHeld))) && J_X(J_F(this->frames) > 0)));
        if (edge) {
            J_S(J_SET(this->playingAtToggle, J_F(this->playing)));
        }
        J_S(J_SET(this->toggleHeld, J_X(down && J_X(J_F(this->frames) > 0))));
        return edge;
}


void GDVideoTimeline_play(GDVideoTimeline* this) {
        if (J_X(J_F(this->frames) == 0)) {
            return;
        }
        if (J_X(({ auto jo1 = J_X(J_F(this->time)); (bool) (jo1 >= J_X(((typeof(&GDVideoTimeline_duration)) java_virtual_method(this, "duration", "duration()", (void*) &GDVideoTimeline_duration))(this))); }))) {
            J_S(J_SET(this->time, 0.0));
        }
        J_S(J_SET(this->playing, true));
}


void GDVideoTimeline_pause(GDVideoTimeline* this) {
        J_S(J_SET(this->playing, false));
}


bool GDVideoTimeline_playing(GDVideoTimeline* this) {
        return J_X(J_F(this->playing));
}


bool GDVideoTimeline_wasPlaying(GDVideoTimeline* this) {
        return J_X(J_F(this->playingAtToggle));
}


bool GDVideoTimeline_looping(GDVideoTimeline* this) {
        return J_X(J_F(this->loop));
}


bool GDVideoTimeline_muted(GDVideoTimeline* this) {
        return J_X(J_F(this->muted));
}


void GDVideoTimeline_loop(GDVideoTimeline* this, bool enabled) {
        if (J_X(J_F(this->frames) > 0)) {
            J_S(J_SET(this->loop, enabled));
        }
}


void GDVideoTimeline_mute(GDVideoTimeline* this, bool enabled) {
        if (J_X(J_F(this->frames) > 0)) {
            J_S(J_SET(this->muted, enabled));
        }
}


void GDVideoTimeline_volume2(GDVideoTimeline* this, double value) {
        if (J_X(J_F(this->frames) > 0)) {
            J_S(J_SET(this->volume, J_X(JAVA_MAX(0, J_X(JAVA_MIN(100, value))))));
        }
}


// Java overloaded method: C needs a different name
double GDVideoTimeline_volume1(GDVideoTimeline* this) {
        return J_X(J_F(this->volume));
}


double GDVideoTimeline_duration(GDVideoTimeline* this) {
        return J_X(J_X(((double) J_F(this->frames)) / J_F(this->rate)));
}


double GDVideoTimeline_time(GDVideoTimeline* this) {
        return J_X(J_F(this->time));
}


void GDVideoTimeline_seek(GDVideoTimeline* this, double seconds) {
        if (J_X(J_X(J_F(this->frames) > 0) && J_X(!J_X(isnan(seconds))))) {
            J_S(J_SET(this->time, J_X(JAVA_MAX(0, J_X(JAVA_MIN(J_X(((typeof(&GDVideoTimeline_duration)) java_virtual_method(this, "duration", "duration()", (void*) &GDVideoTimeline_duration))(this)), seconds))))));
        }
}


void GDVideoTimeline_advance(GDVideoTimeline* this, int64_t milliseconds) {
        if (J_X(J_X(!J_F(this->playing)) || milliseconds <= 0LL)) {
            return;
        }
        this->time += ((double) milliseconds) * 0.001;
        if (J_X(({ auto jo1 = J_X(J_F(this->time)); (bool) (jo1 >= J_X(((typeof(&GDVideoTimeline_duration)) java_virtual_method(this, "duration", "duration()", (void*) &GDVideoTimeline_duration))(this))); }))) {
            if (J_F(this->loop)) {
                J_S(({ auto jold = J_L(this->time); this->time = (typeof_unqual(this->time)) (__builtin_fmod(jold, (J_X(((typeof(&GDVideoTimeline_duration)) java_virtual_method(this, "duration", "duration()", (void*) &GDVideoTimeline_duration))(this))))); }));
            } else {
                J_S(J_SET(this->time, J_X(((typeof(&GDVideoTimeline_duration)) java_virtual_method(this, "duration", "duration()", (void*) &GDVideoTimeline_duration))(this))));
                J_S(J_SET(this->playing, false));
            }
        }
}


static int32_t GDVideoTimeline_frame(GDVideoTimeline* this) {
        return J_X(J_X(JAVA_MAX(0, J_X(JAVA_MIN(J_X(J_F(this->frames) - 1), J_X(java_double_to_int32((J_X(J_F(this->time) * J_F(this->rate))))))))));
}


int32_t GDVideoTimeline_strip(GDVideoTimeline* this) {
        return J_X(J_X(java_int32_divide(J_X(GDVideoTimeline_frame(this)), J_F(this->stripSize))));
}


int32_t GDVideoTimeline_offset(GDVideoTimeline* this) {
        return J_X(J_X(java_int32_remainder(J_X(GDVideoTimeline_frame(this)), J_F(this->stripSize))));
}

