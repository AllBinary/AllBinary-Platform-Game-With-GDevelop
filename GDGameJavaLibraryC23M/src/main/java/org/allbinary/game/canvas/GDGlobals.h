#ifndef ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_H
#define ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_H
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
// package org.allbinary.game.canvas

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDExtensionSound GDExtensionSound;
typedef struct Control Control;
typedef struct RateControl RateControl;
typedef struct GDNode GDNode;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
typedef struct Player Player;
typedef struct NoPlayer NoPlayer;
typedef struct Sound Sound;
typedef struct PlayerComposite PlayerComposite;
typedef struct GroupFactory GroupFactory;
typedef struct NullUtil NullUtil;
typedef struct CommonStrings CommonStrings;
typedef struct ArrayUtil ArrayUtil;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/HashMap.h"
#include "java/util/HashSet.h"
// #include "org/allbinary/media/audio/CompositeSound.h"
#include "java/lang/Integer.h"
#include "java/lang/Number.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGlobals_Channel GDGlobals_Channel;
typedef struct GDGlobals GDGlobals;
struct GDGlobals {
    HashMap* extensionNodes;
    HashMap* implicitStructureStrings;
    int32_t selectedLeaderboardIndex;
    const char* highScoresTitle;
    const char** highScoresNameArray;
    int64_t* highScoresLongArray;
    double masterVolume;
    double listenerX;
    double listenerY;
    double listenerZ;
    HashMap* pendingSoundPositions;
    int32_t songShare;
    int32_t soundShare;
    HashMap* songVolumes;
    HashMap* soundChannels;
    HashMap* musicChannels;
    HashSet* loadedSounds;
    HashMap* extensionSounds;
    HashMap* extraChannels;
    NullUtil* nullUtil;
    ArrayUtil* arrayUtil;
    GroupFactory* groupFactory;
    CommonStrings* commonStrings;
};
extern const JavaRefs GDGlobals_refs;


GDGlobals* GDGlobals_new(void);
void GDGlobals_init(GDGlobals* this);
#define GDGlobals_new0 GDGlobals_new
#define GDGlobals_init0 GDGlobals_init

void GDGlobals_registerExtensionNode(GDGlobals* this, const char* name, GDNode* node);

GDNode* GDGlobals_extensionNode(GDGlobals* this, const char* name, void* registry);

void GDGlobals_positionSound(GDGlobals* this, int32_t index, double x, double y, double z);

void GDGlobals_moveListener(GDGlobals* this, double x, double y, double z);

double GDGlobals_masterVolume(GDGlobals* this);

void GDGlobals_setPlaybackVolume(GDGlobals* this, PlayerComposite* player, int32_t requested);

void GDGlobals_setSongVolume(GDGlobals* this, PlayerComposite* player, int32_t requested);

int32_t GDGlobals_songLevel(GDGlobals* this, int32_t requested);

void GDGlobals_setVolumeShares(GDGlobals* this, int32_t songShare, int32_t soundShare);

void GDGlobals_setMasterVolume(GDGlobals* this, double value);

void GDGlobals_playExtensionSound2(GDGlobals* this, const char* name);

void GDGlobals_playExtensionSound3(GDGlobals* this, const char* name, int32_t volume);

PlayerComposite* GDGlobals_prepareAudio(GDGlobals* this, Sound* sound);

void GDGlobals_includeLoadedAudio(GDGlobals* this, BasicArrayList* sounds);

void GDGlobals_unloadAllAudio(GDGlobals* this, BasicArrayList** channels);


void GDGlobals_unloadAudio(GDGlobals* this, Sound* sound);

bool GDGlobals_musicPaused(GDGlobals* this, int32_t index);

bool GDGlobals_musicPlaying(GDGlobals* this, int32_t index);

bool GDGlobals_soundPaused(GDGlobals* this, int32_t index);

bool GDGlobals_soundStopped(GDGlobals* this, int32_t index);

int32_t GDGlobals_channelIndex(GDGlobals* this, GDNode* expression, const char* argument);

BasicArrayList* GDGlobals_channelList(GDGlobals* this, BasicArrayList** channels, int32_t index);

void GDGlobals_stopSoundChannel(GDGlobals* this, int32_t index);

void GDGlobals_stopMusicChannel(GDGlobals* this, int32_t index);

double GDGlobals_pitch(GDGlobals_Channel* channel);

void GDGlobals_applyPitch(PlayerComposite* player, double pitch);

void GDGlobals_trackSound(GDGlobals* this, int32_t index, PlayerComposite* player, int32_t volume);

void GDGlobals_trackMusic(GDGlobals* this, int32_t index, PlayerComposite* player, int32_t volume);
#define GDGlobals_playExtensionSound(...) JAVA_OVERLOADED(GDGlobals_playExtensionSound, __VA_ARGS__)
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGlobals_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGlobals_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

// Sound and music channels have separate identifiers and persist across scenes.
typedef struct GDGlobals_Channel GDGlobals_Channel;
struct GDGlobals_Channel {
    PlayerComposite* player;
    int32_t volume;
    double volumeFraction;
    bool paused;
    bool spatial;
    double x;
    double y;
    double z;
    void* outer_this;
};
extern const JavaRefs GDGlobals_Channel_refs;


GDGlobals_Channel* GDGlobals_Channel_new(PlayerComposite* player, int32_t volume);
    
void GDGlobals_Channel_setVolume(GDGlobals_Channel* this, int32_t volume);
    
void GDGlobals_Channel_init(GDGlobals_Channel* this, PlayerComposite* player, int32_t volume);
#define GDGlobals_Channel_new2 GDGlobals_Channel_new
#define GDGlobals_Channel_init2 GDGlobals_Channel_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGlobals_Channel_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGlobals_Channel_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_H_AFTER_STRUCT

#include "java/util/HashMap.h"
#include "java/util/HashSet.h"
// #include "org/allbinary/media/audio/CompositeSound.h"
#include "java/lang/Integer.h"
#include "java/lang/Number.h"

#if __has_include("org/allbinary/game/layout/GDNode.h")
#include "org/allbinary/game/layout/GDNode.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/media/audio/Sound.h")
#include "org/allbinary/media/audio/Sound.h"
#endif
#if __has_include("org/allbinary/media/audio/PlayerComposite.h")
#include "org/allbinary/media/audio/PlayerComposite.h"
#endif
#if __has_include("org/allbinary/game/identification/GroupFactory.h")
#include "org/allbinary/game/identification/GroupFactory.h"
#endif
#if __has_include("org/allbinary/logic/NullUtil.h")
#include "org/allbinary/logic/NullUtil.h"
#endif
#if __has_include("org/allbinary/string/CommonStrings.h")
#include "org/allbinary/string/CommonStrings.h"
#endif
#if __has_include("org/allbinary/util/ArrayUtil.h")
#include "org/allbinary/util/ArrayUtil.h"
#endif

#if __has_include("org/allbinary/game/layout/GDNode.h")
#include "org/allbinary/game/layout/GDNode.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/media/audio/PlayerComposite.h")
#include "org/allbinary/media/audio/PlayerComposite.h"
#endif

#endif // ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
