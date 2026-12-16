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
    <xsl:key name="cTimer" match="conditions[type/value = 'Timer']" use="concat(ancestor::layouts/name | ancestor::externalEvents/associatedLayout | ancestor::externalLayouts/associatedLayout, ':', parameters[3])" />
    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() - 1 = <GD_CURRENT_INDEX>]">
            <xsl:variable name="index" select="count(preceding-sibling::layouts)" />
            <xsl:variable name="class" select="concat('GD', $index, 'SpecialAnimationGlobals')" />
            <xsl:variable name="layout" select="name" />
            <xsl:variable name="external" select="../externalEvents[associatedLayout = $layout] | ../externalLayouts[associatedLayout = $layout]" />
            <xsl:variable name="instanceNames" select="instances/name | $external/instances/name" />
            <xsl:variable name="cached" select="objects[name = $instanceNames] | ../objects[name = $instanceNames]" />
            <xsl:variable name="conditions" select="events//conditions | $external/events//conditions" />
            <xsl:variable name="timers" select="$conditions[type/value = 'Timer'][generate-id() = generate-id(key('cTimer', concat($layout, ':', parameters[3]))[1])]" />
        <xsl:text>#pragma once
#include "allbinary_java.h"
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
</xsl:text>
            <xsl:call-template name="globals-forward" />
        <xsl:text>typedef struct CommonStrings CommonStrings;
typedef struct ArrayUtil ArrayUtil;
typedef struct NullUtil NullUtil;
typedef struct GroupFactory GroupFactory;
typedef struct Graphics Graphics;
typedef struct GameTickDisplayInfoSingleton GameTickDisplayInfoSingleton;
typedef struct SmallIntegerSingletonFactory SmallIntegerSingletonFactory;
typedef struct PointFactory PointFactory;
typedef struct GDNodeUtil GDNodeUtil;
typedef struct TouchMotionGestureFactory TouchMotionGestureFactory;
typedef struct GDUtil GDUtil;
typedef struct GDGameGlobals GDGameGlobals;
typedef struct GDExtensionGDNodes GDExtensionGDNodes;
typedef struct TimeDelayHelper TimeDelayHelper;
typedef struct MotionGestureInput MotionGestureInput;
typedef struct </xsl:text><xsl:value-of select="$class" /><xsl:text> </xsl:text><xsl:value-of select="$class" /><xsl:text>;
struct </xsl:text><xsl:value-of select="$class" /><xsl:text> {
    GDSceneGlobals base;
    LogUtil* logUtil;
    CommonStrings* commonStrings;
    StringUtil* stringUtil;
    const char* EMPTY_STRING;
    NullUtil* nullUtil;
    ArrayUtil* arrayUtil;
    GroupFactory* groupFactory;
    GameTickDisplayInfoSingleton* gameTickDisplayInfoSingleton;
    SmallIntegerSingletonFactory* smallIntegerSingletonFactory;
    PointFactory* pointFactory;
    GDNodeUtil* gdNodeUtil;
    TouchMotionGestureFactory* touchMotionGestureFactory;
    const char* PROCESS_RELEASE;
    bool highscoreSubmissionComplete;
</xsl:text>
            <xsl:for-each select="$external">
        <xsl:text>    GDNode* </xsl:text><xsl:value-of select="name" /><xsl:text>GDNode;
</xsl:text>
            </xsl:for-each>
        <xsl:text>    Graphics* graphics;
</xsl:text>
            <xsl:call-template name="globals-fields" />
            <xsl:for-each select="$cached">
        <xsl:text>    BasicArrayList* </xsl:text><xsl:value-of select="name" /><xsl:text>GDInstanceGDGameLayerList;
</xsl:text>
            </xsl:for-each>
        <xsl:text>    GDUtil* gdUtil;
    GDGameGlobals* gameGlobals;
    GDExtensionGDNodes* gdExtensionGDNodes;
</xsl:text>
            <xsl:call-template name="c-variables"><xsl:with-param name="declare" select="true()" /></xsl:call-template>
            <xsl:for-each select="$timers">
        <xsl:text>    TimeDelayHelper* </xsl:text><xsl:value-of select="translate(parameters[3], '&quot;', '')" /><xsl:text>TimeDelayHelper;
</xsl:text>
            </xsl:for-each>
            <xsl:apply-templates select="$conditions" mode="motion-node" />
        <xsl:text>    GDMotionGestureEventListener* eventListenerInterfaceLastPoint;
    GDNode* lastPointGDNode;
    int32_t inUseMotionEventListIndex;
    int32_t processingMotionEventListIndex;
    BasicArrayList** motionEventListOfList;
    int32_t inUseScrollingMotionEventListIndex;
    int32_t processingScrollingMotionEventListIndex;
    BasicArrayList** scrollingMotionEventListOfList;
    MotionGestureInput* lastMotionGestureInput;
    MotionGestureInput* lastScrollingMotionGestureInput;
    LayerManagerEventListener* layerManagerEventListener;
};

