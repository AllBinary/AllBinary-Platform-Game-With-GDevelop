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
<xsl:template name="gd-resources">
        <xsl:param name="index" select="-1" />
        <xsl:param name="class" select="'GDGlobalsGDResources'" />
        <xsl:param name="factory" select="'GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'" />
        <xsl:param name="resources" select="'GDGlobalSpecialAnimationResources'" />
        <xsl:variable name="state"><xsl:choose><xsl:when test="$index = -1">gameGlobals</xsl:when><xsl:otherwise>globals</xsl:otherwise></xsl:choose></xsl:variable>
        <xsl:text>#pragma once
#include "allbinary_java.h"
#include "org/allbinary/animation/special/SpecialAnimation.h"
typedef struct PointFactory PointFactory;
typedef struct BasicColorUtil BasicColorUtil;
typedef struct SmallBasicColorCacheFactory SmallBasicColorCacheFactory;
typedef struct </xsl:text><xsl:value-of select="$resources" /><xsl:text> </xsl:text><xsl:value-of select="$resources" /><xsl:text>;
typedef struct </xsl:text><xsl:value-of select="$factory" /><xsl:text> </xsl:text><xsl:value-of select="$factory" /><xsl:text>;
typedef struct BasicArrayList BasicArrayList;
typedef struct GDGameLayerFactory GDGameLayerFactory;
typedef struct Rectangle Rectangle;
typedef struct AnimationInterfaceFactoryInterface AnimationInterfaceFactoryInterface;
typedef struct BasicAnimationInterfaceFactoryInterface BasicAnimationInterfaceFactoryInterface;
typedef struct </xsl:text><xsl:value-of select="$class" /><xsl:text> </xsl:text><xsl:value-of select="$class" /><xsl:text>;
struct </xsl:text><xsl:value-of select="$class" /><xsl:text> {
    SpecialAnimation base;
    PointFactory* pointFactory;
    BasicColorUtil* basicColorUtil;
    SmallBasicColorCacheFactory* smallBasicColorCacheFactory;
</xsl:text>
        <xsl:choose>
            <xsl:when test="$index = -1">
        <xsl:text>    struct GDUtil* gdUtil;
    struct GDGameGlobals* gameGlobals;
    struct GDExtensionGDNodes* gdExtensionGDNodes;
</xsl:text>
            </xsl:when>
            <xsl:otherwise>
        <xsl:text>    struct GD</xsl:text><xsl:value-of select="$index" /><xsl:text>SpecialAnimationGlobals* globals;
</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
        <xsl:text>    </xsl:text><xsl:value-of select="$resources" /><xsl:text>* specialAnimationResources;
    </xsl:text><xsl:value-of select="$factory" /><xsl:text>* animationInterfaceFactoryInterfaceFactory;
</xsl:text>
        <xsl:for-each select="objectsGroups">
        <xsl:text>    BasicArrayList* </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactoryList;
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
        <xsl:text>    AnimationInterfaceFactoryInterface** </xsl:text><xsl:value-of select="name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray;
    BasicAnimationInterfaceFactoryInterface** </xsl:text><xsl:value-of select="name" /><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray;
    Rectangle* </xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo;
    Rectangle*** </xsl:text><xsl:value-of select="name" /><xsl:text>RectangleArrayOfArrays;
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
        <xsl:text>    GDGameLayerFactory* </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory;
</xsl:text>
        </xsl:for-each>
        <xsl:text>};

</xsl:text>
        <xsl:call-template name="c-prototypes"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        <xsl:text>//@@ABSOURCE@@
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$class" /><xsl:text>.h"
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$resources" /><xsl:text>.h"
#include "org/allbinary/animation/image/</xsl:text><xsl:value-of select="$factory" /><xsl:text>.h"
#include "org/allbinary/animation/AnimationBehavior.h"
#include "org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.h"
#include "org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.h"
#include "org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.h"
#include "org/allbinary/animation/NullAnimationFactory.h"
#include "org/allbinary/animation/text/CustomTextAnimationFactory.h"
#include "org/allbinary/game/layer/GDCustomGameLayerFactory.h"
#include "org/allbinary/game/layer/GDRotationBehaviorFactory.h"
#include "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h"
#include "org/allbinary/game/layer/NullGDGameLayerFactory.h"
#include "org/allbinary/game/layout/GDConfig.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/graphics/color/BasicColorUtil.h"
#include "org/allbinary/graphics/color/SmallBasicColorCacheFactory.h"
#include "org/allbinary/graphics/PointFactory.h"
#include "org/allbinary/graphics/Rectangle.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
</xsl:text>
        <xsl:choose>
            <xsl:when test="$index = -1">
        <xsl:text>#include "org/allbinary/game/canvas/GDGameGlobals.h"
#include "org/allbinary/game/canvas/GDExtensionGDNodes.h"
#include "org/allbinary/game/layout/GDUtil.h"
#include "org/allbinary/game/configuration/feature/Features.h"
#include "org/allbinary/graphics/opengles/OpenGLFeatureFactory.h"
</xsl:text>
            </xsl:when>
            <xsl:otherwise>
        <xsl:text>#include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil.h"
