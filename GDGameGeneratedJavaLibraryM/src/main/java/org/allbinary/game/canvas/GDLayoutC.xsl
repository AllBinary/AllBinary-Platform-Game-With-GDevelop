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
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneAnimationC.xsl" />
    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() - 1 = <GD_CURRENT_INDEX>]">
            <xsl:variable name="index" select="count(preceding-sibling::layouts)" />
            <xsl:variable name="class" select="concat('GD', $index, 'SpecialAnimation')" />
            <xsl:variable name="layout" select="name" />
            <xsl:variable name="conditions" select="events//conditions | ../externalEvents[associatedLayout = $layout]/events//conditions | ../externalLayouts[associatedLayout = $layout]/events//conditions" />
        <xsl:text>#pragma once
#include "allbinary_java.h"
#include "org/allbinary/game/canvas/GDSpecialAnimation.h"
typedef struct NullUtil NullUtil;
typedef struct ArrayUtil ArrayUtil;
typedef struct PointFactory PointFactory;
typedef struct RectangleCollisionUtil RectangleCollisionUtil;
typedef struct GameTickTimeDelayHelper GameTickTimeDelayHelper;
typedef struct BaseGDNodeStats BaseGDNodeStats;
typedef struct StringMaker StringMaker;
typedef struct GDNodes GDNodes;
typedef struct GDUtil GDUtil;
typedef struct GDGameGlobals GDGameGlobals;
typedef struct GDExtensionGDNodes GDExtensionGDNodes;
typedef struct GDGlobalsSpecialAnimation GDGlobalsSpecialAnimation;
typedef struct </xsl:text><xsl:value-of select="$class" /><xsl:text>Globals </xsl:text><xsl:value-of select="$class" /><xsl:text>Globals;
typedef struct </xsl:text><xsl:value-of select="$class" /><xsl:text>Builder </xsl:text><xsl:value-of select="$class" /><xsl:text>Builder;
typedef struct TouchMotionGestureFactory TouchMotionGestureFactory;
typedef struct MyCanvas MyCanvas;
typedef struct AllBinaryGameLayerManager AllBinaryGameLayerManager;
typedef struct GDSceneGlobals GDSceneGlobals;
typedef struct Graphics Graphics;
typedef struct </xsl:text><xsl:value-of select="$class" /><xsl:text> </xsl:text><xsl:value-of select="$class" /><xsl:text>;
struct </xsl:text><xsl:value-of select="$class" /><xsl:text> {
    GDSpecialAnimation base;
    NullUtil* nullUtil;
    ArrayUtil* arrayUtil;
    PointFactory* pointFactory;
    RectangleCollisionUtil* rectangleCollisionUtil;
    GameTickTimeDelayHelper* gameTickTimeDelayHelper;
    BaseGDNodeStats* gdNodeStatsFactory;
    StringMaker* stringBuilder;
    GDNodes* gdNodes;
    GDUtil* gdUtil;
    GDGameGlobals* gameGlobals;
    GDExtensionGDNodes* gdExtensionGDNodes;
    GDGlobalsSpecialAnimation* gdGlobalsSpecialAnimation;
    </xsl:text><xsl:value-of select="$class" /><xsl:text>Globals* globals;
    </xsl:text><xsl:value-of select="$class" /><xsl:text>Builder* builder;
    TouchMotionGestureFactory* touchMotionGestureFactory;
    bool clear;
};
</xsl:text>
            <xsl:call-template name="c-prototypes">
                <xsl:with-param name="class" select="$class" />
                <xsl:with-param name="singleton" select="false()" />
            </xsl:call-template>
        <xsl:value-of select="$class" /><xsl:text>* </xsl:text><xsl:value-of select="$class" /><xsl:text>_getInstance0(void);
