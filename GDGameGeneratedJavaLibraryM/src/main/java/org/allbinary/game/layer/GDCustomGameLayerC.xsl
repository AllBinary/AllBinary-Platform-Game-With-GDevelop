<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:template match="/game">
        <xsl:if test="layouts/objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite'] or layouts/objects/behaviors[type = 'PlatformBehavior::PlatformerObjectBehavior'] or .//behaviorsSharedData[type = 'PathfindingBehavior::PathfindingBehavior']">
            <xsl:message terminate="yes">Direct 2D C23 layers do not support tile maps, platform physics or pathfinding yet.</xsl:message>
        </xsl:if>
        <xsl:variable name="params">int32_t index, Animation* drawing, BasicArrayList* layers, BasicArrayList* destroyed,
    BasicArrayList* behaviors, RemoteInfo* remote, Group** groups, const char* name,
    AnimationInterfaceFactoryInterface** animations, BasicAnimationInterfaceFactoryInterface** procedural,
    Rectangle* info, Rectangle*** masks, GDObject* object, GDAnimationBehaviorBase* animation, bool reset</xsl:variable>
<xsl:text>// Generated Code Do Not Modify
#pragma once
#include "allbinary_java.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
typedef struct BasicGeographicMap BasicGeographicMap;
typedef struct GeographicMapCellType GeographicMapCellType;
typedef struct GeographicMapCellPosition GeographicMapCellPosition;

typedef struct GDCustomGameLayer GDCustomGameLayer;
struct GDCustomGameLayer {
    GDGameLayer base;
    float scale;
};
GDCustomGameLayer* GDCustomGameLayer_new(</xsl:text><xsl:value-of select="$params" />);
void GDCustomGameLayer_init(GDCustomGameLayer* self, <xsl:value-of select="$params" />);
void GDCustomGameLayer_register(void);
void GDCustomGameLayer_staticInit(void);
void GDCustomGameLayer_onMeasure(GDCustomGameLayer*);
void GDCustomGameLayer_setValue(GDCustomGameLayer*, int32_t);
int32_t GDCustomGameLayer_Value(GDCustomGameLayer*);
void GDCustomGameLayer_reset(GDCustomGameLayer*);
void GDCustomGameLayer_upp(GDCustomGameLayer*);
void GDCustomGameLayer_leftp(GDCustomGameLayer*);
void GDCustomGameLayer_rightp(GDCustomGameLayer*);
void GDCustomGameLayer_terrainMove(GDCustomGameLayer*, BasicGeographicMap**, GeographicMapCellType**, int32_t, int32_t);
void GDCustomGameLayer_terrainEvent(GDCustomGameLayer*, int32_t, int32_t, BasicGeographicMap**, GeographicMapCellType**, GeographicMapCellPosition*);
        <xsl:for-each select="layouts">
void GDCustomGameLayer_handleLayout<xsl:value-of select="position()-1" />(GDCustomGameLayer*);
</xsl:for-each>
<xsl:text>//@@ABSOURCE@@
// Generated Code Do Not Modify
#include "GDCustomGameLayer.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/game/layout/GDConfig.h"
#include "org/allbinary/game/layer/form/GDSliderAnimationBehavior.h"
#include "org/allbinary/game/physics/velocity/VelocityProperties.h"
#include "org/allbinary/view/ViewPosition.h"
</xsl:text>
        <xsl:for-each select="layouts">
<xsl:text>#include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="position()-1" />LayoutUtil.h"
</xsl:for-each>