#include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index" /><xsl:text>SpecialAnimationGlobals.h"
</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
        <xsl:if test="objects[type = 'TextObject::Text']">
        <xsl:text>typedef struct {
    GDCustomGameLayerFactory base;
    float scale;
} TextFactory;

static Rectangle* initText(TextFactory* factory, GDObject* object, float scaleX, float scaleY) {
    GDGameLayerFactory* base = &amp;factory->base.base;
    CustomTextAnimationFactory* text = (CustomTextAnimationFactory*) base->animationInterfaceFactoryInterfaceArray[0];
    object->width = (int32_t) (CustomTextAnimationFactory_getWidth(text) / factory->scale);
    object->height = CustomTextAnimationFactory_getHeight(text);
    return Rectangle_new(PointFactory_getInstance()->ZERO_ZERO, Rectangle_getWidth(base->layerInfo), Rectangle_getHeight(base->layerInfo));
}
</xsl:text>
        </xsl:if>
        <xsl:call-template name="c-construct">
            <xsl:with-param name="class" select="$class" />
            <xsl:with-param name="base" select="'SpecialAnimation'" />
        </xsl:call-template>
        <xsl:text>    SpecialAnimation_init(&amp;this->base, AnimationBehavior_getInstance());
    this->pointFactory = PointFactory_getInstance();
    this->basicColorUtil = BasicColorUtil_getInstance();
    this->smallBasicColorCacheFactory = SmallBasicColorCacheFactory_getInstance();
</xsl:text>
        <xsl:choose>
            <xsl:when test="$index = -1">
        <xsl:text>    this->gdUtil = GDUtil_getInstance();
    this->gameGlobals = GDGameGlobals_getInstance();
    this->gdExtensionGDNodes = GDExtensionGDNodes_getInstance();
</xsl:text>
            </xsl:when>
            <xsl:otherwise>
        <xsl:text>    this->globals = GD</xsl:text><xsl:value-of select="$index" /><xsl:text>SpecialAnimationGlobals_getInstance();
</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
        <xsl:text>    this->specialAnimationResources = </xsl:text><xsl:value-of select="$resources" /><xsl:text>_getInstance();
    this->animationInterfaceFactoryInterfaceFactory = </xsl:text><xsl:value-of select="$factory" /><xsl:text>_new();
</xsl:text>
        <xsl:for-each select="objectsGroups">
        <xsl:text>    this-></xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactoryList = (BasicArrayList*) BasicArrayListD_new();
</xsl:text>
        </xsl:for-each>
        <xsl:if test="objects">
        <xsl:text>    NullGDGameLayerFactory_staticInit();
</xsl:text>
        </xsl:if>
        <xsl:for-each select="objects">
        <xsl:text>    this-></xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory = (GDGameLayerFactory*) NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY;
</xsl:text>
        </xsl:for-each>
        <xsl:choose>
            <xsl:when test="$index = -1">
        <xsl:text>    Features* features = Features_getInstance();
    OpenGLFeatureFactory* gl = OpenGLFeatureFactory_getInstance();
    bool isThreed = Features_isFeature(features, (Feature*) gl->OPENGL_2D_AND_3D) || Features_isFeature(features, (Feature*) gl->OPENGL_3D);
    </xsl:text><xsl:value-of select="$factory" /><xsl:text>_initMethod(this->animationInterfaceFactoryInterfaceFactory, -1);
    float scale = GDConfig_getGameScale(GDConfig_getInstance(), </xsl:text><xsl:value-of select="properties/scale/android" /><xsl:text>, </xsl:text><xsl:value-of select="properties/scale/html" /><xsl:text>, </xsl:text><xsl:value-of select="properties/scale/j2se" /><xsl:text>);
</xsl:text>
            </xsl:when>
            <xsl:otherwise>
        <xsl:text>    float scale = GDConfig_getScaleThreed(GDConfig_getInstance(), GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil_getInstance()->scale);
    </xsl:text><xsl:value-of select="$factory" /><xsl:text>_initMethod(this->animationInterfaceFactoryInterfaceFactory, </xsl:text><xsl:value-of select="$index" /><xsl:text>);
</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
        <xsl:if test="objects">
        <xsl:text>    BaseResourceAnimationInterfaceFactoryInterfaceFactory* images = (BaseResourceAnimationInterfaceFactoryInterfaceFactory*) this->animationInterfaceFactoryInterfaceFactory;
    </xsl:text><xsl:value-of select="$resources" /><xsl:text>* names = this->specialAnimationResources;
</xsl:text>
        </xsl:if>
        <xsl:if test="objects[type = 'TextObject::Text']">
        <xsl:text>    const char* textType = "</xsl:text><xsl:value-of select="$class" /><xsl:text>_TextFactory";
    java_register_class(textType, "GDCustomGameLayerFactory");
    java_register_method(textType, "init", (void*) initText);
    java_register_method(textType, "init(GDObject|float|float|)", (void*) initText);
    java_register_method(textType, "init@4", (void*) initText);
