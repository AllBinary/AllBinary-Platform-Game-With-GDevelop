<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>#ifndef ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSPECIALANIMATIONRESOURCES_H
#define ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSPECIALANIMATIONRESOURCES_H
/*
 *instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
 */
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
typedef struct AnimationBehavior AnimationBehavior;
typedef struct SpecialAnimation SpecialAnimation;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/animation/special/SpecialAnimation.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGlobalSpecialAnimationResources GDGlobalSpecialAnimationResources;
struct GDGlobalSpecialAnimationResources {
    SpecialAnimation base;
</xsl:text>
<xsl:for-each select="objects"><xsl:text>    const char* </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_IMAGE_ARRAY_NAME;
    const char* </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_ANIMATION_NAME;
    const char* </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_PROCEDURAL_ANIMATION_NAME;
    const char* </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_RECTANGLE_NAME;
</xsl:text></xsl:for-each>
<xsl:text>};


GDGlobalSpecialAnimationResources* GDGlobalSpecialAnimationResources_new(void);

GDGlobalSpecialAnimationResources* GDGlobalSpecialAnimationResources_getInstance(void);

void GDGlobalSpecialAnimationResources_init(GDGlobalSpecialAnimationResources* this);
#define GDGlobalSpecialAnimationResources_new0 GDGlobalSpecialAnimationResources_new
#define GDGlobalSpecialAnimationResources_init0 GDGlobalSpecialAnimationResources_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGlobalSpecialAnimationResources_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGlobalSpecialAnimationResources_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSPECIALANIMATIONRESOURCES_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSPECIALANIMATIONRESOURCES_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSPECIALANIMATIONRESOURCES_H_AFTER_STRUCT

#include "org/allbinary/animation/special/SpecialAnimation.h"



#endif // ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSPECIALANIMATIONRESOURCES_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
//@@ABSOURCE@@
// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDGlobalSpecialAnimationResources.h"
#include "org/allbinary/animation/AnimationBehavior.h"


static GDGlobalSpecialAnimationResources* GDGlobalSpecialAnimationResources_instance;



void GDGlobalSpecialAnimationResources_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDGlobalSpecialAnimationResources_instance = GDGlobalSpecialAnimationResources_new();
}

void GDGlobalSpecialAnimationResources_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGlobalSpecialAnimationResources", "SpecialAnimation");
    java_register_method("GDGlobalSpecialAnimationResources", "&lt;new&gt;", (void*) GDGlobalSpecialAnimationResources_new);
}

static void GDGlobalSpecialAnimationResources_initFields(GDGlobalSpecialAnimationResources* this) {
</xsl:text>
<xsl:for-each select="objects"><xsl:text>    this-&gt;</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_image_array";
    this-&gt;</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_ANIMATION_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_animation";
    this-&gt;</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_procedural_animation";
    this-&gt;</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_rectangle";
</xsl:text></xsl:for-each>
<xsl:text>
}


GDGlobalSpecialAnimationResources* GDGlobalSpecialAnimationResources_getInstance(void) {
    GDGlobalSpecialAnimationResources_staticInit();
        return (GDGlobalSpecialAnimationResources_staticInit(), GDGlobalSpecialAnimationResources_instance);
}


void GDGlobalSpecialAnimationResources_init(GDGlobalSpecialAnimationResources* this) {
    GDGlobalSpecialAnimationResources_register();
    GDGlobalSpecialAnimationResources_staticInit();
        SpecialAnimation_init(&amp;this-&gt;base, AnimationBehavior_getInstance());
        GDGlobalSpecialAnimationResources_initFields(this);
}

GDGlobalSpecialAnimationResources* GDGlobalSpecialAnimationResources_new(void) {
    GDGlobalSpecialAnimationResources* this = java_object_alloc(sizeof(GDGlobalSpecialAnimationResources), "GDGlobalSpecialAnimationResources");
    GDGlobalSpecialAnimationResources_init(this);
    return this;
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
