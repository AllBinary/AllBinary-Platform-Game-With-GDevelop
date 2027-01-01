#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDVIDEOTIMELINE_H
#define ORG_ALLBINARY_GAME_LAYOUT_GDVIDEOTIMELINE_H
// Generated Code Do Not Modify
// package org.allbinary.game.layout

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/Double.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Playback clock for an imported silent clip with equally sized strips of video frames. 
typedef struct GDVideoTimeline GDVideoTimeline;
struct GDVideoTimeline {
    int32_t frames;
    int32_t stripSize;
    double rate;
    double time;
    bool playing;
    bool loop;
    bool muted;
    bool toggleHeld;
    bool playingAtToggle;
    double volume;
};
extern const JavaRefs GDVideoTimeline_refs;

extern GDVideoTimeline* GDVideoTimeline_EMPTY;

GDVideoTimeline* GDVideoTimeline_new(int32_t frames, int32_t stripSize, double rate, bool loop, double volume);

void GDVideoTimeline_init(GDVideoTimeline* this, int32_t frames, int32_t stripSize, double rate, bool loop, double volume);

bool GDVideoTimeline_toggleRequested(GDVideoTimeline* this, bool down);

void GDVideoTimeline_play(GDVideoTimeline* this);

void GDVideoTimeline_pause(GDVideoTimeline* this);

bool GDVideoTimeline_playing(GDVideoTimeline* this);

bool GDVideoTimeline_wasPlaying(GDVideoTimeline* this);

bool GDVideoTimeline_looping(GDVideoTimeline* this);

bool GDVideoTimeline_muted(GDVideoTimeline* this);

void GDVideoTimeline_loop(GDVideoTimeline* this, bool enabled);

void GDVideoTimeline_mute(GDVideoTimeline* this, bool enabled);

void GDVideoTimeline_volume2(GDVideoTimeline* this, double value);

double GDVideoTimeline_volume1(GDVideoTimeline* this);

double GDVideoTimeline_duration(GDVideoTimeline* this);

double GDVideoTimeline_time(GDVideoTimeline* this);

void GDVideoTimeline_seek(GDVideoTimeline* this, double seconds);

void GDVideoTimeline_advance(GDVideoTimeline* this, int64_t milliseconds);


int32_t GDVideoTimeline_strip(GDVideoTimeline* this);

int32_t GDVideoTimeline_offset(GDVideoTimeline* this);
#define GDVideoTimeline_volume(...) JAVA_OVERLOADED(GDVideoTimeline_volume, __VA_ARGS__)
#define GDVideoTimeline_new5 GDVideoTimeline_new
#define GDVideoTimeline_init5 GDVideoTimeline_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDVideoTimeline_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDVideoTimeline_register(void);


#endif // ORG_ALLBINARY_GAME_LAYOUT_GDVIDEOTIMELINE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDVIDEOTIMELINE_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYOUT_GDVIDEOTIMELINE_H_AFTER_STRUCT

#include "java/lang/Double.h"



#endif // ORG_ALLBINARY_GAME_LAYOUT_GDVIDEOTIMELINE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
