<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:output method="text"/>
<xsl:template match="/">
<xsl:text>#ifndef ORG_ALLBINARY_GAME_GD_RESOURCE_GD</xsl:text><xsl:value-of select="translate($GDNAME, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>SOUND_H
#define ORG_ALLBINARY_GAME_GD_RESOURCE_GD</xsl:text><xsl:value-of select="translate($GDNAME, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>SOUND_H
// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource

#include &lt;ctype.h&gt;
#include &lt;math.h&gt;
#include &lt;stdint.h&gt;
#include &lt;stdio.h&gt;
#include &lt;stdlib.h&gt;
#include &lt;string.h&gt;
#include &lt;strings.h&gt;
#include "allbinary_java.h"
typedef struct Sound Sound;
typedef struct CompositeSound CompositeSound;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/media/audio/CompositeSound.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound;
struct GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound {
    CompositeSound base;
};


GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound* GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_new(void);

void GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_init(GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound* this);

Sound* GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_getInstance(void);

int32_t GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_getDuration(GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound* this);
#define GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_new0 GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_new
#define GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_init0 GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_register(void);


#endif // ORG_ALLBINARY_GAME_GD_RESOURCE_GD</xsl:text><xsl:value-of select="translate($GDNAME, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>SOUND_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_GD_RESOURCE_GD</xsl:text><xsl:value-of select="translate($GDNAME, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>SOUND_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_GD_RESOURCE_GD</xsl:text><xsl:value-of select="translate($GDNAME, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>SOUND_H_AFTER_STRUCT

#include "org/allbinary/media/audio/CompositeSound.h"

#if __has_include("org/allbinary/media/audio/Sound.h")
#include "org/allbinary/media/audio/Sound.h"
#endif

#if __has_include("org/allbinary/media/audio/Sound.h")
#include "org/allbinary/media/audio/Sound.h"
#endif

#endif // ORG_ALLBINARY_GAME_GD_RESOURCE_GD</xsl:text><xsl:value-of select="translate($GDNAME, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>SOUND_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
//@@ABSOURCE@@
// Generated Code Do Not Modify
#include "org/allbinary/game/gd/resource/GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.h"
#include "org/allbinary/media/audio/Sound.h"


static Sound* GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_soundInterface;




void GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_soundInterface = GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_new();
}

void GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound", "CompositeSound");
    java_register_method("GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound", "&lt;new&gt;", (void*) GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_new);
    java_register_method("GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound", "getDuration", (void*) GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_getDuration);
    java_register_method("GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound", "getDuration()", (void*) GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_getDuration);
    java_register_method("GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound", "getDuration@1", (void*) GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_getDuration);
}


void GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_init(GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound* this) {
    GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_register();
    GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_staticInit();
        CompositeSound_init(&amp;this-&gt;base, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
}

GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound* GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_new(void) {
    GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound* this = java_object_alloc(sizeof(GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound), "GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound");
    GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_init(this);
    return this;
}


Sound* GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_getInstance(void) {
    GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_staticInit();
        return (GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_staticInit(), GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_soundInterface);
}


int32_t GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_getDuration(GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound* this) {
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>;
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
