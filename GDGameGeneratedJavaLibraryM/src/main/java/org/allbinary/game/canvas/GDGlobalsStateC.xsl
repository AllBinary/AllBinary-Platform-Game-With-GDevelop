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
<xsl:key name="c-object-types" match="objects/type" use="." />
    <xsl:template name="globals-forward">
        <xsl:text>typedef struct LogUtil LogUtil;
typedef struct StringUtil StringUtil;
typedef struct Group Group;
typedef struct GDNode GDNode;
typedef struct GDBehavior GDBehavior;
typedef struct GDMotionGestureEventListener GDMotionGestureEventListener;
typedef struct BasicArrayList BasicArrayList;
typedef struct AllBinaryLayer AllBinaryLayer;
typedef struct LayerManagerEventListener LayerManagerEventListener;
</xsl:text>
    </xsl:template>
    <xsl:template name="globals-fields">
        <xsl:for-each select="objectsGroups">
        <xsl:text>    const char* </xsl:text><xsl:value-of select="translate(name, $c-lower, $c-upper)" /><xsl:text>_OBJECT_GROUPS_NAME;
    Group* </xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface;
    BasicArrayList* </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerListOfList;
    BasicArrayList* </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerRemoveListOfList;
    BasicArrayList* </xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerListOfList;
    BasicArrayList* </xsl:text><xsl:value-of select="name" /><xsl:text>GDConditionWithGroupActionsList;
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
        <xsl:text>    BasicArrayList* </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList;
    BasicArrayList* </xsl:text><xsl:value-of select="name" /><xsl:text>RemoveList;
</xsl:text>
            <xsl:if test="parent::layouts or type = 'TextObject::Text'">
        <xsl:text>    BasicArrayList* </xsl:text><xsl:value-of select="name" /><xsl:text>RectangleList;
</xsl:text>
            </xsl:if>
            <xsl:for-each select="animations[string(name)]">
        <xsl:text>    const char* </xsl:text><xsl:value-of select="translate(name, concat($c-lower, ' '), concat($c-upper, '_'))" /><xsl:text>;
</xsl:text>
            </xsl:for-each>
        </xsl:for-each>
        <xsl:if test="objects/behaviors[type = 'DestroyOutsideBehavior::DestroyOutside']">
        <xsl:text>    GDBehavior* destroyOutsideBehavior;
</xsl:text>
        </xsl:if>
        <xsl:for-each select="objects">
        <xsl:text>    BasicArrayList* </xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList;
    const char* </xsl:text><xsl:value-of select="translate(name, $c-lower, $c-upper)" /><xsl:text>_OBJECT_NAME;
    Group* </xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface;
    BasicArrayList* </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerDestroyedList;
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="/game//objects/type[generate-id() = generate-id(key('c-object-types', .)[1])]">
        <xsl:text>    const char* </xsl:text><xsl:value-of select="translate(., concat($c-lower, ':'), concat($c-upper, '_'))" /><xsl:text>;
</xsl:text>
        </xsl:for-each>
    </xsl:template>
    <xsl:template name="globals-init">
        <xsl:variable name="scene" select="self::layouts" />
        <xsl:variable name="base"><xsl:if test="not($scene)">base.</xsl:if></xsl:variable>
        <xsl:text>    GDMotionGestureEventListener_staticInit();
    this->eventListenerInterfaceLastPoint = GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENER;
</xsl:text>
        <xsl:for-each select="objectsGroups">
            <xsl:variable name="constant" select="concat(translate(name, $c-lower, $c-upper), '_OBJECT_GROUPS_NAME')" />
        <xsl:text>    this-></xsl:text><xsl:value-of select="$constant" /><xsl:text> = "</xsl:text><xsl:value-of select="name" /><xsl:text>";
    this-></xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface = GroupFactory_getNextGroupByName(this-></xsl:text><xsl:value-of select="$base" /><xsl:text>groupFactory, this-></xsl:text><xsl:value-of select="$constant" /><xsl:text>);
    this-></xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerListOfList = (BasicArrayList*) BasicArrayListD_new();
    this-></xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerRemoveListOfList = (BasicArrayList*) BasicArrayListD_new();
    this-></xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerListOfList = (BasicArrayList*) BasicArrayListD_new();
    this-></xsl:text><xsl:value-of select="name" /><xsl:text>GDConditionWithGroupActionsList = (BasicArrayList*) BasicArrayListD_new();
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
            <xsl:variable name="constant" select="concat(translate(name, $c-lower, $c-upper), '_OBJECT_NAME')" />
        <xsl:text>    this-></xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList = (BasicArrayList*) BasicArrayListD_new();
    this-></xsl:text><xsl:value-of select="name" /><xsl:text>RemoveList = (BasicArrayList*) BasicArrayListD_new();
</xsl:text>
            <xsl:if test="$scene or type = 'TextObject::Text'">
        <xsl:text>    this-></xsl:text><xsl:value-of select="name" /><xsl:text>RectangleList = (BasicArrayList*) BasicArrayListD_new();
</xsl:text>
            </xsl:if>
            <xsl:for-each select="animations[string(name)]">
        <xsl:text>    this-></xsl:text><xsl:value-of select="translate(name, concat($c-lower, ' '), concat($c-upper, '_'))" /><xsl:text> = "</xsl:text><xsl:value-of select="name" /><xsl:text>";