</xsl:text><xsl:value-of select="$class" /><xsl:text>* </xsl:text><xsl:value-of select="$class" /><xsl:text>_getInstance2(MyCanvas* canvas, AllBinaryGameLayerManager* manager);
#define </xsl:text><xsl:value-of select="$class" /><xsl:text>_getInstance(...) JAVA_OVERLOADED(</xsl:text><xsl:value-of select="$class" /><xsl:text>_getInstance, __VA_ARGS__)
void </xsl:text><xsl:value-of select="$class" /><xsl:text>_process(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this);
void </xsl:text><xsl:value-of select="$class" /><xsl:text>_paint(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this, Graphics* graphics, int32_t x, int32_t y);
void </xsl:text><xsl:value-of select="$class" /><xsl:text>_open(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this);
void </xsl:text><xsl:value-of select="$class" /><xsl:text>_close(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this);
void </xsl:text><xsl:value-of select="$class" /><xsl:text>_reinitInstances(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this);
void </xsl:text><xsl:value-of select="$class" /><xsl:text>_reset(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this);
GDSceneGlobals* </xsl:text><xsl:value-of select="$class" /><xsl:text>_getGlobals(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this);
//@@ABSOURCE@@
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$class" /><xsl:text>.h"
</xsl:text>
            <xsl:call-template name="c-animation-includes" />
        <xsl:text>#include "org/allbinary/game/canvas/ABToGBUtil.h"
#include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index" /><xsl:text>GDObjectsFactory.h"
#include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil.h"
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$class" /><xsl:text>Builder.h"
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$class" /><xsl:text>Globals.h"
#include "org/allbinary/game/canvas/GDGlobalsSpecialAnimation.h"
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"
#include "org/allbinary/game/layer/form/GDFormInputProcessor.h"
#include "org/allbinary/game/layout/BaseGDNodeStats.h"
#include "org/allbinary/game/layout/GDNode.h"
#include "org/allbinary/game/layout/GDNodes.h"
#include "org/allbinary/game/layout/GDNodeStatsFactory.h"
#include "org/allbinary/game/layout/GDNodeUtil.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/graphics/Rectangle.h"
#include "org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.h"
#include "org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler.h"
#include "org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler.h"
#include "org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h"
#include "org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h"
#include "org/allbinary/logic/string/StringMaker.h"
#include "org/allbinary/math/RectangleCollisionUtil.h"
#include "org/allbinary/time/GameTickTimeDelayHelper.h"
#include "org/allbinary/time/GameTickTimeDelayHelperFactory.h"

static </xsl:text><xsl:value-of select="$class" /><xsl:text>* instance;

</xsl:text><xsl:value-of select="$class" /><xsl:text>* </xsl:text><xsl:value-of select="$class" /><xsl:text>_getInstance0(void) {
    return instance;
}

</xsl:text><xsl:value-of select="$class" /><xsl:text>* </xsl:text><xsl:value-of select="$class" /><xsl:text>_getInstance2(MyCanvas* canvas, AllBinaryGameLayerManager* manager) {
    ABToGBUtil* bridge = ABToGBUtil_getInstance();
    bridge->abCanvas = (Canvas*) canvas;
    bridge->allBinaryGameLayerManager = manager;
    if (!instance) instance = </xsl:text><xsl:value-of select="$class" /><xsl:text>_new();
    else </xsl:text><xsl:value-of select="$class" /><xsl:text>_reinitInstances(instance);
    return instance;
}

</xsl:text>
            <xsl:call-template name="c-construct">
                <xsl:with-param name="class" select="$class" />
                <xsl:with-param name="base" select="'GDSpecialAnimation'" />
                <xsl:with-param name="singleton" select="false()" />
                <xsl:with-param name="methods">
        <xsl:text>    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "process", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_process);
    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "process()", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_process);
    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "process@1", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_process);
    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "paint", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_paint);
    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "paint(Graphics|int|int|)", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_paint);
    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "paint@4", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_paint);
    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "open", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_open);
    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "open()", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_open);
    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "open@1", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_open);
    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "close", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_close);
    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "close()", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_close);
    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "close@1", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_close);
    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "reinitInstances", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_reinitInstances);
    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "reinitInstances()", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_reinitInstances);
    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "reinitInstances@1", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_reinitInstances);
    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "reset", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_reset);
    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "reset()", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_reset);
    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "reset@1", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_reset);
    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "getGlobals", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_getGlobals);
    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "getGlobals()", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_getGlobals);
    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "getGlobals@1", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_getGlobals);
