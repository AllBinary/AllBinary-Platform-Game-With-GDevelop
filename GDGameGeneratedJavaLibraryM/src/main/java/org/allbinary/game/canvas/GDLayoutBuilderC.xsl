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
    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() - 1 = <GD_CURRENT_INDEX>]">
            <xsl:variable name="index" select="count(preceding-sibling::layouts)" />
            <xsl:variable name="prefix" select="concat('GD', $index)" />
            <xsl:variable name="class" select="concat($prefix, 'SpecialAnimationBuilder')" />
            <xsl:variable name="layout" select="name" />
            <xsl:variable name="external" select="../externalEvents[associatedLayout = $layout] | ../externalLayouts[associatedLayout = $layout]" />
        <xsl:text>#pragma once
#include "allbinary_java.h"
#include "org/allbinary/animation/special/SpecialAnimation.h"
typedef struct NullUtil NullUtil;
typedef struct ArrayUtil ArrayUtil;
typedef struct PointFactory PointFactory;
typedef struct BasicColorUtil BasicColorUtil;
typedef struct SmallBasicColorCacheFactory SmallBasicColorCacheFactory;
typedef struct GameTickDisplayInfoSingleton GameTickDisplayInfoSingleton;
typedef struct SmallIntegerSingletonFactory SmallIntegerSingletonFactory;
typedef struct GameGlobalsFactory GameGlobalsFactory;
typedef struct GDObjectStrings GDObjectStrings;
typedef struct BaseGDNodeStats BaseGDNodeStats;
typedef struct GDUtil GDUtil;
typedef struct GDGameGlobals GDGameGlobals;
typedef struct GDExtensionGDNodes GDExtensionGDNodes;
typedef struct </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals;
typedef struct GDGlobalsGDObjectsFactory GDGlobalsGDObjectsFactory;
typedef struct </xsl:text><xsl:value-of select="$prefix" /><xsl:text>GDObjectsFactory </xsl:text><xsl:value-of select="$prefix" /><xsl:text>GDObjectsFactory;
typedef struct GDGlobalSpecialAnimationImageResources GDGlobalSpecialAnimationImageResources;
typedef struct GDGlobalsGDResources GDGlobalsGDResources;
typedef struct </xsl:text><xsl:value-of select="$class" /><xsl:text> </xsl:text><xsl:value-of select="$class" /><xsl:text>;
struct </xsl:text><xsl:value-of select="$class" /><xsl:text> {
    SpecialAnimation base;
    NullUtil* nullUtil;
    ArrayUtil* arrayUtil;
    PointFactory* pointFactory;
    BasicColorUtil* basicColorUtil;
    SmallBasicColorCacheFactory* smallBasicColorCacheFactory;
    GameTickDisplayInfoSingleton* gameTickDisplayInfoSingleton;
    SmallIntegerSingletonFactory* smallIntegerSingletonFactory;
    GameGlobalsFactory* gameGlobalsFactory;
    GDObjectStrings* objectStrings;
    BaseGDNodeStats* gdNodeStatsFactory;
    GDUtil* gdUtil;
    GDGameGlobals* gameGlobals;
    GDExtensionGDNodes* gdExtensionGDNodes;
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals* globals;
    GDGlobalsGDObjectsFactory* gdGlobalsObjectsFactory;
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>GDObjectsFactory* gdObjectsFactory;
};
</xsl:text>
            <xsl:call-template name="c-prototypes">
                <xsl:with-param name="class" select="$class" />
                <xsl:with-param name="singleton" select="false()" />
            </xsl:call-template>
        <xsl:text>GDGlobalSpecialAnimationImageResources* </xsl:text><xsl:value-of select="$class" /><xsl:text>_createGlobalSpecialAnimationImageResources(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this);
