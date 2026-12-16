<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:text>#ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LAYOUTUTIL_H
#define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LAYOUTUTIL_H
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
typedef struct GDConfig GDConfig;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
// #include "org/allbinary/AndroidUtil.h"
// #include "org/allbinary/J2MEUtil.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil;
struct GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil {
    float scale;
};


GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil* GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_new(void);

GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil* GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_getInstance(void);

void GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_init(GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil* this);
#define GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_new0 GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_new
#define GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_init0 GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LAYOUTUTIL_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LAYOUTUTIL_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LAYOUTUTIL_H_AFTER_STRUCT

// #include "org/allbinary/AndroidUtil.h"
// #include "org/allbinary/J2MEUtil.h"



#endif // ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LAYOUTUTIL_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
//@@ABSOURCE@@
// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil.h"
#include "org/allbinary/game/layout/GDConfig.h"
#if __has_include("org/allbinary/game/layout/GDConfig.h")
#include "org/allbinary/game/layout/GDConfig.h"
#endif


static GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil* GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_instance;



void GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_instance = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_new();
}

void GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil", nullptr);
    java_register_method("GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil", "&lt;new&gt;", (void*) GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_new);
}

static void GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_initFields(GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil* this) {
    this-&gt;scale = GDConfig_getGameScale(GDConfig_getInstance(), </xsl:text><xsl:value-of select="/game/properties/scale/android"/><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/html"/><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/j2se"/><xsl:text>);
}


GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil* GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_getInstance(void) {
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_staticInit();
        return (GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_staticInit(), GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_instance);
}


void GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_init(GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil* this) {
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_register();
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_staticInit();
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_initFields(this);
}

GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil* GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_new(void) {
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil* this = java_object_alloc(sizeof(GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil), "GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil");
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_init(this);
    return this;
}

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
