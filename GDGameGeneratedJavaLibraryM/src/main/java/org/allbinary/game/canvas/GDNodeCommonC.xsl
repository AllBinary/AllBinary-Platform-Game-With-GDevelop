<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:param name="GD_CURRENT_INDEX" select="0" />
    <xsl:param name="GD_NODE_IDS" />
    <xsl:variable name="index" select="number($GD_CURRENT_INDEX)" />
    <xsl:variable name="scene" select="/game/layouts[position() = $index + 1]" />
    <xsl:variable name="gd" select="concat('GD', $index)" />
    <xsl:variable name="prefix" select="concat($gd, 'SpecialAnimation')" />
    <xsl:variable name="externals" select="/game/externalLayouts[associatedLayout = $scene/name]" />
    <xsl:variable name="externalEvents" select="/game/externalEvents[associatedLayout = $scene/name]" />
    <xsl:variable name="lower" select="'abcdefghijklmnopqrstuvwxyz'" />
    <xsl:variable name="upper" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'" />

    <xsl:template name="c-singleton">
        <xsl:param name="class" />
        <xsl:param name="fields" />
        <xsl:param name="prototypes" />
        <xsl:param name="includes" />
        <xsl:param name="setup" />
        <xsl:param name="registration" />
<xsl:text>// Generated Code Do Not Modify
#pragma once
#include "allbinary_java.h"
typedef struct GDNode GDNode;
typedef struct BasicArrayList BasicArrayList;
typedef struct </xsl:text><xsl:value-of select="$prefix" />ImageResources <xsl:value-of select="$prefix" />ImageResources;
typedef struct <xsl:value-of select="$prefix" />GDResources <xsl:value-of select="$prefix" />GDResources;
typedef struct <xsl:value-of select="$class" /><xsl:text> </xsl:text><xsl:value-of select="$class" />;
struct <xsl:value-of select="$class" /> {
    bool initialized;
<xsl:value-of select="$fields" />};
void <xsl:value-of select="$class" />_register(void);
void <xsl:value-of select="$class" />_staticInit(void);
void <xsl:value-of select="$class" />_init(<xsl:value-of select="$class" />* self);
<xsl:value-of select="$class" />* <xsl:value-of select="$class" />_new(void);
<xsl:value-of select="$class" />* <xsl:value-of select="$class" />_getInstance(void);
<xsl:value-of select="$prototypes" /><xsl:text>//@@ABSOURCE@@
// Generated Code Do Not Modify
#include "</xsl:text><xsl:value-of select="$class" />.h"
<xsl:value-of select="$includes" />
static <xsl:value-of select="$class" />* singleton;

void <xsl:value-of select="$class" />_register(void) {
    static bool registered;
    if (registered) return;
    registered = true;
    java_register_class("<xsl:value-of select="$class" />", nullptr);
    java_register_method("<xsl:value-of select="$class" />", "&lt;new&gt;", (void*) <xsl:value-of select="$class" />_new);
<xsl:value-of select="$registration" />}

void <xsl:value-of select="$class" />_staticInit(void) {
    <xsl:value-of select="$class" />_register();
}

void <xsl:value-of select="$class" />_init(<xsl:value-of select="$class" />* self) {
    <xsl:value-of select="$class" />_staticInit();
    self-&gt;initialized = true;
<xsl:value-of select="$setup" />}

<xsl:value-of select="$class" />* <xsl:value-of select="$class" />_new(void) {
    <xsl:value-of select="$class" />* self = java_object_alloc(sizeof(*self), "<xsl:value-of select="$class" />");
    <xsl:value-of select="$class" />_init(self);
    return self;
}

<xsl:value-of select="$class" />* <xsl:value-of select="$class" />_getInstance(void) {
    if (!singleton) singleton = <xsl:value-of select="$class" />_new();
    return singleton;
}
    </xsl:template>

    <xsl:template name="c-helpers">
<xsl:text>#include "org/allbinary/game/layout/GDNode.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/game/layout/GDUtil.h"
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" />Globals.h"
#include "org/allbinary/util/BasicArrayList.h"
#define GAME (GDGameGlobals_getInstance())
#define SCENE (<xsl:value-of select="$prefix" />Globals_getInstance())
#define NODE(i) (GAME-&gt;nodeArray[GAME-&gt;NODE_##i])
#define TEMP (GAME-&gt;tempGameLayerArray)
#define UTIL (GDUtil_getInstance())
#define SIZE(list) ((int32_t)(intptr_t) JAVA_CALL(list, size))
#define AT(list, i) ((GDGameLayer*) JAVA_CALL(list, get, i))
#define INT_CALL(obj, method) ((int32_t (*)(void*))java_method_of((obj), #method))((obj))
#define RUN(obj, method) ((bool (*)(GDNode*))java_method_of((obj), #method))((obj))
#define RUN_GD(obj, layers) ((bool (*)(GDNode*, GDGameLayer**))java_method_of((obj), "processGD"))((obj), (layers))
#define RUN_INDEX(obj, index) ((bool (*)(GDNode*, int32_t))java_method_of((obj), "processIndex"))((obj), (index))
#define RUN_MOTION(obj, m, last) ((bool (*)(GDNode*, MotionGestureEvent*, MotionGestureInput*))java_method_of((obj), "processMotion"))((obj), (m), (last))
    </xsl:template>

    <xsl:template name="c-instance-helpers">
<xsl:text>#include "org/allbinary/game/canvas/ABToGBUtil.h"
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$gd" />LayoutUtil.h"
#include "org/allbinary/game/canvas/<xsl:value-of select="$gd" />GDObjectsFactory.h"
#include "org/allbinary/game/canvas/<xsl:value-of select="$prefix" />ImageResources.h"
#include "org/allbinary/game/canvas/<xsl:value-of select="$prefix" />GDResources.h"
#include "org/allbinary/game/layer/special/GDConditionWithGroupActions.h"
#include "org/allbinary/game/layer/GDGameLayerFactory.h"
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"
#include "org/allbinary/logic/NullUtil.h"
#include "org/allbinary/graphics/Rectangle.h"
#include "org/allbinary/logic/string/StringMaker.h"
#include "org/allbinary/string/CommonSeps.h"

static GDGameLayer* createLayer(GDGameLayerFactory* factory, const char* name, int32_t number, GDObject* object) {
    float scale = <xsl:value-of select="$gd" />LayoutUtil_getInstance()-&gt;scale;
    GDConditionWithGroupActions_staticInit();
    StringMaker* id = StringMaker_new();
    StringMaker_appendint(StringMaker_append(StringMaker_append(id, name), CommonSeps_getInstance()-&gt;UNDERSCORE), number);
    typedef GDGameLayer* (*Create)(GDGameLayerFactory*, int32_t, const char*, GDObject*, float, float, GDConditionWithGroupActions*);
    return ((Create)java_method_of(factory, "create"))(factory, <xsl:value-of select="$index" />, java_string_of(id), object, scale, scale,
        GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
}
    </xsl:template>

    <xsl:template name="slot">
        <xsl:param name="name" />
        <xsl:variable name="target" select="($scene/objects | $scene/objectsGroups)[name = $name]" />
        <xsl:if test="count($target) != 1">
            <xsl:message terminate="yes">Unknown C23 scene object <xsl:value-of select="$name" />.</xsl:message>
        </xsl:if>
        <xsl:value-of select="count($target/preceding::objects | $target/preceding::objectsGroups)" />
    </xsl:template>
</xsl:stylesheet>
