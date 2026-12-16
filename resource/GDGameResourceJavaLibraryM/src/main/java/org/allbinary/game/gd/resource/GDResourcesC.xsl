<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/template">
<xsl:text>#ifndef ORG_ALLBINARY_GAME_GD_RESOURCE_GDRESOURCES_H
#define ORG_ALLBINARY_GAME_GD_RESOURCE_GDRESOURCES_H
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
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDResources GDResources;
struct GDResources {
    int32_t currentLayoutRequiredTotal;
    const char* BLANK;
</xsl:text>
<xsl:for-each select="resource[not(@icon = 'true') and not(starts-with(@prefix, '//'))]"><xsl:text>    const char* </xsl:text><xsl:value-of select="@name"/><xsl:text>;
</xsl:text></xsl:for-each>
<xsl:text>    const char** resourceStringArray;
};


GDResources* GDResources_new(void);
void GDResources_init(GDResources* this);

GDResources* GDResources_getInstance(void);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDResources_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDResources_register(void);


#endif // ORG_ALLBINARY_GAME_GD_RESOURCE_GDRESOURCES_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_GD_RESOURCE_GDRESOURCES_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_GD_RESOURCE_GDRESOURCES_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_GD_RESOURCE_GDRESOURCES_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
//@@ABSOURCE@@
// Generated Code Do Not Modify
#include "org/allbinary/game/gd/resource/GDResources.h"


static GDResources* GDResources_instance;


void GDResources_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDResources_instance = GDResources_new();
}

void GDResources_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDResources", nullptr);
    java_register_method("GDResources", "&lt;new&gt;", (void*) GDResources_new);
}

static void GDResources_initFields(GDResources* this) {
    
    this-&gt;BLANK = "blank.png";
</xsl:text>
<xsl:for-each select="resource[not(@icon = 'true') and not(starts-with(@prefix, '//'))]"><xsl:text>    this-&gt;</xsl:text><xsl:value-of select="@name"/><xsl:text> = "</xsl:text><xsl:value-of select="@value"/><xsl:text>";
</xsl:text></xsl:for-each>
<xsl:text>    this-&gt;resourceStringArray = ((const char**) java_array_from(sizeof(const char*), sizeof((const char*[]){ this-&gt;BLANK</xsl:text>
<xsl:for-each select="arrayResource[not(starts-with(@prefix, '//'))]"><xsl:text>, this-&gt;</xsl:text><xsl:value-of select="@name"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text>}) / sizeof(const char*), (const char*[]){ this-&gt;BLANK</xsl:text>
<xsl:for-each select="arrayResource[not(starts-with(@prefix, '//'))]"><xsl:text>, this-&gt;</xsl:text><xsl:value-of select="@name"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text>}));
}

void GDResources_init(GDResources* this) {
    GDResources_register();
    GDResources_staticInit();
    GDResources_initFields(this);
}

GDResources* GDResources_new(void) {
    GDResources* this = java_object_alloc(sizeof(GDResources), "GDResources");
    GDResources_init(this);
    return this;
}


GDResources* GDResources_getInstance(void) {
    GDResources_staticInit();
        return (GDResources_staticInit(), GDResources_instance);
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
