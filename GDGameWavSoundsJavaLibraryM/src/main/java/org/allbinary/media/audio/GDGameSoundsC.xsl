<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>#ifndef ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDS_H
#define ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDS_H
/*
 *game
 */
// Generated Code Do Not Modify
// package org.allbinary.media.audio

#include &lt;ctype.h&gt;
#include &lt;math.h&gt;
#include &lt;stdint.h&gt;
#include &lt;stdio.h&gt;
#include &lt;stdlib.h&gt;
#include &lt;string.h&gt;
#include &lt;strings.h&gt;
#include "allbinary_java.h"
typedef struct BaseSoundsFactory BaseSoundsFactory;
typedef struct Sound Sound;
typedef struct SelectSound SelectSound;
typedef struct ErrorSound ErrorSound;
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>typedef struct GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory;
typedef struct GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory;
</xsl:text></xsl:for-each>
<xsl:text>typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/media/audio/BaseSoundsFactory.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameSounds GDGameSounds;
struct GDGameSounds {
    BaseSoundsFactory base;
    Sound** soundInterfaceArray;
};


GDGameSounds* GDGameSounds_new(void);
void GDGameSounds_init(GDGameSounds* this);

void GDGameSounds_initMethod(GDGameSounds* this);

Sound** GDGameSounds_getSoundInterfaceArray(GDGameSounds* this);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameSounds_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameSounds_register(void);


#endif // ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDS_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDS_H_AFTER_STRUCT
#define ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDS_H_AFTER_STRUCT

#include "org/allbinary/media/audio/BaseSoundsFactory.h"

#if __has_include("org/allbinary/media/audio/Sound.h")
#include "org/allbinary/media/audio/Sound.h"
#endif


#endif // ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDS_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
//@@ABSOURCE@@
// Generated Code Do Not Modify
#include "org/allbinary/media/audio/GDGameSounds.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#if __has_include("org/allbinary/media/audio/BaseSoundsFactory.h")
#include "org/allbinary/media/audio/BaseSoundsFactory.h"
#endif
#if __has_include("org/allbinary/media/audio/Sound.h")
#include "org/allbinary/media/audio/Sound.h"
#endif
#if __has_include("org/allbinary/media/audio/SelectSound.h")
#include "org/allbinary/media/audio/SelectSound.h"
#endif
#if __has_include("org/allbinary/media/audio/ErrorSound.h")
#include "org/allbinary/media/audio/ErrorSound.h"
#endif
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>#if __has_include("org/allbinary/media/audio/GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.h")
#include "org/allbinary/media/audio/GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.h"
#endif
#if __has_include("org/allbinary/media/audio/GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.h")
#include "org/allbinary/media/audio/GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.h"
#endif
</xsl:text></xsl:for-each>
<xsl:text>




void GDGameSounds_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameSounds_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameSounds", "BaseSoundsFactory");
    java_register_method("GDGameSounds", "&lt;new&gt;", (void*) GDGameSounds_new);
    java_register_method("GDGameSounds", "init", (void*) GDGameSounds_initMethod);
    java_register_method("GDGameSounds", "init()", (void*) GDGameSounds_initMethod);
    java_register_method("GDGameSounds", "init@1", (void*) GDGameSounds_initMethod);
    java_register_method("GDGameSounds", "getSoundInterfaceArray", (void*) GDGameSounds_getSoundInterfaceArray);
    java_register_method("GDGameSounds", "getSoundInterfaceArray()", (void*) GDGameSounds_getSoundInterfaceArray);
    java_register_method("GDGameSounds", "getSoundInterfaceArray@1", (void*) GDGameSounds_getSoundInterfaceArray);
}

static void GDGameSounds_initFields(GDGameSounds* this) {
    this-&gt;soundInterfaceArray = ((Sound**) java_array_new(sizeof(Sound*), 0));
}

void GDGameSounds_init(GDGameSounds* this) {
    GDGameSounds_register();
    GDGameSounds_staticInit();
    BaseSoundsFactory_init(&amp;this-&gt;base);
    GDGameSounds_initFields(this);
}

GDGameSounds* GDGameSounds_new(void) {
    GDGameSounds* this = java_object_alloc(sizeof(GDGameSounds), "GDGameSounds");
    GDGameSounds_init(this);
    return this;
}


void GDGameSounds_initMethod(GDGameSounds* this) {
        int32_t index = 0;
        BasicArrayList* list = BasicArrayListD_new();
        BasicArrayList_add(list, SelectSound_getInstance());
        BasicArrayList_add(list, ErrorSound_getInstance());
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>        GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory* gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory_getInstance();
        BasicArrayList_addAllList(list, gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory-&gt;soundList);
        GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory* gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_getInstance();
        BasicArrayList_addAllList(list, gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory-&gt;soundList);
</xsl:text></xsl:for-each>
<xsl:text>        int32_t size = BasicArrayList_size(list);
        this-&gt;soundInterfaceArray = ((Sound**) java_array_new(sizeof(Sound*), size));
        for (int32_t index2 = 0; index2 &lt; size; index2++) {
            this-&gt;soundInterfaceArray[index2] = ((Sound*) BasicArrayList_get(list, index2));
        }
}


// throws Exception
Sound** GDGameSounds_getSoundInterfaceArray(GDGameSounds* this) {
        return this-&gt;soundInterfaceArray;
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