</xsl:text>
            </xsl:for-each>
        <xsl:text>    this-></xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList = BasicArrayList_new(this-></xsl:text><xsl:value-of select="$base" /><xsl:text>nullUtil->NULL_OBJECT_ARRAY);
    this-></xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerDestroyedList = BasicArrayList_new(this-></xsl:text><xsl:value-of select="$base" /><xsl:text>nullUtil->NULL_OBJECT_ARRAY);
    this-></xsl:text><xsl:value-of select="$constant" /><xsl:text> = "</xsl:text><xsl:value-of select="name" /><xsl:text>";
    this-></xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface = GroupFactory_getNextGroupByName(this-></xsl:text><xsl:value-of select="$base" /><xsl:text>groupFactory, this-></xsl:text><xsl:value-of select="$constant" /><xsl:text>);
</xsl:text>
        </xsl:for-each>
        <xsl:if test="objects/behaviors[type = 'DestroyOutsideBehavior::DestroyOutside']">
        <xsl:text>    this->destroyOutsideBehavior = (GDBehavior*) DestroyOutsideBehavior_new();
</xsl:text>
        </xsl:if>
        <xsl:for-each select="/game//objects/type[generate-id() = generate-id(key('c-object-types', .)[1])]">
            <xsl:variable name="key" select="translate(., concat($c-lower, ':'), concat($c-upper, '_'))" />
            <xsl:choose>
                <xsl:when test="$scene">
        <xsl:text>    this-></xsl:text><xsl:value-of select="$key" /><xsl:text> = this->gameGlobals-></xsl:text><xsl:value-of select="$key" /><xsl:text>;
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>    this-></xsl:text><xsl:value-of select="$key" /><xsl:text> = "</xsl:text><xsl:value-of select="." /><xsl:text>";
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups/objects">
        <xsl:text>    BasicArrayList_add(this-></xsl:text><xsl:value-of select="../name" /><xsl:text>GDGameLayerListOfList, this-></xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList);
</xsl:text>
            <xsl:if test="$scene">
        <xsl:text>    BasicArrayList_add(this-></xsl:text><xsl:value-of select="../name" /><xsl:text>GDGameLayerRemoveListOfList, this-></xsl:text><xsl:value-of select="name" /><xsl:text>RemoveList);
</xsl:text>
            </xsl:if>
        <xsl:text>    BasicArrayList_add(this-></xsl:text><xsl:value-of select="../name" /><xsl:text>CacheGDGameLayerListOfList, this-></xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList);
</xsl:text>
        </xsl:for-each>
    </xsl:template>
    <xsl:template name="globals-source">
        <xsl:param name="class" />
        <xsl:text>#include "org/allbinary/game/identification/GroupFactory.h"
#include "org/allbinary/game/layer/behavior/DestroyOutsideBehavior.h"
#include "org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.h"
#include "org/allbinary/layer/event/LayerManagerEvent.h"
#include "org/allbinary/layer/event/LayerManagerEventHandler.h"
#include "org/allbinary/layer/event/LayerManagerEventListener.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/logic/NullUtil.h"
#include "org/allbinary/logic/string/StringUtil.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"

typedef struct {
    LayerManagerEventListener base;
    </xsl:text><xsl:value-of select="$class" /><xsl:text>* owner;
} SceneLayerListener;

static void onDelete(SceneLayerListener* listener, LayerManagerEvent* event) {
    </xsl:text><xsl:value-of select="$class" /><xsl:text>_layerManagerEventListenerRemove(listener->owner, LayerManagerEvent_getLayerInterface(event));
}

static void listen(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this) {
    const char* type = "</xsl:text><xsl:value-of select="$class" /><xsl:text>_LayerListener";
    java_register_class(type, "LayerManagerEventListener");
    java_register_method(type, "onDeleteLayerManagerEvent", (void*) onDelete);
    java_register_method(type, "onDeleteLayerManagerEvent(LayerManagerEvent|)", (void*) onDelete);
    java_register_method(type, "onDeleteLayerManagerEvent@2", (void*) onDelete);
    SceneLayerListener* listener = java_object_alloc(sizeof(SceneLayerListener), type);
    LayerManagerEventListener_init(&amp;listener->base);
    listener->owner = this;
    this->layerManagerEventListener = &amp;listener->base;
    LayerManagerEventHandler_addListener(LayerManagerEventHandler_getInstance(), this->layerManagerEventListener);
}

void </xsl:text><xsl:value-of select="$class" /><xsl:text>_layerManagerEventListenerRemove(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this, AllBinaryLayer* layer) {
</xsl:text>
        <xsl:for-each select="objects[type = 'Sprite' or type = 'ParticleSystem::ParticleEmitter']">
        <xsl:text>    if (BasicArrayList_contains(this-></xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerDestroyedList, layer)) {
        BasicArrayList_remove(this-></xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerDestroyedList, layer);
        if (!BasicArrayList_contains(this-></xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList, layer)) {
            BasicArrayList_add(this-></xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList, layer);
        }
    }
</xsl:text>
        </xsl:for-each>
        <xsl:text>}

</xsl:text>
    </xsl:template>
</xsl:stylesheet>
