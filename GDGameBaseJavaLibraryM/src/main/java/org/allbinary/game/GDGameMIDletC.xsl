<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>#ifndef ORG_ALLBINARY_GAME_GDGAMEMIDLET_H
#define ORG_ALLBINARY_GAME_GDGAMEMIDLET_H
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
typedef struct GDGameCommandFactory GDGameCommandFactory;
typedef struct Command Command;
typedef struct Displayable Displayable;
</xsl:text>
<xsl:for-each select="layouts">
    <xsl:variable name="layoutName">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(name, '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="commandName">
        <xsl:call-template name="upper-case">
            <xsl:with-param name="text" select="translate(name, ' ', '_')"/>
        </xsl:call-template>
    </xsl:variable>
<xsl:text>typedef struct GDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>Canvas GDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>Canvas;
typedef struct GDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnable GDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnable;
</xsl:text>
</xsl:for-each>
<xsl:text>typedef struct RunnableCanvas RunnableCanvas;
typedef struct GDGameInputMappingHelpPaintable GDGameInputMappingHelpPaintable;
typedef struct GameCommandsFactory GameCommandsFactory;
typedef struct GDGameLayerManager GDGameLayerManager;
typedef struct GDGameSoundsFactory GDGameSoundsFactory;
typedef struct PreLogUtil PreLogUtil;
typedef struct GameGlobalsFactory GameGlobalsFactory;
typedef struct GameInfo GameInfo;
typedef struct GameMode GameMode;
typedef struct GameTypeFactory GameTypeFactory;
typedef struct LicenseCheckRunnableFactory LicenseCheckRunnableFactory;
typedef struct LicensedDemoSetupFactory LicensedDemoSetupFactory;
typedef struct PlayerTypesFactory PlayerTypesFactory;
typedef struct HighScoresCanvasNoInputProcessorFactory HighScoresCanvasNoInputProcessorFactory;
typedef struct GameCanvasRunnableInterface GameCanvasRunnableInterface;
typedef struct GroupFactory GroupFactory;
typedef struct AllBinaryGameLayerManager AllBinaryGameLayerManager;
typedef struct GroupLayerManagerListener GroupLayerManagerListener;
typedef struct LicenseLevelUtil LicenseLevelUtil;
typedef struct LicenseLoadingTypeFactory LicenseLoadingTypeFactory;
typedef struct SpecialDemoGameMidlet SpecialDemoGameMidlet;
typedef struct HelpPaintable HelpPaintable;
typedef struct NoHighScoresFactory NoHighScoresFactory;
typedef struct HighScoresPaintable HighScoresPaintable;
typedef struct HighScoresCanvas HighScoresCanvas;
typedef struct ProgressCanvasFactory ProgressCanvasFactory;
typedef struct BasicColor BasicColor;
typedef struct BasicColorFactory BasicColorFactory;
typedef struct OpenGLESImageExclusionUtil OpenGLESImageExclusionUtil;
typedef struct StdUtil StdUtil;
typedef struct StringMaker StringMaker;
typedef struct ClientInformationFactory ClientInformationFactory;
typedef struct AllBinaryMediaManagerShutdown AllBinaryMediaManagerShutdown;
typedef struct EarlySoundsFactory EarlySoundsFactory;
typedef struct MidletStrings MidletStrings;
typedef struct PrimaryThreadPool PrimaryThreadPool;
typedef struct GameTickTimeDelayHelper GameTickTimeDelayHelper;
typedef struct GameTickTimeDelayHelperFactory GameTickTimeDelayHelperFactory;
typedef struct ABHashtable ABHashtable;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
// #include "org/allbinary/game/canvas/GDGameSoftwareInfo.h"
// #include "org/allbinary/string/CommonStrings.h"
// #include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/game/midlet/SpecialDemoGameMidlet.h"
// #include "org/allbinary/game/score/BasicHighScoresFactory.h"
#include "java/lang/System.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameMIDlet GDGameMIDlet;
struct GDGameMIDlet {
    SpecialDemoGameMidlet base;
    GameTickTimeDelayHelper* gameTickTimeDelayHelper;
    GameGlobalsFactory* gameGlobalsFactory;
};


GDGameMIDlet* GDGameMIDlet_new(ClientInformationFactory* clientInformationFactory);

void GDGameMIDlet_init(GDGameMIDlet* this, ClientInformationFactory* clientInformationFactory);

HelpPaintable* GDGameMIDlet_getHelpPaintable(GDGameMIDlet* this);

GameCanvasRunnableInterface* GDGameMIDlet_createDemoGameCanvasRunnableInterface(GDGameMIDlet* this);

</xsl:text>
<xsl:for-each select="layouts">
    <xsl:variable name="layoutName">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(name, '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="commandName">
        <xsl:call-template name="upper-case">
            <xsl:with-param name="text" select="translate(name, ' ', '_')"/>
        </xsl:call-template>
    </xsl:variable>
<xsl:text></xsl:text>
<xsl:if test="position() = 2 or last() = 1"><xsl:text>GameCanvasRunnableInterface* GDGameMIDlet_createGameCanvasRunnable(GDGameMIDlet* this, AllBinaryGameLayerManager* allBinaryGameLayerManager);

</xsl:text></xsl:if>
<xsl:text>GameCanvasRunnableInterface* GDGameMIDlet_createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface1(GDGameMIDlet* this);

GameCanvasRunnableInterface* GDGameMIDlet_createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface2(GDGameMIDlet* this, AllBinaryGameLayerManager* allBinaryGameLayerManager);

void GDGameMIDlet_setGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface(GDGameMIDlet* this);

</xsl:text>
</xsl:for-each>
<xsl:text>HighScoresCanvas* GDGameMIDlet_createHighScoresCanvas(GDGameMIDlet* this);

int32_t GDGameMIDlet_getHighestLevel(GDGameMIDlet* this);

AllBinaryGameLayerManager* GDGameMIDlet_createGameLayerManager(GDGameMIDlet* this);

void GDGameMIDlet_mediaShutdown(GDGameMIDlet* this);

void GDGameMIDlet_setDisplay(GDGameMIDlet* this, Displayable* newDisplay);

void GDGameMIDlet_startGameCanvasRunnableInterface(GDGameMIDlet* this);

void GDGameMIDlet_commandAction(GDGameMIDlet* this, Command* command, Displayable* displayable2);
</xsl:text>
<xsl:for-each select="layouts">
    <xsl:variable name="layoutName">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(name, '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="commandName">
        <xsl:call-template name="upper-case">
            <xsl:with-param name="text" select="translate(name, ' ', '_')"/>
        </xsl:call-template>
    </xsl:variable>
<xsl:text>#define GDGameMIDlet_createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface(...) JAVA_OVERLOADED(GDGameMIDlet_createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface, __VA_ARGS__)
</xsl:text>
</xsl:for-each>
<xsl:text>#define GDGameMIDlet_new1 GDGameMIDlet_new
#define GDGameMIDlet_init1 GDGameMIDlet_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameMIDlet_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameMIDlet_register(void);


#endif // ORG_ALLBINARY_GAME_GDGAMEMIDLET_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_GDGAMEMIDLET_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_GDGAMEMIDLET_H_AFTER_STRUCT

// #include "org/allbinary/game/canvas/GDGameSoftwareInfo.h"
// #include "org/allbinary/string/CommonStrings.h"
// #include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/game/midlet/SpecialDemoGameMidlet.h"
// #include "org/allbinary/game/score/BasicHighScoresFactory.h"
#include "java/lang/System.h"

#if __has_include("org/allbinary/canvas/GameGlobalsFactory.h")
#include "org/allbinary/canvas/GameGlobalsFactory.h"
#endif
#if __has_include("org/allbinary/time/GameTickTimeDelayHelper.h")
#include "org/allbinary/time/GameTickTimeDelayHelper.h"
#endif

#if __has_include("org/allbinary/game/displayable/canvas/GameCanvasRunnableInterface.h")
#include "org/allbinary/game/displayable/canvas/GameCanvasRunnableInterface.h"
#endif
#if __has_include("org/allbinary/game/layer/AllBinaryGameLayerManager.h")
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"
#endif
#if __has_include("org/allbinary/game/paint/help/HelpPaintable.h")
#include "org/allbinary/game/paint/help/HelpPaintable.h"
#endif
#if __has_include("org/allbinary/game/score/displayable/HighScoresCanvas.h")
#include "org/allbinary/game/score/displayable/HighScoresCanvas.h"
#endif

#endif // ORG_ALLBINARY_GAME_GDGAMEMIDLET_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
//@@ABSOURCE@@
// Generated Code Do Not Modify
#include "org/allbinary/game/GDGameMIDlet.h"
#include "org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.h"
#include "javax/microedition/lcdui/Command.h"
#include "javax/microedition/lcdui/Displayable.h"
</xsl:text>
<xsl:for-each select="layouts">
    <xsl:variable name="layoutName">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(name, '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="commandName">
        <xsl:call-template name="upper-case">
            <xsl:with-param name="text" select="translate(name, ' ', '_')"/>
        </xsl:call-template>
    </xsl:variable>
<xsl:text>#include "org/allbinary/game/canvas/GDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>Canvas.h"
#include "org/allbinary/game/midlet/GDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnable.h"
</xsl:text>
</xsl:for-each>
<xsl:text>#include "org/allbinary/canvas/RunnableCanvas.h"
#include "org/allbinary/game/canvas/GDGameInputMappingHelpPaintable.h"
#include "org/allbinary/game/commands/GameCommandsFactory.h"
#include "org/allbinary/game/layer/GDGameLayerManager.h"
#include "org/allbinary/media/audio/GDGameSoundsFactory.h"
#include "org/allbinary/logic/communication/log/PreLogUtil.h"
#include "org/allbinary/canvas/GameGlobalsFactory.h"
#include "org/allbinary/game/GameInfo.h"
#include "org/allbinary/game/GameMode.h"
#include "org/allbinary/game/GameTypeFactory.h"
#include "org/allbinary/game/midlet/LicenseCheckRunnableFactory.h"
#include "org/allbinary/game/midlet/LicensedDemoSetupFactory.h"
#include "org/allbinary/game/PlayerTypesFactory.h"
#include "org/allbinary/game/score/HighScoresCanvasNoInputProcessorFactory.h"
#include "org/allbinary/game/displayable/canvas/GameCanvasRunnableInterface.h"
#include "org/allbinary/game/identification/GroupFactory.h"
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"
#include "org/allbinary/game/layer/identification/GroupLayerManagerListener.h"
#include "org/allbinary/game/midlet/LicenseLevelUtil.h"
#include "org/allbinary/game/midlet/LicenseLoadingTypeFactory.h"
#include "org/allbinary/game/paint/help/HelpPaintable.h"
#include "org/allbinary/game/score/NoHighScoresFactory.h"
#include "org/allbinary/game/score/HighScoresPaintable.h"
#include "org/allbinary/game/score/displayable/HighScoresCanvas.h"
#include "org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h"
#include "org/allbinary/graphics/color/BasicColor.h"
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#include "org/allbinary/image/opengles/OpenGLESImageExclusionUtil.h"
#include "org/allbinary/logic/StdUtil.h"
#include "org/allbinary/logic/string/StringMaker.h"
#include "org/allbinary/logic/system/security/licensing/ClientInformationFactory.h"
#include "org/allbinary/media/audio/AllBinaryMediaManagerShutdown.h"
#include "org/allbinary/media/audio/EarlySoundsFactory.h"
#include "org/allbinary/midlet/MidletStrings.h"
#include "org/allbinary/thread/PrimaryThreadPool.h"
#include "org/allbinary/time/GameTickTimeDelayHelper.h"
#include "org/allbinary/time/GameTickTimeDelayHelperFactory.h"
#include "org/allbinary/util/ABHashtable.h"
#if __has_include("org/allbinary/game/GDGameCommandFactory.h")
#include "org/allbinary/game/GDGameCommandFactory.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/game/identification/GroupFactory.h")
#include "org/allbinary/game/identification/GroupFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/identification/GroupLayerManagerListener.h")
#include "org/allbinary/game/layer/identification/GroupLayerManagerListener.h"
#endif
#if __has_include("org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h")
#include "org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h"
#endif
#if __has_include("org/allbinary/logic/StdUtil.h")
#include "org/allbinary/logic/StdUtil.h"
#endif
#if __has_include("org/allbinary/thread/PrimaryThreadPool.h")
#include "org/allbinary/thread/PrimaryThreadPool.h"
#endif
#if __has_include("org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h")
#include "org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h"
#endif
#if __has_include("org/allbinary/logic/StdUtil.h")
#include "org/allbinary/logic/StdUtil.h"
#endif
#if __has_include("org/allbinary/thread/PrimaryThreadPool.h")
#include "org/allbinary/thread/PrimaryThreadPool.h"
#endif
#if __has_include("org/allbinary/game/midlet/LicenseLevelUtil.h")
#include "org/allbinary/game/midlet/LicenseLevelUtil.h"
#endif
#if __has_include("org/allbinary/game/GameTypeFactory.h")
#include "org/allbinary/game/GameTypeFactory.h"
#endif
#if __has_include("org/allbinary/game/PlayerTypesFactory.h")
#include "org/allbinary/game/PlayerTypesFactory.h"
#endif
#if __has_include("org/allbinary/midlet/MidletStrings.h")
#include "org/allbinary/midlet/MidletStrings.h"
#endif
#if __has_include("org/allbinary/midlet/MidletStrings.h")
#include "org/allbinary/midlet/MidletStrings.h"
#endif
#if __has_include("org/allbinary/midlet/MidletStrings.h")
#include "org/allbinary/midlet/MidletStrings.h"
#endif
#if __has_include("org/allbinary/game/commands/GameCommandsFactory.h")
#include "org/allbinary/game/commands/GameCommandsFactory.h"
#endif




















void GDGameMIDlet_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameMIDlet_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameMIDlet", "SpecialDemoGameMidlet");
    java_register_method("GDGameMIDlet", "getHelpPaintable", (void*) GDGameMIDlet_getHelpPaintable);
    java_register_method("GDGameMIDlet", "getHelpPaintable()", (void*) GDGameMIDlet_getHelpPaintable);
    java_register_method("GDGameMIDlet", "getHelpPaintable@1", (void*) GDGameMIDlet_getHelpPaintable);
    java_register_method("GDGameMIDlet", "createDemoGameCanvasRunnableInterface", (void*) GDGameMIDlet_createDemoGameCanvasRunnableInterface);
    java_register_method("GDGameMIDlet", "createDemoGameCanvasRunnableInterface()", (void*) GDGameMIDlet_createDemoGameCanvasRunnableInterface);
    java_register_method("GDGameMIDlet", "createDemoGameCanvasRunnableInterface@1", (void*) GDGameMIDlet_createDemoGameCanvasRunnableInterface);
</xsl:text>
<xsl:for-each select="layouts">
    <xsl:variable name="layoutName">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(name, '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="commandName">
        <xsl:call-template name="upper-case">
            <xsl:with-param name="text" select="translate(name, ' ', '_')"/>
        </xsl:call-template>
    </xsl:variable>
<xsl:text></xsl:text>
<xsl:if test="position() = 2 or last() = 1"><xsl:text>    java_register_method("GDGameMIDlet", "createGameCanvasRunnable", (void*) GDGameMIDlet_createGameCanvasRunnable);
    java_register_method("GDGameMIDlet", "createGameCanvasRunnable(AllBinaryGameLayerManager|)", (void*) GDGameMIDlet_createGameCanvasRunnable);
    java_register_method("GDGameMIDlet", "createGameCanvasRunnable@2", (void*) GDGameMIDlet_createGameCanvasRunnable);
</xsl:text></xsl:if>
<xsl:text>    java_register_method("GDGameMIDlet", "createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface", (void*) GDGameMIDlet_createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface1);
    java_register_method("GDGameMIDlet", "createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface()", (void*) GDGameMIDlet_createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface1);
    java_register_method("GDGameMIDlet", "createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface@1", (void*) GDGameMIDlet_createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface1);
    java_register_method("GDGameMIDlet", "createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface(AllBinaryGameLayerManager|)", (void*) GDGameMIDlet_createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface2);
    java_register_method("GDGameMIDlet", "createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface@2", (void*) GDGameMIDlet_createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface2);
    java_register_method("GDGameMIDlet", "setGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface", (void*) GDGameMIDlet_setGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface);
    java_register_method("GDGameMIDlet", "setGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface()", (void*) GDGameMIDlet_setGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface);
    java_register_method("GDGameMIDlet", "setGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface@1", (void*) GDGameMIDlet_setGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface);
</xsl:text>
</xsl:for-each>
<xsl:text>    java_register_method("GDGameMIDlet", "createHighScoresCanvas", (void*) GDGameMIDlet_createHighScoresCanvas);
    java_register_method("GDGameMIDlet", "createHighScoresCanvas()", (void*) GDGameMIDlet_createHighScoresCanvas);
    java_register_method("GDGameMIDlet", "createHighScoresCanvas@1", (void*) GDGameMIDlet_createHighScoresCanvas);
    java_register_method("GDGameMIDlet", "getHighestLevel", (void*) GDGameMIDlet_getHighestLevel);
    java_register_method("GDGameMIDlet", "getHighestLevel()", (void*) GDGameMIDlet_getHighestLevel);
    java_register_method("GDGameMIDlet", "getHighestLevel@1", (void*) GDGameMIDlet_getHighestLevel);
    java_register_method("GDGameMIDlet", "createGameLayerManager", (void*) GDGameMIDlet_createGameLayerManager);
    java_register_method("GDGameMIDlet", "createGameLayerManager()", (void*) GDGameMIDlet_createGameLayerManager);
    java_register_method("GDGameMIDlet", "createGameLayerManager@1", (void*) GDGameMIDlet_createGameLayerManager);
    java_register_method("GDGameMIDlet", "mediaShutdown", (void*) GDGameMIDlet_mediaShutdown);
    java_register_method("GDGameMIDlet", "mediaShutdown()", (void*) GDGameMIDlet_mediaShutdown);
    java_register_method("GDGameMIDlet", "mediaShutdown@1", (void*) GDGameMIDlet_mediaShutdown);
    java_register_method("GDGameMIDlet", "setDisplay", (void*) GDGameMIDlet_setDisplay);
    java_register_method("GDGameMIDlet", "setDisplay(Displayable|)", (void*) GDGameMIDlet_setDisplay);
    java_register_method("GDGameMIDlet", "setDisplay@2", (void*) GDGameMIDlet_setDisplay);
    java_register_method("GDGameMIDlet", "startGameCanvasRunnableInterface", (void*) GDGameMIDlet_startGameCanvasRunnableInterface);
    java_register_method("GDGameMIDlet", "startGameCanvasRunnableInterface()", (void*) GDGameMIDlet_startGameCanvasRunnableInterface);
    java_register_method("GDGameMIDlet", "startGameCanvasRunnableInterface@1", (void*) GDGameMIDlet_startGameCanvasRunnableInterface);
    java_register_method("GDGameMIDlet", "commandAction", (void*) GDGameMIDlet_commandAction);
    java_register_method("GDGameMIDlet", "commandAction(Command|Displayable|)", (void*) GDGameMIDlet_commandAction);
    java_register_method("GDGameMIDlet", "commandAction@3", (void*) GDGameMIDlet_commandAction);
}

static void GDGameMIDlet_initFields(GDGameMIDlet* this) {
    this-&gt;gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_getInstance();
    this-&gt;gameGlobalsFactory = GameGlobalsFactory_getInstance();
}


void GDGameMIDlet_init(GDGameMIDlet* this, ClientInformationFactory* clientInformationFactory) {
    GDGameMIDlet_register();
    GDGameMIDlet_staticInit();
        SpecialDemoGameMidlet_init(&amp;this-&gt;base, clientInformationFactory, LicenseLoadingTypeFactory_getIntance()-&gt;OTHER, LicensedDemoSetupFactory_new(), LicenseCheckRunnableFactory_new());
        GDGameMIDlet_initFields(this);
        int32_t SIZE = </xsl:text><xsl:value-of select="count(//objectsGroups) + count(//objects) + 1"/><xsl:text>;
        const char** groupNames = ((const char**) java_array_new(sizeof(const char*), SIZE));
        const char* GROUP_ = "Group ";
        StringMaker* stringBuilder = StringMaker_new();
        for (int32_t index = 0; index &lt; SIZE; index++) {
            StringMaker_delete(stringBuilder, 0, StringMaker_length(stringBuilder));
            groupNames[index] = java_string_of(StringMaker_appendint(StringMaker_append(stringBuilder, GROUP_), index));
        }
        GroupFactory_initMethod(GroupFactory_getInstance(), ((int16_t) SIZE), groupNames);
        GroupLayerManagerListener_initMethod(GroupLayerManagerListener_getInstance(), SIZE);
        OpenGLESImageExclusionUtil* openGLESImageExclusionUtil = OpenGLESImageExclusionUtil_getInstance();
</xsl:text>
<xsl:for-each select="properties/custom[custom_scale]"><xsl:text>        BasicArrayList_add(openGLESImageExclusionUtil-&gt;list, "</xsl:text><xsl:value-of select="name"/><xsl:text>");
</xsl:text></xsl:for-each>
<xsl:text>}

GDGameMIDlet* GDGameMIDlet_new(ClientInformationFactory* clientInformationFactory) {
    GDGameMIDlet* this = java_object_alloc(sizeof(GDGameMIDlet), "GDGameMIDlet");
    GDGameMIDlet_init(this, clientInformationFactory);
    return this;
}


// throws Exception
HelpPaintable* GDGameMIDlet_getHelpPaintable(GDGameMIDlet* this) {
        return GDGameInputMappingHelpPaintable_getInstance();
}


// throws Exception
</xsl:text>
<xsl:for-each select="layouts">
    <xsl:variable name="layoutName">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(name, '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="commandName">
        <xsl:call-template name="upper-case">
            <xsl:with-param name="text" select="translate(name, ' ', '_')"/>
        </xsl:call-template>
    </xsl:variable>
<xsl:text></xsl:text>
<xsl:if test="position() = 1"><xsl:text>GameCanvasRunnableInterface* GDGameMIDlet_createDemoGameCanvasRunnableInterface(GDGameMIDlet* this) {
        return ((typeof(&amp;GDGameMIDlet_createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface1)) java_virtual_method(this, "createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface@1", "createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface()", (void*) &amp;GDGameMIDlet_createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface1))(this);
}


</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="position() = 2 or last() = 1"><xsl:text>// throws Exception
GameCanvasRunnableInterface* GDGameMIDlet_createGameCanvasRunnable(GDGameMIDlet* this, AllBinaryGameLayerManager* allBinaryGameLayerManager) {
        return ((typeof(&amp;GDGameMIDlet_createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface2)) java_virtual_method(this, "createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface@2", "createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface(AllBinaryGameLayerManager|)", (void*) &amp;GDGameMIDlet_createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface2))(this, allBinaryGameLayerManager);
}


</xsl:text></xsl:if>
<xsl:text>GameCanvasRunnableInterface* GDGameMIDlet_createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface1(GDGameMIDlet* this) {
        return GDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>Canvas_new(this-&gt;base.base.base.base.abeClientInformation, this, ((typeof(&amp;GDGameMIDlet_createGameLayerManager)) java_virtual_method(this, "createGameLayerManager", "createGameLayerManager()", (void*) &amp;GDGameMIDlet_createGameLayerManager))(this));
}


// throws Exception
// Java overloaded method: C needs a different name
GameCanvasRunnableInterface* GDGameMIDlet_createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface2(GDGameMIDlet* this, AllBinaryGameLayerManager* allBinaryGameLayerManager) {
        return GDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>Canvas_new(this-&gt;base.base.base.base.abeClientInformation, this, allBinaryGameLayerManager);
}


// throws Exception
// synchronized
void GDGameMIDlet_setGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface(GDGameMIDlet* this) {
        JAVA_CALL(this-&gt;base.base.base.base.base.logUtil, putF, this-&gt;base.base.base.base.base.commonStrings-&gt;START, this, "setGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>Canvas");
        ProgressCanvas_start(ProgressCanvasFactory_getInstance());
        ABHashtable* hashtable = SpecialDemoGameMidlet_getStartStateHashtable((void*) this);
        SpecialDemoGameMidlet_setStartStateHashtable((void*) this, StdUtil_getInstance()-&gt;NULL_TABLE);
        PrimaryThreadPool_runTask(PrimaryThreadPool_getInstance(), GDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnable_new(this, hashtable));
}


</xsl:text>
</xsl:for-each>
<xsl:text>// throws Exception
HighScoresCanvas* GDGameMIDlet_createHighScoresCanvas(GDGameMIDlet* this) {
        AllBinaryGameLayerManager* layerManager = ((typeof(&amp;GDGameMIDlet_createGameLayerManager)) java_virtual_method(this, "createGameLayerManager", "createGameLayerManager()", (void*) &amp;GDGameMIDlet_createGameLayerManager))(this);
        return HighScoresCanvas_new(this, layerManager, AllBinaryGameLayerManager_getGameInfo(layerManager), HighScoresPaintable_new(), NoHighScoresFactory_getInstance(), HighScoresCanvasNoInputProcessorFactory_new());
}


int32_t GDGameMIDlet_getHighestLevel(GDGameMIDlet* this) {
        PreLogUtil_put("******************Demo Level Limited To: 6", this, "getMaxLevel");
        return LicenseLevelUtil_getMaxLevel(LicenseLevelUtil_getInstance(), (GDGameLayerManager_staticInit(), GDGameLayerManager_MAX_LEVEL), 6);
}


AllBinaryGameLayerManager* GDGameMIDlet_createGameLayerManager(GDGameMIDlet* this) {
        GameInfo* gameInfo = GameInfo_new(GameTypeFactory_getInstance()-&gt;SINGLE_PLAYER, (GameMode_staticInit(), GameMode_SERVER), PlayerTypesFactory_getInstance()-&gt;PLAYER_TYPE_ONE, ((typeof(&amp;GDGameMIDlet_getHighestLevel)) java_virtual_method(this, "getHighestLevel", "getHighestLevel()", (void*) &amp;GDGameMIDlet_getHighestLevel))(this), </xsl:text><xsl:choose><xsl:when test="//variables[name = 'level']">GDGameGlobals_getInstance()-&gt;level</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>);
        BasicColorFactory* basicColorFactory = BasicColorFactory_getInstance();
        BasicColor* backgroundBasicColor = basicColorFactory-&gt;BLACK;
        BasicColor* foregroundBasicColor = basicColorFactory-&gt;WHITE;
        return GDGameLayerManager_new(backgroundBasicColor, foregroundBasicColor, gameInfo);
}


// throws Exception
void GDGameMIDlet_mediaShutdown(GDGameMIDlet* this) {
        JAVA_CALL(this-&gt;base.base.base.base.base.logUtil, putF, this-&gt;base.base.base.base.base.commonStrings-&gt;START, this, "mediaShutdown - postStopGameCanvasRunnableInterface");
        AllBinaryMediaManagerShutdown_shutdown(EarlySoundsFactory_getInstance());
        AllBinaryMediaManagerShutdown_shutdown(GDGameSoundsFactory_getInstance());
        JAVA_CALL(this-&gt;base.base.base.base.base.logUtil, putF, this-&gt;base.base.base.base.base.commonStrings-&gt;END, this, "mediaShutdown - postStopGameCanvasRunnableInterface");
}


void GDGameMIDlet_setDisplay(GDGameMIDlet* this, Displayable* newDisplay) {
        this-&gt;gameGlobalsFactory-&gt;newDisplaybleTime = java_current_time_millis();
        SpecialDemoGameMidlet_setDisplay((&amp;this-&gt;base), newDisplay);
}


// throws Exception
void GDGameMIDlet_startGameCanvasRunnableInterface(GDGameMIDlet* this) {
        this-&gt;gameGlobalsFactory-&gt;newCanvas = true;
        SpecialDemoGameMidlet_startGameCanvasRunnableInterface((&amp;this-&gt;base));
}


// synchronized
void GDGameMIDlet_commandAction(GDGameMIDlet* this, Command* command, Displayable* displayable2) {
        JAVA_TRY_NAMED(c23_frame_N70164) {
            GDGameCommandFactory* gdGameCommandFactory = GDGameCommandFactory_getInstance();
            Displayable* displayable = SpecialDemoGameMidlet_getCurrentDisplayable((void*) this);
            if (java_instanceof(displayable, "RunnableCanvas")) {
                RunnableCanvas* runnableCanvas = ((RunnableCanvas*) displayable);
                RunnableCanvas_end2(runnableCanvas);
            }
            </xsl:text>
<xsl:for-each select="layouts">
    <xsl:variable name="layoutName">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(name, '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="commandName">
        <xsl:call-template name="upper-case">
            <xsl:with-param name="text" select="translate(name, ' ', '_')"/>
        </xsl:call-template>
    </xsl:variable>
<xsl:text>if (java_object_equals(command, JAVA_BOX(gdGameCommandFactory-&gt;</xsl:text><xsl:value-of select="$commandName"/><xsl:text>_GD_LAYOUT))) {
                if (JAVA_CALL(this-&gt;base.base.base.gameStartTimeHelper, isTimeTNT)) {
                    ((typeof(&amp;GDGameMIDlet_setGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface)) java_virtual_method(this, "setGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface", "setGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface()", (void*) &amp;GDGameMIDlet_setGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface))(this);
                } else {
                    JAVA_CALL(this-&gt;base.base.base.base.base.logUtil, putF, "Starting Game Too Often", this, MidletStrings_getInstance()-&gt;COMMAND_ACTION);
                }
            } else </xsl:text>
</xsl:for-each>
<xsl:text>{
                SpecialDemoGameMidlet_commandAction((&amp;this-&gt;base), command, displayable2);
            }
        } JAVA_CATCH(Exception, e) {
            JAVA_CALL(this-&gt;base.base.base.base.base.logUtil, put, this-&gt;base.base.base.base.base.commonStrings-&gt;EXCEPTION, this, MidletStrings_getInstance()-&gt;COMMAND_ACTION, e);
            if (command != GameCommandsFactory_getInstance()-&gt;EXIT_COMMAND) {
                SpecialDemoGameMidlet_exitProgress((void*) this, false);
            }
        } JAVA_END_TRY;
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
