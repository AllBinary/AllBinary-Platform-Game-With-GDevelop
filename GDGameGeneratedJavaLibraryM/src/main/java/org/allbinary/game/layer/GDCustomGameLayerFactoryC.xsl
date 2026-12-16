<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:template match="/game">
        <xsl:variable name="reset" select="properties/resetAnimationBehavior" />
        <xsl:if test="$reset and not($reset = 'true' or $reset = 'false')">
            <xsl:message terminate="yes">Invalid resetAnimationBehavior in C23 game properties.</xsl:message>
        </xsl:if>
        <xsl:variable name="params">AnimationInterfaceFactoryInterface* drawing, BasicArrayList* layers,
    BasicArrayList* destroyed, Group** groups, BasicArrayList* behaviors, AnimationInterfaceFactoryInterface** animations,
    BasicAnimationInterfaceFactoryInterface** procedural, Rectangle* info, Rectangle*** masks, GDAnimationBehaviorBaseFactory* factory</xsl:variable>
<xsl:text>// Generated Code Do Not Modify
#pragma once
#include "allbinary_java.h"
#include "org/allbinary/game/layer/GDGameLayerFactory.h"

typedef struct GDCustomGameLayerFactory GDCustomGameLayerFactory;
struct GDCustomGameLayerFactory {
    GDGameLayerFactory base;
    AnimationInterfaceFactoryInterface* primitiveDrawingAnimationFactory;
    int32_t width;
    int32_t height;
};
void GDCustomGameLayerFactory_register(void);
void GDCustomGameLayerFactory_staticInit(void);
GDCustomGameLayerFactory* GDCustomGameLayerFactory_new(</xsl:text><xsl:value-of select="$params" />);
void GDCustomGameLayerFactory_init(GDCustomGameLayerFactory* self, <xsl:value-of select="$params" />);
Rectangle* GDCustomGameLayerFactory_initMethod(GDCustomGameLayerFactory*, GDObject*, float, float);
GDGameLayer* GDCustomGameLayerFactory_create(GDCustomGameLayerFactory*, int32_t, const char*, GDObject*, float, float, GDConditionWithGroupActions*);
//@@ABSOURCE@@
// Generated Code Do Not Modify
#include "GDCustomGameLayerFactory.h"
#include "GDCustomGameLayer.h"
#include "org/allbinary/game/layer/special/GDCustomCollidableBehavior.h"
#include "org/allbinary/game/layer/special/GDCustomMaskCollidableBehavior.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/game/multiplayer/layer/RemoteInfo.h"
#include "org/allbinary/graphics/Rectangle.h"
#include "org/allbinary/graphics/PointFactory.h"

void GDCustomGameLayerFactory_register(void) {
    static bool registered;
    if (registered) return;
    registered = true;
    GDGameLayerFactory_register();
    java_register_class("GDCustomGameLayerFactory", "GDGameLayerFactory");
    java_register_method("GDCustomGameLayerFactory", "create", (void*)GDCustomGameLayerFactory_create);
    java_register_method("GDCustomGameLayerFactory", "init", (void*)GDCustomGameLayerFactory_initMethod);
}
void GDCustomGameLayerFactory_staticInit(void) { GDCustomGameLayerFactory_register(); }
GDCustomGameLayerFactory* GDCustomGameLayerFactory_new(<xsl:value-of select="$params" />) {
    GDCustomGameLayerFactory* self = java_object_alloc(sizeof(*self), "GDCustomGameLayerFactory");
    GDCustomGameLayerFactory_init(self, drawing, layers, destroyed, groups, behaviors, animations, procedural, info, masks, factory);
    return self;
}
void GDCustomGameLayerFactory_init(GDCustomGameLayerFactory* self, <xsl:value-of select="$params" />) {
    GDCustomGameLayerFactory_register();
    GDGameLayerFactory_init(&amp;self-&gt;base, layers, destroyed, groups, behaviors, animations, procedural,
        info, masks, factory, <xsl:value-of select="not($reset='false')" />);
    self-&gt;primitiveDrawingAnimationFactory = drawing;
    self-&gt;width = Rectangle_getWidth(info);
    self-&gt;height = Rectangle_getHeight(info);
}
Rectangle* GDCustomGameLayerFactory_initMethod(GDCustomGameLayerFactory* self, GDObject* object, float sx, float sy) {
    GDObject_updateScale(object, sx, sy);
    return Rectangle_new(PointFactory_getInstance()-&gt;ZERO_ZERO,
        (int32_t)(Rectangle_getWidth(self-&gt;base.layerInfo) * sx),
        (int32_t)(Rectangle_getHeight(self-&gt;base.layerInfo) * sy));
}

GDGameLayer* GDCustomGameLayerFactory_create(GDCustomGameLayerFactory* self, int32_t index,
    const char* name, GDObject* object, float sx, float sy, GDConditionWithGroupActions* groups) {
    GDGameLayerFactory* base = &amp;self-&gt;base;
    int width = GDObject_Width(object, nullptr);
    int height = GDObject_Height(object, nullptr);
    bool sized = width != 0 &amp;&amp; height != 0;
    Rectangle_setWidth(base-&gt;layerInfo, sized ? width : self-&gt;width);
    Rectangle_setHeight(base-&gt;layerInfo, sized ? height : self-&gt;height);
    /* Text factories measure their content before positioning events evaluate Width(). */
    Rectangle* bounds = ((typeof(&amp;GDCustomGameLayerFactory_initMethod)) java_virtual_method(self,
        "init", "init(GDObject|float|float|)", (void*) &amp;GDCustomGameLayerFactory_initMethod))(self, object, sx, sy);
    RemoteInfo_staticInit();
    GDCustomGameLayer* layer = GDCustomGameLayer_new(index, JAVA_CALL(self-&gt;primitiveDrawingAnimationFactory, getInstance, 0),
        base-&gt;gameLayerList, base-&gt;gameLayerDestroyedList, base-&gt;behaviorList, RemoteInfo_REMOTE_INFO,
        base-&gt;groupInterface, name, base-&gt;animationInterfaceFactoryInterfaceArray, base-&gt;proceduralAnimationInterfaceFactoryInterfaceArray,
        bounds, base-&gt;rectangleArrayOfArrays, object, JAVA_CALL(base-&gt;animationBehaviorFactory, create), base-&gt;resetAnimationBehavior);
    void* collider = GDGameLayer_hasCollisionMask(&amp;layer-&gt;base)
        ? (void*)GDCustomMaskCollidableBehavior_new(groups, true)
        : (void*)GDCustomCollidableBehavior_new(groups, true);
    JAVA_CALL(layer, setCollidableInferface, collider);
    return &amp;layer-&gt;base;
}
    </xsl:template>
</xsl:stylesheet>