<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:param name="mask" select="false()" />
    <xsl:template match="/game">
        <xsl:if test="layouts/objects[type='TileMap::TileMap']">
            <xsl:message terminate="yes">C23 tile-map collisions are not supported yet.</xsl:message>
        </xsl:if>
        <xsl:variable name="name">GDCustom<xsl:if test="$mask">Mask</xsl:if>CollidableBehavior</xsl:variable>
        <xsl:variable name="pair">(<xsl:value-of select="$name" />* self, CollidableCompositeLayer* owner, CollidableCompositeLayer* other)</xsl:variable>
<xsl:text>// Generated Code Do Not Modify
#pragma once
#include "allbinary_java.h"
#include "org/allbinary/game/collision/CollidableBaseBehavior.h"
typedef struct GDConditionWithGroupActions GDConditionWithGroupActions;
typedef struct </xsl:text><xsl:value-of select="$name" /><xsl:text> </xsl:text><xsl:value-of select="$name" />;
struct <xsl:value-of select="$name" /> {
    CollidableBaseBehavior base;
    GDConditionWithGroupActions* conditionWIthGroupActions;
};

void <xsl:value-of select="$name" />_register(void);
void <xsl:value-of select="$name" />_staticInit(void);
<xsl:value-of select="$name" />* <xsl:value-of select="$name" />_new(GDConditionWithGroupActions*, bool);
void <xsl:value-of select="$name" />_init(<xsl:value-of select="$name" />*, GDConditionWithGroupActions*, bool);
bool <xsl:value-of select="$name" />_isCollision<xsl:value-of select="$pair" />;
bool <xsl:value-of select="$name" />_isCollision2<xsl:value-of select="$pair" />;
void <xsl:value-of select="$name" />_collide<xsl:value-of select="$pair" />;
bool <xsl:value-of select="$name" />_isCollisionInterface(<xsl:value-of select="$name" />*, CollidableCompositeLayer*, CollidableInterfaceCompositeInterface*);
void <xsl:value-of select="$name" />_collideInterface(<xsl:value-of select="$name" />*, CollidableCompositeLayer*, CollidableInterfaceCompositeInterface*);
        <xsl:if test="$mask">
void <xsl:value-of select="$name" />_paint(<xsl:value-of select="$name" />*, CollidableCompositeLayer*, Graphics*);
void <xsl:value-of select="$name" />_update(<xsl:value-of select="$name" />*);
</xsl:if>
//@@ABSOURCE@@
// Generated Code Do Not Modify
#include "<xsl:value-of select="$name" />.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layer/special/GDConditionWithGroupActions.h"
#include "org/allbinary/game/layer/CollidableCompositeLayer.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/util/BasicArrayList.h"
        <xsl:if test="$mask">
#include "org/allbinary/graphics/Rectangle.h"
#include "org/allbinary/graphics/GPoint.h"
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#include "org/allbinary/graphics/color/BasicColorSetUtil.h"
#include "org/allbinary/math/RectangleCollisionUtil.h"
#include "javax/microedition/lcdui/Graphics.h"
        </xsl:if>

void <xsl:value-of select="$name" />_register(void) {
    static bool registered;
    if (registered) return;
    registered = true;
    CollidableBaseBehavior_register();
    java_register_class("<xsl:value-of select="$name" />", "CollidableBaseBehavior");
#define REGISTER(fn) java_register_method("<xsl:value-of select="$name" />", #fn, (void*)<xsl:value-of select="$name" />_##fn)
    REGISTER(isCollision);
    REGISTER(isCollision2);
    REGISTER(collide);
    REGISTER(isCollisionInterface);
    REGISTER(collideInterface);
        <xsl:if test="$mask">
    REGISTER(paint);
    REGISTER(update);
        </xsl:if>
#undef REGISTER
}
void <xsl:value-of select="$name" />_staticInit(void) { <xsl:value-of select="$name" />_register(); }
void <xsl:value-of select="$name" />_init(<xsl:value-of select="$name" />* self, GDConditionWithGroupActions* groups, bool enabled) {
    <xsl:value-of select="$name" />_register();
    CollidableBaseBehavior_init(&amp;self-&gt;base, enabled);
    self-&gt;conditionWIthGroupActions = groups;
}
<xsl:value-of select="$name" />* <xsl:value-of select="$name" />_new(GDConditionWithGroupActions* groups, bool enabled) {
    <xsl:value-of select="$name" />* self = java_object_alloc(sizeof(*self), "<xsl:value-of select="$name" />");
    <xsl:value-of select="$name" />_init(self, groups, enabled);
    return self;
}

        <xsl:choose>
            <xsl:when test="$mask">