GDGlobalsGDResources* </xsl:text><xsl:value-of select="$class" /><xsl:text>_createGlobalsSpecialAnimationGDResources(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this);
void </xsl:text><xsl:value-of select="$class" /><xsl:text>_build(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this);
//@@ABSOURCE@@
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$class" /><xsl:text>.h"
#include "org/allbinary/animation/AnimationBehavior.h"
#include "org/allbinary/canvas/GameGlobalsFactory.h"
#include "org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources.h"
#include "org/allbinary/game/canvas/GDGlobalsGDResources.h"
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#include "org/allbinary/game/canvas/GDExtensionGDNodes.h"
#include "org/allbinary/game/canvas/GDGlobalsGDObjectsFactory.h"
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>GDObjectsFactory.h"
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals.h"
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationImageResources.h"
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationTouchImageResources.h"
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGDResources.h"
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalEventGDNodes.h"
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalLayoutGDNodes.h"
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalActionGDNodes.h"
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalConditionGDNodes.h"
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalOtherEventGDNodes.h"
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalObjectEventGDNodes.h"
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationActionGDNodes.h"
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationConditionGDNodes.h"
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationOtherEventGDNodes.h"
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationObjectEventGDNodes.h"
</xsl:text>
            <xsl:for-each select="instances">
        <xsl:text>#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>Game</xsl:text><xsl:value-of select="position()-1" /><xsl:text>CreateInstance.h"
</xsl:text>
            </xsl:for-each>
        <xsl:text>#include "org/allbinary/game/input/GameInputProcessor.h"
#include "org/allbinary/game/input/GameInputProcessorUtil.h"
#include "org/allbinary/game/layer/special/TempGameLayerUtil.h"
#include "org/allbinary/game/layout/GDNode.h"
#include "org/allbinary/game/layout/GDNodeStatsFactory.h"
#include "org/allbinary/game/layout/GDObjectStrings.h"
#include "org/allbinary/game/layout/GDUtil.h"
#include "org/allbinary/graphics/color/BasicColorUtil.h"
#include "org/allbinary/graphics/color/SmallBasicColorCacheFactory.h"
#include "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h"
#include "org/allbinary/graphics/PointFactory.h"
#include "org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.h"
#include "org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h"
#include "org/allbinary/logic/math/SmallIntegerSingletonFactory.h"
#include "org/allbinary/logic/NullUtil.h"
#include "org/allbinary/util/ArrayUtil.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"

typedef struct {
    GDMotionGestureEventListener base;
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals* globals;
} MotionListener;

static void onMotion(MotionListener* listener, MotionGestureEvent* event) {
    if (!listener->base.initialized) return;
    GameGlobalsFactory_getInstance()->point = MotionGestureEvent_getCurrentPoint(event);
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals* state = listener->globals;
    BasicArrayList_add(state->motionEventListOfList[state->inUseMotionEventListIndex], event);
}

static void onScroll(MotionListener* listener, MotionGestureEvent* event) {
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals* state = listener->globals;
    BasicArrayList_add(state->scrollingMotionEventListOfList[state->inUseScrollingMotionEventListIndex], event);
}

typedef struct {
    GDNode base;
    int32_t target;
} PointerNode;

static bool processMotion(PointerNode* this, MotionGestureEvent* event, MotionGestureInput* input) {
    if (this->target &lt; 0) return true;
    GDNode* node = GDGameGlobals_getInstance()->nodeArray[this->target];
    return ((bool (*)(GDNode*, MotionGestureEvent*, MotionGestureInput*)) java_method_of(node, "processMotion"))(node, event, input);
}

static bool processReleased(PointerNode* this) {
    if (this->target &lt; 0) return true;
    GDNode* node = GDGameGlobals_getInstance()->nodeArray[this->target];
    return ((bool (*)(GDNode*)) java_method_of(node, "processReleased"))(node);
}

static GDNode* pointerNode(int32_t id, int32_t target) {
    PointerNode* node = java_object_alloc(sizeof(PointerNode), "</xsl:text><xsl:value-of select="$class" /><xsl:text>_PointerNode");
    GDNode_init(&amp;node->base, -id);
    node->target = target;
    return &amp;node->base;
}