void GDCustomGameLayer_register(void) {
    static bool registered;
    if (registered) return;
    registered = true;
    GDGameLayer_register();
    java_register_class("GDCustomGameLayer", "GDGameLayer");
#define REGISTER(fn) java_register_method("GDCustomGameLayer", #fn, (void*)GDCustomGameLayer_##fn)
    REGISTER(onMeasure);
    REGISTER(setValue);
    REGISTER(Value);
    REGISTER(reset);
    REGISTER(upp);
    REGISTER(leftp);
    REGISTER(rightp);
    REGISTER(terrainEvent);
    REGISTER(terrainMove);
        <xsl:for-each select="layouts">
    REGISTER(handleLayout<xsl:value-of select="position()-1" />);
</xsl:for-each>
#undef REGISTER
}
void GDCustomGameLayer_staticInit(void) { GDCustomGameLayer_register(); }

GDCustomGameLayer* GDCustomGameLayer_new(<xsl:value-of select="$params" />) {
    GDCustomGameLayer* self = java_object_alloc(sizeof(*self), "GDCustomGameLayer");
    GDCustomGameLayer_init(self, index, drawing, layers, destroyed, behaviors, remote, groups, name,
        animations, procedural, info, masks, object, animation, reset);
    return self;
}

void GDCustomGameLayer_init(GDCustomGameLayer* self, <xsl:value-of select="$params" />) {
    GDCustomGameLayer_register();
    GDGameLayer_init(&amp;self-&gt;base, drawing, layers, destroyed, behaviors, VelocityProperties_new(9600, 9600),
        remote, groups, name, animations, procedural, info, masks, ViewPosition_getInstanceD(), object, animation, reset);
        <xsl:for-each select="layouts">
            <xsl:variable name="i" select="position()-1" />
    if (index == <xsl:value-of select="$i" />) {
        GDCustomGameLayer_handleLayout<xsl:value-of select="$i" />(self);
        self-&gt;scale = GDConfig_getScaleThreed(GDConfig_getInstance(), GD<xsl:value-of select="$i" />LayoutUtil_getInstance()-&gt;scale);
    }
        </xsl:for-each>
}

void GDCustomGameLayer_onMeasure(GDCustomGameLayer* self) {
    void* text = self-&gt;base.initIndexedAnimationInterfaceArrayP[0];
    GDObject* object = self-&gt;base.gdObject;
    object-&gt;width = (int32_t)((int32_t)(intptr_t)JAVA_CALL(text, getWidth) / self-&gt;scale);
    object-&gt;height = (int32_t)(intptr_t)JAVA_CALL(text, getFontHeight);
    JAVA_CALL(self, setWidth, object-&gt;width);
    JAVA_CALL(self, setHeight, object-&gt;height);
}

static GDSliderAnimationBehavior* slider(GDCustomGameLayer* self) {
    return JAVA_CALL(GDGameLayer_getDimensionalBehavior(&amp;self-&gt;base), getAnimationBehavior);
}
void GDCustomGameLayer_setValue(GDCustomGameLayer* self, int32_t value) { GDSliderAnimationBehavior_setValue(slider(self), value); }
int32_t GDCustomGameLayer_Value(GDCustomGameLayer* self) { return GDSliderAnimationBehavior_Value(slider(self)); }

/* The plain top-view layout provides empty movement and terrain hooks. */
void GDCustomGameLayer_reset(GDCustomGameLayer* self) {}
void GDCustomGameLayer_upp(GDCustomGameLayer* self) {}
void GDCustomGameLayer_leftp(GDCustomGameLayer* self) {}
void GDCustomGameLayer_rightp(GDCustomGameLayer* self) {}
void GDCustomGameLayer_terrainMove(GDCustomGameLayer* self, BasicGeographicMap** maps, GeographicMapCellType** cells, int32_t dx, int32_t dy) {}
void GDCustomGameLayer_terrainEvent(GDCustomGameLayer* self, int32_t dx, int32_t dy, BasicGeographicMap** maps, GeographicMapCellType** cells, GeographicMapCellPosition* pos) {}
        <xsl:for-each select="layouts">
void GDCustomGameLayer_handleLayout<xsl:value-of select="position()-1" />(GDCustomGameLayer* self) {}
</xsl:for-each>
    </xsl:template>
</xsl:stylesheet>