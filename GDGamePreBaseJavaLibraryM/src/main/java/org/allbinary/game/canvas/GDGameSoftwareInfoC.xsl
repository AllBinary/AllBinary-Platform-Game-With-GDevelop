<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:variable name="shortName">
    <xsl:choose>
        <xsl:when test="properties/shortName"><xsl:value-of select="properties/shortName"/></xsl:when>
        <xsl:otherwise>
            <xsl:call-template name="after-lastIndexOf">
                <xsl:with-param name="string" select="properties/packageName"/>
                <xsl:with-param name="char" select="'.'"/>
            </xsl:call-template>
        </xsl:otherwise>
    </xsl:choose>
</xsl:variable>
<xsl:if test="string-length($shortName) = 0 or string-length($shortName) &gt; 8">
    <xsl:message terminate="yes">Expected a short name of 1 to 8 characters.</xsl:message>
</xsl:if>
<xsl:text>#ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMESOFTWAREINFO_H
#define ORG_ALLBINARY_GAME_CANVAS_GDGAMESOFTWAREINFO_H
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

#include &lt;ctype.h&gt;
#include &lt;math.h&gt;
#include &lt;stdint.h&gt;
#include &lt;stdio.h&gt;
#include &lt;stdlib.h&gt;
#include &lt;string.h&gt;
#include &lt;strings.h&gt;
#include "allbinary_java.h"
typedef struct NullUtil NullUtil;
typedef struct SoftwareInformation SoftwareInformation;
typedef struct ClientInformation ClientInformation;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameSoftwareInfo GDGameSoftwareInfo;
struct GDGameSoftwareInfo {
    char unused;
};

extern void* GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION;

GDGameSoftwareInfo* GDGameSoftwareInfo_new(void);
void GDGameSoftwareInfo_init(GDGameSoftwareInfo* this);

void GDGameSoftwareInfo_setTempClientInformation(ClientInformation* clientInformation);

SoftwareInformation* GDGameSoftwareInfo_getInstance(void);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameSoftwareInfo_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameSoftwareInfo_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDGAMESOFTWAREINFO_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMESOFTWAREINFO_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDGAMESOFTWAREINFO_H_AFTER_STRUCT


#if __has_include("org/allbinary/logic/system/SoftwareInformation.h")
#include "org/allbinary/logic/system/SoftwareInformation.h"
#endif

#if __has_include("org/allbinary/logic/system/SoftwareInformation.h")
#include "org/allbinary/logic/system/SoftwareInformation.h"
#endif

#endif // ORG_ALLBINARY_GAME_CANVAS_GDGAMESOFTWAREINFO_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
//@@ABSOURCE@@
// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDGameSoftwareInfo.h"
#include "org/allbinary/logic/NullUtil.h"
#include "org/allbinary/logic/system/SoftwareInformation.h"
#include "org/allbinary/logic/system/security/licensing/ClientInformation.h"
#if __has_include("org/allbinary/logic/NullUtil.h")
#include "org/allbinary/logic/NullUtil.h"
#endif


void* GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION;
static SoftwareInformation* GDGameSoftwareInfo_SINGLETON;



void GDGameSoftwareInfo_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION = NullUtil_getInstance()-&gt;NULL_OBJECT;
    GDGameSoftwareInfo_SINGLETON = SoftwareInformation_new("</xsl:text><xsl:value-of select="properties/packageName"/><xsl:text>.GDGame", "1.2.0", "</xsl:text><xsl:value-of select="$shortName"/><xsl:text>");
}

void GDGameSoftwareInfo_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameSoftwareInfo", nullptr);
    java_register_method("GDGameSoftwareInfo", "&lt;new&gt;", (void*) GDGameSoftwareInfo_new);
}

void GDGameSoftwareInfo_init(GDGameSoftwareInfo* this) {
    GDGameSoftwareInfo_register();
    GDGameSoftwareInfo_staticInit();
}

GDGameSoftwareInfo* GDGameSoftwareInfo_new(void) {
    GDGameSoftwareInfo* this = java_object_alloc(sizeof(GDGameSoftwareInfo), "GDGameSoftwareInfo");
    GDGameSoftwareInfo_init(this);
    return this;
}


void GDGameSoftwareInfo_setTempClientInformation(ClientInformation* clientInformation) {
    GDGameSoftwareInfo_staticInit();
        GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION = clientInformation;
}


SoftwareInformation* GDGameSoftwareInfo_getInstance(void) {
    GDGameSoftwareInfo_staticInit();
        return (GDGameSoftwareInfo_staticInit(), GDGameSoftwareInfo_SINGLETON);
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