</xsl:text>
            <xsl:call-template name="c-prototypes"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        <xsl:text>void </xsl:text><xsl:value-of select="$class" /><xsl:text>_reset(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this);
void </xsl:text><xsl:value-of select="$class" /><xsl:text>_layerManagerEventListenerRemove(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this, AllBinaryLayer* layer);
//@@ABSOURCE@@
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$class" /><xsl:text>.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#include "org/allbinary/game/canvas/GDExtensionGDNodes.h"
#include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil.h"
#include "org/allbinary/game/layout/GDNodeUtil.h"
#include "org/allbinary/game/layout/GDUtil.h"
#include "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h"
#include "org/allbinary/graphics/PointFactory.h"
#include "org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h"
#include "org/allbinary/logic/math/SmallIntegerSingletonFactory.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/time/TimeDelayHelper.h"
#include "org/allbinary/util/ArrayUtil.h"
</xsl:text>
            <xsl:call-template name="globals-source"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        <xsl:text>void </xsl:text><xsl:value-of select="$class" /><xsl:text>_reset(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this) {
</xsl:text>
            <xsl:call-template name="c-variables" />
        <xsl:text>}

</xsl:text>
            <xsl:call-template name="c-construct">
                <xsl:with-param name="class" select="$class" />
                <xsl:with-param name="base" select="'GDSceneGlobals'" />
                <xsl:with-param name="methods">
        <xsl:text>    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "reset", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_reset);
</xsl:text>
                </xsl:with-param>
            </xsl:call-template>
        <xsl:text>    GDSceneGlobals_init(&amp;this->base);
    this->logUtil = LogUtil_getInstance();
    this->commonStrings = CommonStrings_getInstance();
    this->stringUtil = StringUtil_getInstance();
    this->EMPTY_STRING = this->stringUtil->EMPTY_STRING;
    this->nullUtil = NullUtil_getInstance();
    this->arrayUtil = ArrayUtil_getInstance();
    this->groupFactory = GroupFactory_getInstance();
    this->gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_getInstance();
    this->smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
    this->pointFactory = PointFactory_getInstance();
    this->gdNodeUtil = GDNodeUtil_getInstance();
    this->touchMotionGestureFactory = TouchMotionGestureFactory_getInstance();
    this->PROCESS_RELEASE = "processReleased";
</xsl:text>
            <xsl:for-each select="$external">
        <xsl:text>    this-></xsl:text><xsl:value-of select="name" /><xsl:text>GDNode = this->gdNodeUtil->NULL_GDNODE;
</xsl:text>
            </xsl:for-each>
        <xsl:text>    this->graphics = Graphics_new();
    this->gdUtil = GDUtil_getInstance();
    this->gameGlobals = GDGameGlobals_getInstance();
    this->gdExtensionGDNodes = GDExtensionGDNodes_getInstance();
</xsl:text>
            <xsl:call-template name="globals-init" />
            <xsl:for-each select="$cached">
        <xsl:text>    this-></xsl:text><xsl:value-of select="name" /><xsl:text>GDInstanceGDGameLayerList = BasicArrayList_new(this->nullUtil->NULL_OBJECT_ARRAY);
</xsl:text>
            </xsl:for-each>
        <xsl:text>    </xsl:text><xsl:value-of select="$class" /><xsl:text>_reset(this);