GDGlobalSpecialAnimationImageResources* </xsl:text><xsl:value-of select="$class" /><xsl:text>_createGlobalSpecialAnimationImageResources(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this) {
    return GDGlobalSpecialAnimationImageResources_getInstanceOrCreate();
}

GDGlobalsGDResources* </xsl:text><xsl:value-of select="$class" /><xsl:text>_createGlobalsSpecialAnimationGDResources(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this) {
    return GDGlobalsGDResources_getInstanceOrCreate();
}

</xsl:text>
            <xsl:call-template name="c-construct">
                <xsl:with-param name="class" select="$class" />
                <xsl:with-param name="base" select="'SpecialAnimation'" />
                <xsl:with-param name="singleton" select="false()" />
                <xsl:with-param name="methods">
        <xsl:text>    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "build", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_build);
    const char* pointer = "</xsl:text><xsl:value-of select="$class" /><xsl:text>_PointerNode";
    java_register_class(pointer, "GDNode");
    java_register_method(pointer, "processMotion", (void*) processMotion);
    java_register_method(pointer, "processScrolling", (void*) processMotion);
    java_register_method(pointer, "processReleased", (void*) processReleased);
    const char* listener = "</xsl:text><xsl:value-of select="$class" /><xsl:text>_MotionListener";
    java_register_class(listener, "GDMotionGestureEventListener");
    java_register_method(listener, "onMotionGestureEvent", (void*) onMotion);
    java_register_method(listener, "onMotionGestureEvent(MotionGestureEvent|)", (void*) onMotion);
    java_register_method(listener, "onScrolledMotionGestureEvent", (void*) onScroll);
    java_register_method(listener, "onScrolledMotionGestureEvent(MotionGestureEvent|)", (void*) onScroll);
</xsl:text>
                </xsl:with-param>
            </xsl:call-template>
        <xsl:text>    SpecialAnimation_init(&amp;this->base, AnimationBehavior_getInstance());
    this->nullUtil = NullUtil_getInstance();
    this->arrayUtil = ArrayUtil_getInstance();
    this->pointFactory = PointFactory_getInstance();
    this->basicColorUtil = BasicColorUtil_getInstance();
    this->smallBasicColorCacheFactory = SmallBasicColorCacheFactory_getInstance();
    this->gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_getInstance();
    this->smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
    this->gameGlobalsFactory = GameGlobalsFactory_getInstance();
    this->objectStrings = GDObjectStrings_getInstance();
    this->gdNodeStatsFactory = GDNodeStatsFactory_getInstance();
    this->gdUtil = GDUtil_getInstance();
    this->gameGlobals = GDGameGlobals_getInstance();
    this->gdExtensionGDNodes = GDExtensionGDNodes_getInstance();
    this->globals = </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals_getInstance();
    this->gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_getInstance();
    this->gdObjectsFactory = </xsl:text><xsl:value-of select="$prefix" /><xsl:text>GDObjectsFactory_getInstance();
    MotionListener* listener = java_object_alloc(sizeof(MotionListener), "</xsl:text><xsl:value-of select="$class" /><xsl:text>_MotionListener");
    GDMotionGestureEventListener_init(&amp;listener->base);
    listener->globals = this->globals;
    this->globals->eventListenerInterfaceLastPoint = &amp;listener->base;
    this->globals->lastPointGDNode = pointerNode(</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>, -1);
</xsl:text>
            <xsl:for-each select="events//conditions | $external/events//conditions">
                <xsl:variable name="field"><xsl:call-template name="c-motion-field" /></xsl:variable>
                <xsl:if test="string-length($field)">
                    <xsl:variable name="id" select="number(substring(generate-id(), 2)) - 65536" />
        <xsl:text>    this->globals-></xsl:text><xsl:value-of select="$field" /><xsl:text>GDNode_</xsl:text><xsl:value-of select="$id" /><xsl:text> = pointerNode(</xsl:text><xsl:value-of select="$id" /><xsl:text>, this->gameGlobals->NODE_</xsl:text><xsl:value-of select="$id" /><xsl:text>);