</xsl:text>
        </xsl:if>
        <xsl:for-each select="objects">
            <xsl:variable name="name" select="name" />
            <xsl:variable name="groups" select="../objectsGroups[objects/name = $name]" />
            <xsl:variable name="key" select="translate(name, $c-lower, $c-upper)" />
        <xsl:text>    {
        AnimationInterfaceFactoryInterfaceComposite* animations = (AnimationInterfaceFactoryInterfaceComposite*)
            BaseResourceAnimationInterfaceFactoryInterfaceFactory_getBasicAnimationInterfaceFactoryInstance(images, names-></xsl:text><xsl:value-of select="$key" /><xsl:text>_ANIMATION_NAME);
        this-></xsl:text><xsl:value-of select="name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray = AnimationInterfaceFactoryInterfaceComposite_getAnimationInterfaceFactoryInterfaceArray(animations);
        BaseAnimationInterfaceFactoryInterfaceComposite* procedural = (BaseAnimationInterfaceFactoryInterfaceComposite*)
            BaseResourceAnimationInterfaceFactoryInterfaceFactory_getBasicAnimationInterfaceFactoryInstance(images, names-></xsl:text><xsl:value-of select="$key" /><xsl:text>_PROCEDURAL_ANIMATION_NAME);
        this-></xsl:text><xsl:value-of select="name" /><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = BaseAnimationInterfaceFactoryInterfaceComposite_getBasicAnimationInterfaceFactoryInterfaceArray(procedural);
        this-></xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo = BaseResourceAnimationInterfaceFactoryInterfaceFactory_getRectangle(images, names-></xsl:text><xsl:value-of select="$key" /><xsl:text>_RECTANGLE_NAME);
        this-></xsl:text><xsl:value-of select="name" /><xsl:text>RectangleArrayOfArrays = BaseResourceAnimationInterfaceFactoryInterfaceFactory_getRectangleArrayOfArrays(images, names-></xsl:text><xsl:value-of select="$key" /><xsl:text>_ANIMATION_NAME);
        Group** groups = java_array_new(sizeof(Group*), </xsl:text><xsl:value-of select="count($groups) + 1" /><xsl:text>);
</xsl:text>
            <xsl:for-each select="$groups">
        <xsl:text>        groups[</xsl:text><xsl:value-of select="position() - 1" /><xsl:text>] = this-></xsl:text><xsl:value-of select="$state" /><xsl:text>-></xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface;
</xsl:text>
            </xsl:for-each>
        <xsl:text>        groups[</xsl:text><xsl:value-of select="count($groups)" /><xsl:text>] = this-></xsl:text><xsl:value-of select="$state" /><xsl:text>-></xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface;
</xsl:text>
            <xsl:choose>
                <xsl:when test="type = 'TextObject::Text'">
        <xsl:text>        int32_t color = BasicColorUtil_getARGB(this->basicColorUtil, 255, </xsl:text><xsl:value-of select="color/r" /><xsl:text>, </xsl:text><xsl:value-of select="color/g" /><xsl:text>, </xsl:text><xsl:value-of select="color/b" /><xsl:text>);
        CustomTextAnimationFactory* text = (CustomTextAnimationFactory*) this-></xsl:text><xsl:value-of select="name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray[0];
        text->basicColor = SmallBasicColorCacheFactory_getAndOrCreate(this->smallBasicColorCacheFactory, color);
        Rectangle_setWidth(this-></xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo, (int32_t) (CustomTextAnimationFactory_getWidth(text) / scale));
        Rectangle_setHeight(this-></xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo, CustomTextAnimationFactory_getHeight(text));
        TextFactory* factory = java_object_alloc(sizeof(TextFactory), textType);
        factory->scale = scale;
        GDCustomGameLayerFactory_init(&amp;factory->base, (AnimationInterfaceFactoryInterface*) NullAnimationFactory_getFactoryInstance(),
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>        GDCustomGameLayerFactory* factory = GDCustomGameLayerFactory_new((AnimationInterfaceFactoryInterface*) NullAnimationFactory_getFactoryInstance(),
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        <xsl:text>            this-></xsl:text><xsl:value-of select="$state" /><xsl:text>-></xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList, this-></xsl:text><xsl:value-of select="$state" /><xsl:text>-></xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerDestroyedList,
            groups, (BasicArrayList*) BasicArrayListD_new(), this-></xsl:text><xsl:value-of select="name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray,
            this-></xsl:text><xsl:value-of select="name" /><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this-></xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo, this-></xsl:text><xsl:value-of select="name" /><xsl:text>RectangleArrayOfArrays,
</xsl:text>
            <xsl:choose>
                <xsl:when test="type = 'TextObject::Text'">
        <xsl:text>            GDAnimationBehaviorBaseFactory_getInstance());
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>            (GDAnimationBehaviorBaseFactory*) GDRotationBehaviorFactory_getInstance());
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        <xsl:text>        this-></xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory = (GDGameLayerFactory*) factory;
    }
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups/objects">
        <xsl:text>    BasicArrayList_add(this-></xsl:text><xsl:value-of select="../name" /><xsl:text>GDGameLayerFactoryList, this-></xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory);
</xsl:text>
        </xsl:for-each>
        <xsl:text>}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