</xsl:text>
                </xsl:with-param>
            </xsl:call-template>
        <xsl:text>    GDSpecialAnimation_init(&amp;this->base);
    this->nullUtil = NullUtil_getInstance();
    this->arrayUtil = ArrayUtil_getInstance();
    this->pointFactory = PointFactory_getInstance();
    this->rectangleCollisionUtil = RectangleCollisionUtil_getInstance();
    this->gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_getInstance();
    this->gdNodeStatsFactory = GDNodeStatsFactory_getInstance();
    this->stringBuilder = StringMaker_new();
    this->gdNodes = GDNodeUtil_getOrCreateInstance(GDNodeUtil_getInstance(), </xsl:text><xsl:value-of select="$index" /><xsl:text>);
    this->gdUtil = GDUtil_getInstance();
    this->gameGlobals = GDGameGlobals_getInstance();
    this->gdExtensionGDNodes = GDExtensionGDNodes_getInstance();
    this->gdGlobalsSpecialAnimation = GDGlobalsSpecialAnimation_getInstance();
    this->touchMotionGestureFactory = TouchMotionGestureFactory_getInstance();
    GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil_getInstance();
    BaseGDNodeStats_reset(this->gdNodeStatsFactory);
    this->globals = </xsl:text><xsl:value-of select="$class" /><xsl:text>Globals_getInstanceOrCreate();
    GD</xsl:text><xsl:value-of select="$index" /><xsl:text>GDObjectsFactory_getInstanceOrCreate();
    this->builder = </xsl:text><xsl:value-of select="$class" /><xsl:text>Builder_new();
    BaseGDNodeStats_log(this->gdNodeStatsFactory, this->stringBuilder, this);
}

static void drainMotion(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this, BasicArrayList* queue, bool scrolling) {
    </xsl:text><xsl:value-of select="$class" /><xsl:text>Globals* state = this->globals;
    int32_t count = BasicArrayList_size(queue);
    bool pressed = false;
    for (int32_t i = 0; i &lt; count; ++i) {
        MotionGestureEvent* event = BasicArrayList_get(queue, i);
        MotionGestureInput* input = MotionGestureEvent_getMotionGesture(event);
        if (input == this->touchMotionGestureFactory->PRESSED) {
            state->lastMotionGestureInput = input;
            pressed = true;
        } else if (input == this->touchMotionGestureFactory->RELEASED) {
            if (pressed) {
                count = i;
                break;
            }
            if (scrolling) state->lastScrollingMotionGestureInput = input;
            else state->lastMotionGestureInput = input;
        }
        if (scrolling) {
</xsl:text>
            <xsl:for-each select="$conditions[starts-with(type/value, 'IsMouseWheelScrolling')]">
                <xsl:variable name="field"><xsl:call-template name="c-motion-field" /></xsl:variable>
        <xsl:text>            JAVA_CALL(state-></xsl:text><xsl:value-of select="$field" /><xsl:text>GDNode_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>, processScrolling, event, state->lastScrollingMotionGestureInput);
</xsl:text>
            </xsl:for-each>
        <xsl:text>            continue;
        }
        JAVA_CALL(state->lastPointGDNode, processMotion, event, state->lastMotionGestureInput);
</xsl:text>
            <xsl:for-each select="$conditions[not(starts-with(type/value, 'IsMouseWheelScrolling'))]">
                <xsl:variable name="field"><xsl:call-template name="c-motion-field" /></xsl:variable>
                <xsl:if test="string-length($field)">
                    <xsl:variable name="node" select="concat($field, 'GDNode_', number(substring(generate-id(), 2)) - 65536)" />
        <xsl:text>        JAVA_CALL(state-></xsl:text><xsl:value-of select="$node" /><xsl:text>, processMotion, event, state->lastMotionGestureInput);
        if (input == this->touchMotionGestureFactory->RELEASED) JAVA_CALL(state-></xsl:text><xsl:value-of select="$node" /><xsl:text>, processReleased);
</xsl:text>
                </xsl:if>
            </xsl:for-each>
        <xsl:text>    }
    for (int32_t i = 0; i &lt; count; ++i) BasicArrayList_removeAt(queue, 0);
}

