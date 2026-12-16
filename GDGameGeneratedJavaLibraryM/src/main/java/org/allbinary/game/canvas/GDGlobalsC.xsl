<?xml version="1.0" encoding="UTF-8"?>
<!--
AllBinary Open License Version 1
Copyright (c) 2011 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneCommonC.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDGlobalsStateC.xsl" />
    <xsl:template match="/game">
        <xsl:variable name="class" select="'GDGameGlobals'" />
        <xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters" />
        <xsl:variable name="count" select="count(//objectsGroups | //objects)" />
        <xsl:text>#pragma once
#include "allbinary_java.h"
#include "org/allbinary/game/canvas/GDGlobals.h"
</xsl:text>
        <xsl:call-template name="globals-forward" />
        <xsl:text>typedef struct HighScoresHelperBase HighScoresHelperBase;
typedef struct GDGameLayerStrings GDGameLayerStrings;
typedef struct SmallBasicColorCacheFactory SmallBasicColorCacheFactory;
typedef struct BasicColorUtil BasicColorUtil;
typedef struct GDGameLayer GDGameLayer;

typedef struct GDGameGlobals GDGameGlobals;
struct GDGameGlobals {
    GDGlobals base;
    LogUtil* logUtil;
    StringUtil* stringUtil;
    BasicColorUtil* basicColorUtil;
    SmallBasicColorCacheFactory* smallBasicColorCacheFactory;
    GDGameLayerStrings* gameLayerStrings;
    HighScoresHelperBase* highScoresHelper;
</xsl:text>
        <xsl:for-each select="$nodes">
            <xsl:text>    int32_t </xsl:text><xsl:call-template name="node-field" /><xsl:text>;&#10;</xsl:text>
        </xsl:for-each>
        <xsl:text>    int32_t MAX_NODES;
    GDNode** nodeArray;
    BasicArrayList** channelSoundArray;
</xsl:text>
        <xsl:call-template name="globals-fields" />
        <xsl:text>    GDMotionGestureEventListener* eventListenerInterfaceLastPoint;
</xsl:text>
        <xsl:call-template name="c-variables"><xsl:with-param name="declare" select="true()" /></xsl:call-template>
        <xsl:text>    GDGameLayer** tempGameLayerArray;
    int32_t* creationIndex;
    LayerManagerEventListener* layerManagerEventListener;
};

</xsl:text>
        <xsl:call-template name="c-prototypes"><xsl:with-param name="class" select="$class" /><xsl:with-param name="eager" select="true()" /></xsl:call-template>
        <xsl:text>void GDGameGlobals_reset(GDGameGlobals* this);
void GDGameGlobals_layerManagerEventListenerRemove(GDGameGlobals* this, AllBinaryLayer* layer);
const char* GDGameGlobals_VariableString(GDGameGlobals* this, const char* value);
//@@ABSOURCE@@
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#include "org/allbinary/game/layer/GDGameLayerStrings.h"
#include "org/allbinary/game/score/HighScoresHelper2.h"
#include "org/allbinary/graphics/color/BasicColorUtil.h"
#include "org/allbinary/graphics/color/SmallBasicColorCacheFactory.h"
</xsl:text>
        <xsl:call-template name="globals-source"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        <xsl:call-template name="c-construct">
            <xsl:with-param name="class" select="$class" />
            <xsl:with-param name="base" select="'GDGlobals'" />
            <xsl:with-param name="eager" select="true()" />
            <xsl:with-param name="methods">
        <xsl:text>    java_register_method("GDGameGlobals", "reset", (void*) GDGameGlobals_reset);
    java_register_method("GDGameGlobals", "VariableString", (void*) GDGameGlobals_VariableString);
</xsl:text>
            </xsl:with-param>
        </xsl:call-template>
        <xsl:text>    GDGlobals_init(&amp;this->base);
    this->logUtil = LogUtil_getInstance();
    this->stringUtil = StringUtil_getInstance();
    this->basicColorUtil = BasicColorUtil_getInstance();
    this->smallBasicColorCacheFactory = SmallBasicColorCacheFactory_getInstance();
    this->gameLayerStrings = GDGameLayerStrings_getInstance();
    this->highScoresHelper = (HighScoresHelperBase*) HighScoresHelper2_new();
</xsl:text>
        <xsl:for-each select="$nodes">
            <xsl:variable name="ordinal" select="count(preceding::externalEvents) + count(ancestor::externalEvents) + count(preceding::externalLayouts) + count(ancestor::externalLayouts) + count(preceding::events) + count(ancestor::events) + count(preceding::conditions) + count(ancestor::conditions) + count(preceding::subInstructions) + count(ancestor::subInstructions) + count(preceding::whileConditions) + count(ancestor::whileConditions) + count(preceding::actions) + count(ancestor::actions) + count(preceding::parameters[parent::actions]) + count(ancestor::parameters[parent::actions])" />
            <xsl:text>    this-></xsl:text><xsl:call-template name="node-field" /><xsl:text> = </xsl:text><xsl:value-of select="$ordinal" /><xsl:text>;&#10;</xsl:text>
        </xsl:for-each>
        <xsl:text>    this->MAX_NODES = </xsl:text><xsl:value-of select="count($nodes)" /><xsl:text>;
    this->nodeArray = java_array_new(sizeof(GDNode*), this->MAX_NODES);
    this->channelSoundArray = java_array_new(sizeof(BasicArrayList*), 16);
    for (int i = 0; i &lt; 16; ++i) this->channelSoundArray[i] = (BasicArrayList*) BasicArrayListD_new();
</xsl:text>
        <xsl:call-template name="globals-init" />
        <xsl:call-template name="c-variables" />
        <xsl:text>    this->tempGameLayerArray = java_array_new(sizeof(GDGameLayer*), </xsl:text><xsl:value-of select="2 * $count + 1" /><xsl:text>);
    this->creationIndex = java_array_new(sizeof(int32_t), </xsl:text><xsl:value-of select="$count + 1" /><xsl:text>);
    listen(this);
}

void GDGameGlobals_reset(GDGameGlobals* this) {
</xsl:text>
        <xsl:for-each select="variables[name = 'RandomDungeon' and type = 'boolean']">
        <xsl:text>    this->RandomDungeon = true;
</xsl:text>
        </xsl:for-each>
        <xsl:text>}

const char* GDGameGlobals_VariableString(GDGameGlobals* this, const char* value) {
    return value;
}
</xsl:text>
    </xsl:template>
    <xsl:template name="node-field">
        <xsl:if test="self::parameters">PARAM_</xsl:if>
        <xsl:text>NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" />
    </xsl:template>
</xsl:stylesheet>
