<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/template">
<xsl:text>#ifndef ORG_ALLBINARY_GAME_GD_RESOURCE_GDLAZYRESOURCES_H
#define ORG_ALLBINARY_GAME_GD_RESOURCE_GDLAZYRESOURCES_H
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
typedef struct GDResources GDResources;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDLazyResources GDLazyResources;
struct GDLazyResources {
    GDResources* gdResources;
    int32_t* imageResourceWidthArray;
    int32_t* imageResourceHeightArray;
    const char** requiredResourcesBeforeLoadingArray;
};


GDLazyResources* GDLazyResources_new(void);
void GDLazyResources_init(GDLazyResources* this);

GDLazyResources* GDLazyResources_getInstance(void);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDLazyResources_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDLazyResources_register(void);


#endif // ORG_ALLBINARY_GAME_GD_RESOURCE_GDLAZYRESOURCES_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_GD_RESOURCE_GDLAZYRESOURCES_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_GD_RESOURCE_GDLAZYRESOURCES_H_AFTER_STRUCT


#if __has_include("org/allbinary/game/gd/resource/GDResources.h")
#include "org/allbinary/game/gd/resource/GDResources.h"
#endif


#endif // ORG_ALLBINARY_GAME_GD_RESOURCE_GDLAZYRESOURCES_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
//@@ABSOURCE@@
// Generated Code Do Not Modify
#include "org/allbinary/game/gd/resource/GDLazyResources.h"
#if __has_include("org/allbinary/game/gd/resource/GDResources.h")
#include "org/allbinary/game/gd/resource/GDResources.h"
#endif


static GDLazyResources* GDLazyResources_instance;


void GDLazyResources_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDLazyResources_instance = GDLazyResources_new();
}

void GDLazyResources_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDLazyResources", nullptr);
    java_register_method("GDLazyResources", "&lt;new&gt;", (void*) GDLazyResources_new);
}

static void GDLazyResources_initFields(GDLazyResources* this) {
    this-&gt;gdResources = GDResources_getInstance();
    this-&gt;imageResourceWidthArray = ((int32_t*) java_array_from(sizeof(int32_t), sizeof((int32_t[]){ 32</xsl:text>
<xsl:for-each select="width"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text>}) / sizeof(int32_t), (int32_t[]){ 32</xsl:text>
<xsl:for-each select="width"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text>}));
    this-&gt;imageResourceHeightArray = ((int32_t*) java_array_from(sizeof(int32_t), sizeof((int32_t[]){ 32</xsl:text>
<xsl:for-each select="height"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text>}) / sizeof(int32_t), (int32_t[]){ 32</xsl:text>
<xsl:for-each select="height"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text>}));
    this-&gt;requiredResourcesBeforeLoadingArray = ((const char**) java_array_from(sizeof(const char*), sizeof((const char*[]){ </xsl:text><xsl:for-each select="required"><xsl:if test="position() &gt; 1">, </xsl:if><xsl:text>this-&gt;gdResources-&gt;</xsl:text><xsl:value-of select="@name"/></xsl:for-each><xsl:text> }) / sizeof(const char*), (const char*[]){ </xsl:text><xsl:for-each select="required"><xsl:if test="position() &gt; 1">, </xsl:if><xsl:text>this-&gt;gdResources-&gt;</xsl:text><xsl:value-of select="@name"/></xsl:for-each><xsl:text> }));
}

void GDLazyResources_init(GDLazyResources* this) {
    GDLazyResources_register();
    GDLazyResources_staticInit();
    GDLazyResources_initFields(this);
}

GDLazyResources* GDLazyResources_new(void) {
    GDLazyResources* this = java_object_alloc(sizeof(GDLazyResources), "GDLazyResources");
    GDLazyResources_init(this);
    return this;
}


GDLazyResources* GDLazyResources_getInstance(void) {
    GDLazyResources_staticInit();
        return (GDLazyResources_staticInit(), GDLazyResources_instance);
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