</xsl:text>
            <xsl:for-each select="$timers">
                <xsl:text>    this-></xsl:text><xsl:value-of select="translate(parameters[3], '&quot;', '')" /><xsl:text>TimeDelayHelper = TimeDelayHelper_new((int32_t) (1000 * </xsl:text>
                <xsl:variable name="duration"><xsl:call-template name="timer-unqualified"><xsl:with-param name="text" select="parameters[2]" /></xsl:call-template></xsl:variable>
                <xsl:call-template name="timer-expression"><xsl:with-param name="text" select="string($duration)" /></xsl:call-template>
        <xsl:text>));
</xsl:text>
            </xsl:for-each>
            <xsl:apply-templates select="$conditions" mode="motion-node"><xsl:with-param name="init" select="true()" /></xsl:apply-templates>
        <xsl:text>    this->lastPointGDNode = this->gdNodeUtil->NULL_GDNODE;
    this->motionEventListOfList = java_array_new(sizeof(BasicArrayList*), 2);
    this->scrollingMotionEventListOfList = java_array_new(sizeof(BasicArrayList*), 2);
    for (int i = 0; i &lt; 2; ++i) {
        this->motionEventListOfList[i] = (BasicArrayList*) BasicArrayListD_new();
        this->scrollingMotionEventListOfList[i] = (BasicArrayList*) BasicArrayListD_new();
    }
    this->lastMotionGestureInput = this->touchMotionGestureFactory->NO_MOTION;
    this->lastScrollingMotionGestureInput = this->touchMotionGestureFactory->NO_MOTION;
    GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil_getInstance();
    listen(this);
}
</xsl:text>
        </xsl:for-each>
    </xsl:template>
    <xsl:template match="conditions" mode="motion-node">
        <xsl:param name="init" select="false()" />
        <xsl:variable name="prefix"><xsl:call-template name="c-motion-field" /></xsl:variable>
        <xsl:if test="string-length($prefix)">
            <xsl:variable name="field" select="concat($prefix, 'GDNode_', number(substring(generate-id(), 2)) - 65536)" />
            <xsl:choose>
                <xsl:when test="$init">
        <xsl:text>    this-></xsl:text><xsl:value-of select="$field" /><xsl:text> = this->gdNodeUtil->NULL_GDNODE;
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>    GDNode* </xsl:text><xsl:value-of select="$field" /><xsl:text>;
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:if>
    </xsl:template>
    <!-- The full layout generator qualifies expressions before XSLT. Raw game.xml does not. -->
    <xsl:template name="timer-unqualified">
        <xsl:param name="text" />
        <xsl:choose>
            <xsl:when test="contains($text, 'this.')">
                <xsl:value-of select="substring-before($text, 'this.')" />
                <xsl:variable name="rest" select="substring-after($text, 'this.')" />
                <xsl:variable name="tail">
                    <xsl:choose>
                        <xsl:when test="starts-with($rest, 'gdUtil.') or starts-with($rest, 'gameGlobals.') or starts-with($rest, 'globals.')">
                            <xsl:value-of select="substring-after($rest, '.')" />
                        </xsl:when>
                        <xsl:otherwise><xsl:value-of select="$rest" /></xsl:otherwise>
                    </xsl:choose>
                </xsl:variable>
                <xsl:call-template name="timer-unqualified"><xsl:with-param name="text" select="string($tail)" /></xsl:call-template>
            </xsl:when>
            <xsl:otherwise><xsl:value-of select="$text" /></xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    <xsl:template name="timer-expression">
        <xsl:param name="text" />
        <xsl:choose>
            <xsl:when test="contains($text, 'Variable(')">
                <xsl:variable name="before" select="substring-before($text, 'Variable(')" />
                <xsl:choose>
                    <xsl:when test="substring($before, string-length($before) - 5) = 'Global'">
                        <xsl:value-of select="substring($before, 1, string-length($before) - 6)" />
                        <xsl:text>GDUtil_GlobalVariable(this->gdUtil, this->gameGlobals-></xsl:text>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:value-of select="$before" /><xsl:text>GDUtil_Variable(this->gdUtil, this-></xsl:text>
                    </xsl:otherwise>
                </xsl:choose>
                <xsl:call-template name="timer-expression"><xsl:with-param name="text" select="substring-after($text, 'Variable(')" /></xsl:call-template>
            </xsl:when>
            <xsl:otherwise><xsl:value-of select="$text" /></xsl:otherwise>
        </xsl:choose>
    </xsl:template>
</xsl:stylesheet>