</xsl:text>
                </xsl:if>
            </xsl:for-each>
        <xsl:text>    </xsl:text><xsl:value-of select="$class" /><xsl:text>_createGlobalSpecialAnimationImageResources(this);
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationImageResources* imageResources = </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationImageResources_getInstanceOrCreate();
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationTouchImageResources_getInstanceOrCreate();
    </xsl:text><xsl:value-of select="$class" /><xsl:text>_createGlobalsSpecialAnimationGDResources(this);
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGDResources* resources = </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGDResources_getInstanceOrCreate();
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalEventGDNodes_getInstance();
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalLayoutGDNodes_getInstance();
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalActionGDNodes_getInstance();
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalConditionGDNodes_getInstance();
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalOtherEventGDNodes_getInstance();
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalObjectEventGDNodes_getInstance();
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationActionGDNodes_getInstance();
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationConditionGDNodes_getInstance();
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationOtherEventGDNodes_getInstance();
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationObjectEventGDNodes_getInstance();
</xsl:text>
            <xsl:for-each select="instances">
        <xsl:text>    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>Game</xsl:text><xsl:value-of select="position()-1" /><xsl:text>CreateInstance_initMethod(</xsl:text><xsl:value-of select="$prefix" /><xsl:text>Game</xsl:text><xsl:value-of select="position()-1" /><xsl:text>CreateInstance_getInstance(), imageResources, resources);
</xsl:text>
            </xsl:for-each>
        <xsl:text>    </xsl:text><xsl:value-of select="$class" /><xsl:text>_build(this);
}

void </xsl:text><xsl:value-of select="$class" /><xsl:text>_build(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this) {
    TempGameLayerUtil_getInstance();
    GameTickDisplayInfoSingleton_update(this->gameTickDisplayInfoSingleton);
</xsl:text>
            <xsl:for-each select="events/descendant-or-self::events[conditions/type/value = 'DepartScene' or conditions/type/value = 'SceneJustBegins']">
        <xsl:text>    JAVA_CALL(this->gameGlobals->nodeArray[this->gameGlobals->NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>], process);
</xsl:text>
            </xsl:for-each>
            <xsl:for-each select="events//conditions[type/value = 'CollisionNP' or type/value = 'Collision'][../events/actions]">
        <xsl:text>    {
        BasicArrayList* nodes = (BasicArrayList*) BasicArrayListD_new();
</xsl:text>
                <xsl:for-each select="../events[actions]">
        <xsl:text>        BasicArrayList_add(nodes, this->gameGlobals->nodeArray[this->gameGlobals->NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>]);
</xsl:text>
                </xsl:for-each>
        <xsl:text>    }
</xsl:text>
            </xsl:for-each>
            <xsl:for-each select="events//conditions[type/value = 'AnyKeyPressed' or type/value = 'KeyPressed' or type/value = 'KeyReleased' or type/value = 'KeyFromTextPressed' or type/value = 'KeyFromTextReleased']">
        <xsl:text>    JAVA_CALL(this->gameGlobals->nodeArray[this->gameGlobals->NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>], process);
</xsl:text>
            </xsl:for-each>
        <xsl:text>    GDSceneGlobals* scene = &amp;this->globals->base;
    if (!scene->anyKeyProcessorArray[0]) scene->anyKeyProcessorArray[0] = GameInputProcessor_getInstance();
    GameInputProcessorUtil_initMethod(scene->inputProcessorArray);
    GameInputProcessorUtil_initMethod(scene->unmappedInputProcessorArray);
    this->gameGlobalsFactory->newCanvas = false;
    this->globals->eventListenerInterfaceLastPoint->initialized = true;
}
</xsl:text>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