typedef struct { int x, y, width, height; } Bounds;
#define READ_INT(obj, fn) ((int32_t (*)(void*))java_method_of(obj, #fn))(obj)
static Bounds bounds(GDGameLayer* layer, bool masked) {
    void* view = JAVA_CALL(layer, getViewPosition);
    Bounds b = { .x = READ_INT(view, getX), .y = READ_INT(view, getY) };
    if (masked) {
        IndexedAnimation* animation = GDGameLayer_getIndexedAnimationInterface(layer);
        int frame = READ_INT(animation, getFrame);
        Rectangle* mask = layer-&gt;rectangleArrayOfArrays[layer-&gt;gdObject-&gt;animation][frame];
        GPoint* point = Rectangle_getPoint(mask);
        b.x += READ_INT(point, getX);
        b.y += READ_INT(point, getY);
        b.width = Rectangle_getWidth(mask);
        b.height = Rectangle_getHeight(mask);
    } else {
        b.width = READ_INT(layer, getWidth);
        b.height = READ_INT(layer, getHeight);
    }
    return b;
}
bool <xsl:value-of select="$name" />_isCollision<xsl:value-of select="$pair" /> {
    if (owner == other) return false;
    Bounds a = bounds((GDGameLayer*)owner, true);
    Bounds b = bounds((GDGameLayer*)other, GDGameLayer_hasCollisionMask((GDGameLayer*)other));
    return RectangleCollisionUtil_isCollision(RectangleCollisionUtil_getInstance(),
        a.x, a.y, a.x + a.width, a.y + a.height, b.x, b.y, b.x + b.width, b.y + b.height);
}
void <xsl:value-of select="$name" />_paint(<xsl:value-of select="$name" />* self, CollidableCompositeLayer* owner, Graphics* graphics) {
    Bounds b = bounds((GDGameLayer*)owner, true);
    BasicColorSetUtil_setBasicColorP(BasicColorSetUtil_getInstance(), graphics, BasicColorFactory_getInstance()-&gt;YELLOW);
    typedef void (*DrawRect)(Graphics*, int32_t, int32_t, int32_t, int32_t);
    ((DrawRect)java_method_of(graphics, "drawRect"))(graphics, b.x, b.y, b.width, b.height);
}
void <xsl:value-of select="$name" />_update(<xsl:value-of select="$name" />* self) {
    java_throw(java_exception_new("RuntimeException", "Mask update not implemented"));
}
            </xsl:when>
            <xsl:otherwise>
bool <xsl:value-of select="$name" />_isCollision<xsl:value-of select="$pair" /> {
    return CollidableBaseBehavior_isCollision(&amp;self-&gt;base, owner, other);
}
            </xsl:otherwise>
        </xsl:choose>
bool <xsl:value-of select="$name" />_isCollision2<xsl:value-of select="$pair" /> {
    <xsl:value-of select="$name" />* peer = JAVA_CALL(other, getCollidableInferface);
    if (!(intptr_t)JAVA_CALL(peer-&gt;conditionWIthGroupActions-&gt;groupWithActionsList, size)) return false;
    Group** a = JAVA_CALL(owner, getGroupInterface);
    Group** b = JAVA_CALL(other, getGroupInterface);
    return a[0] != b[0] &amp;&amp; <xsl:value-of select="$name" />_isCollision(self, owner, other);
}

void <xsl:value-of select="$name" />_collide<xsl:value-of select="$pair" /> {
    if (GDGameLayer_isDestroyed((GDGameLayer*)owner) || GDGameLayer_isDestroyed((GDGameLayer*)other)) return;
    BasicArrayList* actions = self-&gt;conditionWIthGroupActions-&gt;groupWithActionsList;
    if (!(intptr_t)JAVA_CALL(actions, size)) return;
    Group** groups = JAVA_CALL(other, getGroupInterface);
    for (int i = 0; i &lt; java_array_length(groups); ++i) {
        if ((int32_t)(intptr_t)JAVA_CALL(actions, indexOf, groups[i]) &gt;= 0)
            java_throw(java_exception_new("RuntimeException", "Use GDevelop collision event dispatch"));
    }
}
bool <xsl:value-of select="$name" />_isCollisionInterface(<xsl:value-of select="$name" />* self, CollidableCompositeLayer* owner, CollidableInterfaceCompositeInterface* other) {
    return false;
}
void <xsl:value-of select="$name" />_collideInterface(<xsl:value-of select="$name" />* self, CollidableCompositeLayer* owner, CollidableInterfaceCompositeInterface* other) {
    /* Obsolete interface retained by the Java collision API. */
}
    </xsl:template>
</xsl:stylesheet>