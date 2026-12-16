<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>#ifndef ORG_ALLBINARY_GAME_GDGAMECOMMANDFACTORY_H
#define ORG_ALLBINARY_GAME_GDGAMECOMMANDFACTORY_H
/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.game

#include &lt;ctype.h&gt;
#include &lt;math.h&gt;
#include &lt;stdint.h&gt;
#include &lt;stdio.h&gt;
#include &lt;stdlib.h&gt;
#include &lt;string.h&gt;
#include &lt;strings.h&gt;
#include "allbinary_java.h"
typedef struct Command Command;
typedef struct StringUtil StringUtil;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameCommandFactory GDGameCommandFactory;
struct GDGameCommandFactory {
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>    Command* </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="translate(name, ' ', '_')"/></xsl:call-template><xsl:text>_GD_LAYOUT;
</xsl:text></xsl:for-each>
<xsl:text>};


GDGameCommandFactory* GDGameCommandFactory_new(void);
void GDGameCommandFactory_init(GDGameCommandFactory* this);

GDGameCommandFactory* GDGameCommandFactory_getInstance(void);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameCommandFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameCommandFactory_register(void);


#endif // ORG_ALLBINARY_GAME_GDGAMECOMMANDFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_GDGAMECOMMANDFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_GDGAMECOMMANDFACTORY_H_AFTER_STRUCT


#if __has_include("javax/microedition/lcdui/Command.h")
#include "javax/microedition/lcdui/Command.h"
#endif


#endif // ORG_ALLBINARY_GAME_GDGAMECOMMANDFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
//@@ABSOURCE@@
// Generated Code Do Not Modify
#include "org/allbinary/game/GDGameCommandFactory.h"
#include "javax/microedition/lcdui/Command.h"
#include "org/allbinary/logic/string/StringUtil.h"
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif


static GDGameCommandFactory* GDGameCommandFactory_instance;


void GDGameCommandFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDGameCommandFactory_instance = GDGameCommandFactory_new();
}

void GDGameCommandFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameCommandFactory", nullptr);
    java_register_method("GDGameCommandFactory", "&lt;new&gt;", (void*) GDGameCommandFactory_new);
}

static void GDGameCommandFactory_initFields(GDGameCommandFactory* this) {
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>    this-&gt;</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="translate(name, ' ', '_')"/></xsl:call-template><xsl:text>_GD_LAYOUT = Command_new4("</xsl:text><xsl:value-of select="name"/><xsl:text>", StringUtil_getInstance()-&gt;EMPTY_STRING, (Command_staticInit(), Command_SCREEN), 1);
</xsl:text></xsl:for-each>
<xsl:text>
}

void GDGameCommandFactory_init(GDGameCommandFactory* this) {
    GDGameCommandFactory_register();
    GDGameCommandFactory_staticInit();
    GDGameCommandFactory_initFields(this);
}

GDGameCommandFactory* GDGameCommandFactory_new(void) {
    GDGameCommandFactory* this = java_object_alloc(sizeof(GDGameCommandFactory), "GDGameCommandFactory");
    GDGameCommandFactory_init(this);
    return this;
}


GDGameCommandFactory* GDGameCommandFactory_getInstance(void) {
    GDGameCommandFactory_staticInit();
        return (GDGameCommandFactory_staticInit(), GDGameCommandFactory_instance);
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