void </xsl:text><xsl:value-of select="$class" /><xsl:text>_process(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this) {
    GameTickTimeDelayHelper* clock = this->gdUtil->globalsGameTickTimeDelayHelper;
    GameTickTimeDelayHelper_loop(clock);
    </xsl:text><xsl:value-of select="$class" /><xsl:text>Globals* state = this->globals;
    state->processingMotionEventListIndex ^= 1;
    state->inUseMotionEventListIndex = 1 - state->processingMotionEventListIndex;
    state->processingScrollingMotionEventListIndex ^= 1;
    state->inUseScrollingMotionEventListIndex = 1 - state->processingScrollingMotionEventListIndex;
    drainMotion(this, state->motionEventListOfList[state->processingMotionEventListIndex], false);
    drainMotion(this, state->scrollingMotionEventListOfList[state->processingScrollingMotionEventListIndex], true);
    GDNodes_process(this->gdNodes);
    int64_t timeDelta = clock->timeDelta;
    GDGlobalsSpecialAnimation_process(this->gdGlobalsSpecialAnimation, timeDelta);
</xsl:text>
            <xsl:for-each select="events[type = 'BuiltinCommonInstructions::Standard' or type = 'BuiltinCommonInstructions::ForEach' or type = 'BuiltinCommonInstructions::ForEachChildVariable' or type = 'BuiltinCommonInstructions::While' or type = 'BuiltinCommonInstructions::Group' or type = 'BuiltinCommonInstructions::Repeat']">
        <xsl:text>    JAVA_CALL(this->gameGlobals->nodeArray[this->gameGlobals->NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>], process);
</xsl:text>
            </xsl:for-each>
            <xsl:call-template name="c-animation-process" />
        <xsl:text>    clock->lastStartTime = this->gameTickTimeDelayHelper->startTime;
}

static void textBounds(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this, BasicArrayList* rectangles, BasicArrayList* layers, int32_t x, int32_t y) {
    if (!BasicArrayList_size(rectangles)) return;
    GDGameLayer* layer = BasicArrayList_get(layers, 0);
    GDObject* obj = layer->gdObject;
    Rectangle* bounds = Rectangle_new(PointFactory_createXY(this->pointFactory, x + obj->xP, y + obj->yP),
        GDObject_Width(obj, this->globals->graphics), GDObject_Height(obj, this->globals->graphics));
    BasicArrayList_add(rectangles, bounds);
}

void </xsl:text><xsl:value-of select="$class" /><xsl:text>_paint(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this, Graphics* graphics, int32_t x, int32_t y) {
</xsl:text>
            <xsl:call-template name="c-animation-color" />
            <xsl:for-each select="instances[name = ../objects[type = 'TextObject::Text']/name]">
        <xsl:text>    textBounds(this, this->globals-></xsl:text><xsl:value-of select="name" /><xsl:text>RectangleList, this->globals-></xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList, x, y);
</xsl:text>
            </xsl:for-each>
        <xsl:text>}

void </xsl:text><xsl:value-of select="$class" /><xsl:text>_open(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this) {
    BasicMotionGesturesHandler_addListenerInterface((BasicEventHandler*) BasicMotionGesturesHandler_getInstance(), (EventListenerInterface*) this->globals->eventListenerInterfaceLastPoint);
    MovedMotionGesturesHandler_addListenerInterface((BasicEventHandler*) MovedMotionGesturesHandler_getInstance(), (EventListenerInterface*) this->globals->eventListenerInterfaceLastPoint);
    ScrolledMotionGesturesHandler_addListenerInterface((BasicEventHandler*) ScrolledMotionGesturesHandler_getInstance(), (EventListenerInterface*) this->globals->eventListenerInterfaceLastPoint);
    GDFormInputProcessor_open(GDFormInputProcessor_getInstance());
}

