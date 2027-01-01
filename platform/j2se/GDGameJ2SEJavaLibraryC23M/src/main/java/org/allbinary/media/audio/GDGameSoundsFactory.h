#ifndef ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDSFACTORY_H
#define ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDSFACTORY_H
/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.media.audio

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDGameSounds GDGameSounds;
typedef struct SoundsFactoryInterface SoundsFactoryInterface;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameSoundsFactory GDGameSoundsFactory;
struct GDGameSoundsFactory {
    char unused;
};
extern const JavaRefs GDGameSoundsFactory_refs;


GDGameSoundsFactory* GDGameSoundsFactory_new(void);
void GDGameSoundsFactory_init(GDGameSoundsFactory* this);
#define GDGameSoundsFactory_new0 GDGameSoundsFactory_new
#define GDGameSoundsFactory_init0 GDGameSoundsFactory_init

SoundsFactoryInterface* GDGameSoundsFactory_getInstance(void);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameSoundsFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameSoundsFactory_register(void);


#endif // ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDSFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDSFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDSFACTORY_H_AFTER_STRUCT


#if __has_include("org/allbinary/media/audio/SoundsFactoryInterface.h")
#include "org/allbinary/media/audio/SoundsFactoryInterface.h"
#endif

#if __has_include("org/allbinary/media/audio/SoundsFactoryInterface.h")
#include "org/allbinary/media/audio/SoundsFactoryInterface.h"
#endif

#endif // ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDSFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
