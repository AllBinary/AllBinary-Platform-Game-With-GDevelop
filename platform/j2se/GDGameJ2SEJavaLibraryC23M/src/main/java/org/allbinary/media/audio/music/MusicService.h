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
extern const JavaRefs MusicService_refs;


MusicService* MusicService_new(void);
void MusicService_init(MusicService* this);
#define MusicService_new0 MusicService_new
#define MusicService_init0 MusicService_init
#ifndef MusicService_onBind
#define MusicService_onBind BaseMusicService_onBind
#endif
#ifndef MusicService_onCreate
#define MusicService_onCreate BaseMusicService_onCreate
#endif
#ifndef MusicService_onDestroy
#define MusicService_onDestroy BaseMusicService_onDestroy
#endif
#ifndef MusicService_pause
#define MusicService_pause BaseMusicService_pause
#endif
#ifndef MusicService_resume
#define MusicService_resume BaseMusicService_resume
#endif
#ifndef MusicService_start
#define MusicService_start BaseMusicService_start
#endif
#ifndef MusicService_onStart
#define MusicService_onStart BaseMusicService_onStart
#endif
#ifndef MusicService_onStartCommand
#define MusicService_onStartCommand BaseMusicService_onStartCommand
#endif
#ifndef MusicService_onStartCommandIntent
#define MusicService_onStartCommandIntent BaseMusicService_onStartCommandIntent
#endif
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