void </xsl:text><xsl:value-of select="$class" /><xsl:text>_close(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this) {
    GDFormInputProcessor_close(GDFormInputProcessor_getInstance());
    MovedMotionGesturesHandler_removeListener((BasicEventHandler*) MovedMotionGesturesHandler_getInstance(), (EventListenerInterface*) this->globals->eventListenerInterfaceLastPoint);
    BasicMotionGesturesHandler_removeListener((BasicEventHandler*) BasicMotionGesturesHandler_getInstance(), (EventListenerInterface*) this->globals->eventListenerInterfaceLastPoint);
    ScrolledMotionGesturesHandler_removeListener((BasicEventHandler*) ScrolledMotionGesturesHandler_getInstance(), (EventListenerInterface*) this->globals->eventListenerInterfaceLastPoint);
    for (int i = 0; i &lt; 2; ++i) BasicArrayList_clear(this->globals->motionEventListOfList[i]);
    this->globals->lastMotionGestureInput = this->touchMotionGestureFactory->NO_MOTION;
}

static void restore(AllBinaryGameLayerManager* manager, BasicArrayList* cached, BasicArrayList* layers) {
    int32_t size = BasicArrayList_size(cached);
    for (int32_t i = 0; i &lt; size; ++i) {
        GDGameLayer* layer = BasicArrayList_get(cached, i);
        void* behavior = JAVA_CALL(GDGameLayer_getDimensionalBehavior(layer), getAnimationBehavior);
        JAVA_CALL(behavior, add, layer);
        JAVA_CALL(layer->gdObject, reset);
        JAVA_CALL(layer, setAllBinaryGameLayerManager, manager);
        AllBinaryGameLayerManager_insert((LayerManager*) manager, (AllBinaryLayer*) layer);
    }
    BasicArrayList_addAllList(layers, cached);
}

void </xsl:text><xsl:value-of select="$class" /><xsl:text>_reinitInstances(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this) {
    if (!this->clear) return;
    </xsl:text><xsl:value-of select="$class" /><xsl:text>Globals_reset(this->globals);
    AllBinaryGameLayerManager* manager = ABToGBUtil_getInstance()->allBinaryGameLayerManager;
</xsl:text>
            <xsl:for-each select="objects[name = ../instances/name]">
        <xsl:text>    restore(manager, this->globals-></xsl:text><xsl:value-of select="name" /><xsl:text>GDInstanceGDGameLayerList, this->globals-></xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList);
</xsl:text>
            </xsl:for-each>
        <xsl:text>    </xsl:text><xsl:value-of select="$class" /><xsl:text>Builder_build(this->builder);
    this->globals->highscoreSubmissionComplete = false;
    this->clear = false;
}

void </xsl:text><xsl:value-of select="$class" /><xsl:text>_reset(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this) {
    this->clear = true;
    GDFormInputProcessor_reset(GDFormInputProcessor_getInstance());
</xsl:text>
            <xsl:for-each select="objects">
        <xsl:text>    BasicArrayList_clear(this->globals-></xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList);
</xsl:text>
                <xsl:if test="type = 'TextObject::Text'">
        <xsl:text>    BasicArrayList_clear(this->globals-></xsl:text><xsl:value-of select="name" /><xsl:text>RectangleList);
</xsl:text>
                </xsl:if>
        <xsl:text>    BasicArrayList_clear(this->globals-></xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList);
</xsl:text>
            </xsl:for-each>
        <xsl:text>    GDNodes_clear(this->gdNodes);
}

GDSceneGlobals* </xsl:text><xsl:value-of select="$class" /><xsl:text>_getGlobals(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this) {
    return &amp;this->globals->base;
}
</xsl:text>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
