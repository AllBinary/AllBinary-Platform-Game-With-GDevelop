<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:text>#ifndef ORG_ALLBINARY_GAME_MIDLET_GDGAME</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="translate(name, ' ', '_')"/></xsl:call-template><xsl:text>CANVASRUNNABLE_H
#define ORG_ALLBINARY_GAME_MIDLET_GDGAME</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="translate(name, ' ', '_')"/></xsl:call-template><xsl:text>CANVASRUNNABLE_H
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
// package org.allbinary.game.midlet

#include &lt;ctype.h&gt;
#include &lt;math.h&gt;
#include &lt;stdint.h&gt;
#include &lt;stdio.h&gt;
#include &lt;stdlib.h&gt;
#include &lt;string.h&gt;
#include &lt;strings.h&gt;
#include "allbinary_java.h"
typedef struct DemoGameMidletEvent DemoGameMidletEvent;
typedef struct DemoGameMidletStateFactory DemoGameMidletStateFactory;
typedef struct DemoGameMidlet DemoGameMidlet;
typedef struct DemoGameMidletEventHandler DemoGameMidletEventHandler;
typedef struct GDGameMIDlet GDGameMIDlet;
typedef struct CommonStrings CommonStrings;
typedef struct LogUtil LogUtil;
typedef struct ProgressCanvasFactory ProgressCanvasFactory;
typedef struct MyCommandsFactory MyCommandsFactory;
typedef struct ABHashtable ABHashtable;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/Runnable.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable;
struct GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable {
    Runnable Runnable_interface;
    LogUtil* logUtil;
    CommonStrings* commonStrings;
    GDGameMIDlet* demoGameMidlet;
    ABHashtable* hashtable;
    DemoGameMidletEvent* startGameMidletEvent;
};


GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable* GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable_new(DemoGameMidlet* demoGameMidlet, ABHashtable* hashtable);

void GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable_init(GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable* this, DemoGameMidlet* demoGameMidlet, ABHashtable* hashtable);

void GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable_run(GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable* this);
#define GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable_new2 GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable_new
#define GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable_init2 GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable_register(void);


#endif // ORG_ALLBINARY_GAME_MIDLET_GDGAME</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="translate(name, ' ', '_')"/></xsl:call-template><xsl:text>CANVASRUNNABLE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_MIDLET_GDGAME</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="translate(name, ' ', '_')"/></xsl:call-template><xsl:text>CANVASRUNNABLE_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_MIDLET_GDGAME</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="translate(name, ' ', '_')"/></xsl:call-template><xsl:text>CANVASRUNNABLE_H_AFTER_STRUCT

#include "java/lang/Runnable.h"

#if __has_include("org/allbinary/game/GDGameMIDlet.h")
#include "org/allbinary/game/GDGameMIDlet.h"
#endif
#if __has_include("org/allbinary/string/CommonStrings.h")
#include "org/allbinary/string/CommonStrings.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif
#if __has_include("org/allbinary/util/ABHashtable.h")
#include "org/allbinary/util/ABHashtable.h"
#endif
#if __has_include("org/allbinary/game/midlet/DemoGameMidletEvent.h")
#include "org/allbinary/game/midlet/DemoGameMidletEvent.h"
#endif


#endif // ORG_ALLBINARY_GAME_MIDLET_GDGAME</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="translate(name, ' ', '_')"/></xsl:call-template><xsl:text>CANVASRUNNABLE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
//@@ABSOURCE@@
// Generated Code Do Not Modify
#include "org/allbinary/game/midlet/GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable.h"
#include "org/allbinary/game/GDGameMIDlet.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h"
#include "org/allbinary/graphics/displayable/command/MyCommandsFactory.h"
#include "org/allbinary/util/ABHashtable.h"
#if __has_include("org/allbinary/game/midlet/DemoGameMidletEvent.h")
#include "org/allbinary/game/midlet/DemoGameMidletEvent.h"
#endif
#if __has_include("org/allbinary/game/midlet/DemoGameMidletStateFactory.h")
#include "org/allbinary/game/midlet/DemoGameMidletStateFactory.h"
#endif
#if __has_include("org/allbinary/game/midlet/DemoGameMidlet.h")
#include "org/allbinary/game/midlet/DemoGameMidlet.h"
#endif
#if __has_include("org/allbinary/game/midlet/DemoGameMidletEventHandler.h")
#include "org/allbinary/game/midlet/DemoGameMidletEventHandler.h"
#endif
#if __has_include("org/allbinary/graphics/displayable/command/MyCommandsFactory.h")
#include "org/allbinary/graphics/displayable/command/MyCommandsFactory.h"
#endif





void GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable", nullptr);
    java_register_method("GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable", "run", (void*) GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable_run);
    java_register_method("GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable", "run()", (void*) GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable_run);
    java_register_method("GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable", "run@1", (void*) GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable_run);
}

static void GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable_initFields(GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable* this) {
    this-&gt;logUtil = LogUtil_getInstance();
    this-&gt;commonStrings = CommonStrings_getInstance();
    
    
    
}


void GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable_init(GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable* this, DemoGameMidlet* demoGameMidlet, ABHashtable* hashtable) {
    GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable_register();
    GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable_staticInit();
    GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable_initFields(this);
        this-&gt;demoGameMidlet = ((GDGameMIDlet*) demoGameMidlet);
        this-&gt;hashtable = hashtable;
        this-&gt;startGameMidletEvent = DemoGameMidletEvent_new(this, DemoGameMidletStateFactory_getInstance()-&gt;START_GAME);
}

GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable* GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable_new(DemoGameMidlet* demoGameMidlet, ABHashtable* hashtable) {
    GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable* this = java_object_alloc(sizeof(GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable), "GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable");
    GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable_init(this, demoGameMidlet, hashtable);
    return this;
}


void GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable_run(GDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnable* this) {
        JAVA_TRY_NAMED(c23_frame_N66216) {
            LogUtil_putF(this-&gt;logUtil, this-&gt;commonStrings-&gt;START_RUNNABLE, this, this-&gt;commonStrings-&gt;RUN);
            GDGameMIDlet_commandAction(this-&gt;demoGameMidlet, MyCommandsFactory_getInstance()-&gt;SET_DISPLAYABLE, ProgressCanvasFactory_getInstance());
            GameMidlet_stopGameCanvasRunnableInterface(&amp;this-&gt;demoGameMidlet-&gt;base.base.base);
            GameMidlet_setGameCanvasRunnableInterface(&amp;this-&gt;demoGameMidlet-&gt;base.base.base, GDGameMIDlet_createGDGame</xsl:text><xsl:value-of select="name"/><xsl:text>CanvasRunnableInterface(this-&gt;demoGameMidlet));
            JAVA_CALL(GameMidlet_getGameCanvasRunnableInterface(&amp;this-&gt;demoGameMidlet-&gt;base.base.base), setLoadStateHashtable, this-&gt;hashtable);
            GDGameMIDlet_startGameCanvasRunnableInterface(this-&gt;demoGameMidlet);
            DemoGameMidletEventHandler_fireEvent(DemoGameMidletEventHandler_getInstance(), this-&gt;startGameMidletEvent);
            LogUtil_putF(this-&gt;logUtil, this-&gt;commonStrings-&gt;END_RUNNABLE, this, this-&gt;commonStrings-&gt;RUN);
        } JAVA_CATCH(Exception, e) {
            LogUtil_put(this-&gt;logUtil, this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;RUN, e);
        } JAVA_END_TRY;
}

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
