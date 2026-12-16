<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:variable name="used" select=".//events/actions[type/value = 'PlaySound' or type/value = 'PlaySoundCanal' or type/value = 'PreloadSound' or type/value = 'PlaySoundOnChannel']/parameters[2]"/>
<xsl:text>#ifndef ORG_ALLBINARY_MEDIA_AUDIO_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GAMESOUNDSFACTORY_H
#define ORG_ALLBINARY_MEDIA_AUDIO_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GAMESOUNDSFACTORY_H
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
typedef struct CommonStrings CommonStrings;
typedef struct LogUtil LogUtil;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
// #include "org/allbinary/string/CommonSeps.h"
// #include "org/allbinary/logic/string/StringUtil.h"
// #include "org/allbinary/logic/communication/log/LogFactory.h"
// #include "org/allbinary/util/ArrayUtil.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory;
struct GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory {
    LogUtil* logUtil;
    CommonStrings* commonStrings;
    BasicArrayList* soundList;
};


GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory* GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_new(void);

GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory* GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_getInstance(void);

void GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_init(GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory* this);
#define GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_new0 GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_new
#define GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_init0 GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_register(void);


#endif // ORG_ALLBINARY_MEDIA_AUDIO_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GAMESOUNDSFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_MEDIA_AUDIO_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GAMESOUNDSFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_MEDIA_AUDIO_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GAMESOUNDSFACTORY_H_AFTER_STRUCT

// #include "org/allbinary/string/CommonSeps.h"
// #include "org/allbinary/logic/string/StringUtil.h"
// #include "org/allbinary/logic/communication/log/LogFactory.h"
// #include "org/allbinary/util/ArrayUtil.h"

#if __has_include("org/allbinary/string/CommonStrings.h")
#include "org/allbinary/string/CommonStrings.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif


#endif // ORG_ALLBINARY_MEDIA_AUDIO_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GAMESOUNDSFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
//@@ABSOURCE@@
// Generated Code Do Not Modify
#include "org/allbinary/media/audio/GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"


</xsl:text>
<xsl:for-each select="/game/resources/resources[file = $used and (contains(file, '.ogg') or contains(file, '.wav') or contains(file, '.mp3'))]">
    <xsl:variable name="fileName">
        <xsl:call-template name="after-lastIndexOf">
            <xsl:with-param name="string" select="file"/>
            <xsl:with-param name="char" select="'/'"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="camel">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(substring-before($fileName, '.'), '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="sound" select="translate($camel, ' ', '')"/>
    <xsl:if test="$sound != 'Select' and $sound != 'Error'">
        <xsl:text>#include "org/allbinary/game/gd/resource/GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound.h"
</xsl:text>
    </xsl:if>
</xsl:for-each>
<xsl:text>static GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory* GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_instance;



void GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_instance = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_new();
}

void GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory", nullptr);
    java_register_method("GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory", "&lt;new&gt;", (void*) GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_new);
}

static void GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_initFields(GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory* this) {
    this-&gt;logUtil = LogUtil_getInstance();
    this-&gt;commonStrings = CommonStrings_getInstance();
    this-&gt;soundList = BasicArrayListD_new();
}


GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory* GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_getInstance(void) {
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_staticInit();
        return (GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_staticInit(), GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_instance);
}


void GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_init(GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory* this) {
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_register();
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_staticInit();
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_initFields(this);
        JAVA_TRY_NAMED(c23_frame_N66074) {
            LogUtil_putF(this-&gt;logUtil, this-&gt;commonStrings-&gt;CONSTRUCTOR, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
</xsl:text>
<xsl:for-each select="/game/resources/resources[file = $used and (contains(file, '.ogg') or contains(file, '.wav') or contains(file, '.mp3'))]">
    <xsl:variable name="fileName">
        <xsl:call-template name="after-lastIndexOf">
            <xsl:with-param name="string" select="file"/>
            <xsl:with-param name="char" select="'/'"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="camel">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(substring-before($fileName, '.'), '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="sound" select="translate($camel, ' ', '')"/>
    <xsl:if test="$sound != 'Select' and $sound != 'Error'">
        <xsl:text>            BasicArrayList_add(this-&gt;soundList, GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound_getInstance());
</xsl:text>
    </xsl:if>
</xsl:for-each>
<xsl:text>        } JAVA_CATCH(Exception, e) {
            LogUtil_put(this-&gt;logUtil, this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, e);
        } JAVA_END_TRY;
}

GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory* GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_new(void) {
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory* this = java_object_alloc(sizeof(GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory), "GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory");
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_init(this);
    return this;
}

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
