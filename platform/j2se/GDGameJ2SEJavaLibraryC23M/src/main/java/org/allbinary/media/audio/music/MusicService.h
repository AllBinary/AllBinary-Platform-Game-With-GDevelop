#ifndef ORG_ALLBINARY_MEDIA_AUDIO_MUSIC_MUSICSERVICE_H
#define ORG_ALLBINARY_MEDIA_AUDIO_MUSIC_MUSICSERVICE_H
// Generated Code Do Not Modify
// package org.allbinary.media.audio.music

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct BaseMusicService BaseMusicService;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/media/audio/music/BaseMusicService.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct MusicService MusicService;
struct MusicService {
    BaseMusicService base;
};


MusicService* MusicService_new(void);
void MusicService_init(MusicService* this);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void MusicService_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void MusicService_register(void);


#endif // ORG_ALLBINARY_MEDIA_AUDIO_MUSIC_MUSICSERVICE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_MEDIA_AUDIO_MUSIC_MUSICSERVICE_H_AFTER_STRUCT
#define ORG_ALLBINARY_MEDIA_AUDIO_MUSIC_MUSICSERVICE_H_AFTER_STRUCT

#include "org/allbinary/media/audio/music/BaseMusicService.h"



#endif // ORG_ALLBINARY_MEDIA_AUDIO_MUSIC_MUSICSERVICE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
