#ifndef ORG_ALLBINARY_MEDIA_AUDIO_MUSIC_MUSICMANAGERFACTORY_H
#define ORG_ALLBINARY_MEDIA_AUDIO_MUSIC_MUSICMANAGERFACTORY_H
/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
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
typedef struct MusicManager MusicManager;
typedef struct MusicService MusicService;
typedef struct BasicArrayList BasicArrayList;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct MusicManagerFactory MusicManagerFactory;
struct MusicManagerFactory {
    char unused;
};
extern const JavaRefs MusicManagerFactory_refs;


MusicManagerFactory* MusicManagerFactory_new(void);
void MusicManagerFactory_init(MusicManagerFactory* this);
#define MusicManagerFactory_new0 MusicManagerFactory_new
#define MusicManagerFactory_init0 MusicManagerFactory_init

MusicManager* MusicManagerFactory_createMusicManager(BasicArrayList* list);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void MusicManagerFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void MusicManagerFactory_register(void);


#endif // ORG_ALLBINARY_MEDIA_AUDIO_MUSIC_MUSICMANAGERFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_MEDIA_AUDIO_MUSIC_MUSICMANAGERFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_MEDIA_AUDIO_MUSIC_MUSICMANAGERFACTORY_H_AFTER_STRUCT



#if __has_include("org/allbinary/media/audio/music/MusicManager.h")
#include "org/allbinary/media/audio/music/MusicManager.h"
#endif

#endif // ORG_ALLBINARY_MEDIA_AUDIO_MUSIC_MUSICMANAGERFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
