<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:text>#ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SPECIALANIMATIONRESOURCES_H
#define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SPECIALANIMATIONRESOURCES_H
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

typedef struct GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources;
struct GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources {
    SpecialAnimation base;
</xsl:text>
<xsl:for-each select="objects"><xsl:text>    const char* </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_IMAGE_ARRAY_NAME;
    const char* </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_ANIMATION_NAME;
    const char* </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_PROCEDURAL_ANIMATION_NAME;
    const char* </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_RECTANGLE_NAME;
</xsl:text></xsl:for-each>
<xsl:text>};


GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources* GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_new(void);

GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources* GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_getInstance(void);

void GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_init(GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources* this);
#define GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_new0 GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_new
#define GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_init0 GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SPECIALANIMATIONRESOURCES_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SPECIALANIMATIONRESOURCES_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SPECIALANIMATIONRESOURCES_H_AFTER_STRUCT

#include "org/allbinary/animation/special/SpecialAnimation.h"



#endif // ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SPECIALANIMATIONRESOURCES_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
//@@ABSOURCE@@
// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources.h"
#include "org/allbinary/animation/AnimationBehavior.h"


static GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources* GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_instance;



void GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_instance = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_new();
}

void GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources", "SpecialAnimation");
    java_register_method("GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources", "&lt;new&gt;", (void*) GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_new);
}

static void GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_initFields(GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources* this) {
</xsl:text>
<xsl:for-each select="objects"><xsl:text>    this-&gt;</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_image_array";
    this-&gt;</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_ANIMATION_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_animation";
    this-&gt;</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_procedural_animation";
    this-&gt;</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_rectangle";
</xsl:text></xsl:for-each>
<xsl:text>
}


GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources* GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_getInstance(void) {
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_staticInit();
        return (GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_staticInit(), GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_instance);
}


void GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_init(GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources* this) {
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_register();
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_staticInit();
        SpecialAnimation_init(&amp;this-&gt;base, AnimationBehavior_getInstance());
        GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_initFields(this);
}

GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources* GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_new(void) {
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources* this = java_object_alloc(sizeof(GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources), "GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources");
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_init(this);
    return this;
}

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
