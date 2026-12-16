<?xml version="1.0" encoding="UTF-8"?>
<!-- AllBinary Open License Version 1. Copyright (c) 2011 AllBinary. -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="text" encoding="UTF-8"/>
    <xsl:template name="lazyJ2seFactory">
        <xsl:param name="layout" select="'Global'"/>
        <xsl:param name="touch" select="false()"/>
        <xsl:variable name="global" select="$layout = 'Global'"/>
        <xsl:variable name="id"><xsl:if test="not($global)"><xsl:value-of select="$layout"/></xsl:if></xsl:variable>
        <xsl:variable name="kind"><xsl:choose>
            <xsl:when test="$global">GlobalGame</xsl:when>
            <xsl:when test="$touch">TouchGame</xsl:when>
            <xsl:otherwise>Game</xsl:otherwise>
        </xsl:choose></xsl:variable>
        <xsl:variable name="class" select="concat('GD',$id,'Game',$kind,'ResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory')"/>
        <xsl:variable name="buttons" select="concat('GD',$id,'GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory')"/>
        <xsl:variable name="keys" select="concat('GD',$layout,'SpecialAnimationResources')"/>
        <xsl:variable name="selected" select="objects[(type='Sprite' and contains(name,'btn_')=$touch) or (not($touch) and type='TextObject::Text')]"/>
        <xsl:variable name="params"><xsl:choose><xsl:when test="$touch">ABHashtable* animations, ABHashtable* rectangles, ABHashtable* masks</xsl:when><xsl:otherwise>void</xsl:otherwise></xsl:choose></xsl:variable>
#pragma once
#include "allbinary_java.h"
#include "org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.h"
typedef struct <xsl:value-of select="$class"/><xsl:text> </xsl:text><xsl:value-of select="$class"/>;
struct <xsl:value-of select="$class"/> {
    BaseResourceAnimationInterfaceFactoryInterfaceFactory base;
    float scale;
};
void <xsl:value-of select="$class"/>_register(void);
void <xsl:value-of select="$class"/>_staticInit(void);
<xsl:value-of select="$class"/>* <xsl:value-of select="$class"/>_new(<xsl:value-of select="$params"/>);
void <xsl:value-of select="$class"/>_init(<xsl:value-of select="$class"/>* self<xsl:if test="$touch">, <xsl:value-of select="$params"/></xsl:if>);
void <xsl:value-of select="$class"/>_initMethod2(<xsl:value-of select="$class"/>* self, int32_t level);
void <xsl:value-of select="$class"/>_initMethod3(<xsl:value-of select="$class"/>* self, ImageCache* cache, int32_t level);
#define <xsl:value-of select="$class"/>_initMethod(...) JAVA_OVERLOADED(<xsl:value-of select="$class"/>_initMethod, __VA_ARGS__)
bool <xsl:value-of select="$class"/>_isLoadingLevel(<xsl:value-of select="$class"/>* self, int32_t level);
bool <xsl:value-of select="$class"/>_isFeature(<xsl:value-of select="$class"/>* self);
//@@ABSOURCE@@
#include "org/allbinary/animation/image/<xsl:value-of select="$class"/>.h"
#include "org/allbinary/game/canvas/<xsl:value-of select="$keys"/>.h"
<xsl:if test="not($global)">#include "org/allbinary/game/canvas/GD<xsl:value-of select="$layout"/>LayoutUtil.h"
</xsl:if><xsl:if test="not($touch or $global)">#include "org/allbinary/animation/image/<xsl:value-of select="$buttons"/>.h"
</xsl:if>#include "org/allbinary/animation/AnimationBehaviorFactory.h"
#include "org/allbinary/animation/IndexedAnimationBehaviorFactory.h"
#include "org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.h"
#include "org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.h"
#include "org/allbinary/animation/image/AllBinaryJ2SEImageRotationAnimationFactory.h"
#include "org/allbinary/animation/image/LazyImageRotationAnimationFactory.h"
#include "org/allbinary/animation/image/sprite/OneRowSpriteIndexedAnimationFactory.h"
#include "org/allbinary/animation/text/CustomTextAnimationFactory.h"
#include "org/allbinary/game/configuration/feature/Features.h"
#include "org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h"
#include "org/allbinary/game/resource/ResourceLoadingLevelFactory.h"
#include "org/allbinary/game/resource/ResourceLoadingLevel.h"
#include "org/allbinary/graphics/opengles/OpenGLFeatureFactory.h"
#include "org/allbinary/graphics/PointFactory.h"
#include "org/allbinary/graphics/Rectangle.h"
#include "org/allbinary/image/ImageCacheFactory.h"
#include "org/allbinary/image/ImageCache.h"
#include "org/allbinary/logic/StdUtil.h"
#include "org/allbinary/util/ABHashtable.h"
#include "org/allbinary/logic/math/PrimitiveIntUtil.h"
#include "org/allbinary/media/ScaleProperties.h"
#include "javax/microedition/lcdui/Image.h"

typedef <xsl:value-of select="$class"/> Factory;
#define FACTORY(method) <xsl:value-of select="$class"/>_##method
#define FACTORY_NAME "<xsl:value-of select="$class"/>"
#define BASE(method) BaseResourceAnimationInterfaceFactoryInterfaceFactory_##method

void FACTORY(register)(void) {
    static bool registered;
    if (registered) return;
    registered = true;
    BASE(register)();
    java_register_class(FACTORY_NAME, "BaseResourceAnimationInterfaceFactoryInterfaceFactory");
    java_register_method(FACTORY_NAME, "&lt;new&gt;", (void*) FACTORY(new));
    java_register_method(FACTORY_NAME, "init", (void*) FACTORY(initMethod2));
    java_register_method(FACTORY_NAME, "init@2", (void*) FACTORY(initMethod2));
    java_register_method(FACTORY_NAME, "init(int|)", (void*) FACTORY(initMethod2));
    java_register_method(FACTORY_NAME, "init@3", (void*) FACTORY(initMethod3));
    java_register_method(FACTORY_NAME, "init(ImageCache|int|)", (void*) FACTORY(initMethod3));
    java_register_method(FACTORY_NAME, "isLoadingLevel", (void*) FACTORY(isLoadingLevel));
    java_register_method(FACTORY_NAME, "isLoadingLevel(int|)", (void*) FACTORY(isLoadingLevel));
    java_register_method(FACTORY_NAME, "isLoadingLevel@2", (void*) FACTORY(isLoadingLevel));
    java_register_method(FACTORY_NAME, "isFeature", (void*) FACTORY(isFeature));
    java_register_method(FACTORY_NAME, "isFeature()", (void*) FACTORY(isFeature));
    java_register_method(FACTORY_NAME, "isFeature@1", (void*) FACTORY(isFeature));
}

void FACTORY(staticInit)(void) { FACTORY(register)(); }

void FACTORY(init)(Factory* self<xsl:if test="$touch">, <xsl:value-of select="$params"/></xsl:if>) {
    FACTORY(register)();
<xsl:choose><xsl:when test="$touch">    BASE(init)(&amp;self->base, "Game Image Animations", animations, rectangles, masks);
</xsl:when><xsl:otherwise>    StdUtil* util = StdUtil_getInstance();
    BASE(init)(&amp;self->base, "Game Image Animations", StdUtil_createHashtable(util),
               StdUtil_createHashtable(util), StdUtil_createHashtable(util));
</xsl:otherwise></xsl:choose>    self->scale = <xsl:choose><xsl:when test="$global">1.0f</xsl:when><xsl:otherwise>GD<xsl:value-of select="$layout"/>LayoutUtil_getInstance()->scale</xsl:otherwise></xsl:choose>;
}

Factory* FACTORY(new)(<xsl:value-of select="$params"/>) {
    Factory* self = java_object_alloc(sizeof(Factory), FACTORY_NAME);
    FACTORY(init)(self<xsl:if test="$touch">, animations, rectangles, masks</xsl:if>);
    return self;
}

bool FACTORY(isLoadingLevel)(Factory* self, int32_t level) {
    return <xsl:choose><xsl:when test="$touch">level == 1</xsl:when><xsl:otherwise>level == ResourceLoadingLevel_getLevel(ResourceLoadingLevelFactory_getInstance()->LOAD_GAME)
        || BASE(isLoadingLevel)(&amp;self->base, level)</xsl:otherwise></xsl:choose>;
}

bool FACTORY(isFeature)(Factory* self) {
    Features* features = Features_getInstance();
    GraphicsFeatureFactory* graphics = GraphicsFeatureFactory_getInstance();
    OpenGLFeatureFactory* gl = OpenGLFeatureFactory_getInstance();
    return Features_isFeature(features, (Feature*) graphics->IMAGE_GRAPHICS)
        &amp;&amp; Features_isFeature(features, (Feature*) graphics->IMAGE_TO_ARRAY_GRAPHICS)
        &amp;&amp; <xsl:choose><xsl:when test="$touch">Features_isDefault(features, (Feature*) gl->OPENGL)
        &amp;&amp; (Features_isFeature(features, (Feature*) gl->OPENGL_2D_AND_3D)
            || Features_isFeature(features, (Feature*) gl->OPENGL_3D))</xsl:when><xsl:otherwise>!Features_isDefault(features, (Feature*) gl->OPENGL)</xsl:otherwise></xsl:choose>;
}
<xsl:if test="$selected[name='Background' and type='Sprite']">
static void setBackgroundScale(LazyImageRotationAnimationFactory* self, ScaleProperties* original) {
    ScaleProperties* scale = ScaleProperties_new();
    scale->shouldScale = original->shouldScale;
    scale->scaleX = original->scaleX * 116 / 100;
    scale->scaleY = original->scaleY * 116 / 100;
    scale->scaleWidth = original->scaleWidth * 116 / 100;
    scale->scaleHeight = original->scaleHeight * 116 / 100;
    LazyImageRotationAnimationFactory_setInitialScale(self, scale);
}

static LazyImageRotationAnimationFactory* backgroundFactory(int32_t layout, int32_t id, BaseImageAnimationFactory* animation) {
    const char* name = FACTORY_NAME "_Background";
    LazyImageRotationAnimationFactory_register();
    java_register_class(name, "LazyImageRotationAnimationFactory");
    java_register_method(name, "setInitialScale", (void*) setBackgroundScale);
    java_register_method(name, "setInitialScale@2", (void*) setBackgroundScale);
    java_register_method(name, "setInitialScale(ScaleProperties|)", (void*) setBackgroundScale);
    LazyImageRotationAnimationFactory* self = java_object_alloc(sizeof(*self), name);
    LazyImageRotationAnimationFactory_init(self, layout, id, animation);
    return self;
}
</xsl:if>
void FACTORY(initMethod2)(Factory* self, int32_t level) {
    FACTORY(initMethod3)(self, ImageCacheFactory_getInstance(), level);
}

void FACTORY(initMethod3)(Factory* self, ImageCache* cache, int32_t level) {
    BaseResourceAnimationInterfaceFactoryInterfaceFactory* base = &amp;self->base;
    if (BASE(isInitialized)(base)) return;
<xsl:if test="$selected">
    <xsl:value-of select="$keys"/>* keys = <xsl:value-of select="$keys"/>_getInstance();
    PointFactory* points = PointFactory_getInstance();
</xsl:if>
    <xsl:for-each select="$selected">
        <xsl:variable name="key" select="translate(name, $c-lower, $c-upper)"/>
    {
<xsl:choose><xsl:when test="type='TextObject::Text'">        int32_t size = <xsl:value-of select="characterSize"/> * 3 / 2;
        AnimationInterfaceFactoryInterface** animations = java_array_new(sizeof(void*), 1);
        animations[0] = (void*) CustomTextAnimationFactory_new("<xsl:call-template name="c-string"><xsl:with-param name="text" select="string"/></xsl:call-template>", size, AnimationBehaviorFactory_getInstance());
        Rectangle* bounds = Rectangle_new(PointFactory_createXY(points, 0, 0), size * 11, size);
</xsl:when><xsl:otherwise>
        <xsl:call-template name="sprite-c">
            <xsl:with-param name="key" select="$key"/>
            <xsl:with-param name="layout" select="count(../preceding-sibling::layouts) + 1 - number($global)"/>
            <xsl:with-param name="touch" select="$touch"/>
        </xsl:call-template>
</xsl:otherwise></xsl:choose>        BASE(add)(base, keys-><xsl:value-of select="$key"/>_ANIMATION_NAME,
                  (void*) AnimationInterfaceFactoryInterfaceComposite_new(animations));
        BASE(add)(base, keys-><xsl:value-of select="$key"/>_PROCEDURAL_ANIMATION_NAME,
                  (void*) BaseAnimationInterfaceFactoryInterfaceComposite_new(java_array_new(sizeof(void*), 0)));
        BASE(addRectangle)(base, keys-><xsl:value-of select="$key"/>_RECTANGLE_NAME, bounds);
<xsl:if test="type='Sprite' and not($touch) and animations[not(string(name)) or ../name='Player']">
    <xsl:call-template name="mask-c"><xsl:with-param name="key" select="$key"/></xsl:call-template>
</xsl:if>    }
</xsl:for-each>
<xsl:if test="not($touch or $global)">    <xsl:value-of select="$buttons"/>_initMethod2(
        <xsl:value-of select="$buttons"/>_new(BASE(getHashtable)(base),
            BASE(getRectangleHashtable)(base), BASE(getRectangleArrayOfArraysHashtable)(base)), -1);
</xsl:if>    BASE(initMethod)(base, level);
}
    </xsl:template>

    <xsl:template name="sprite-c">
        <xsl:param name="key"/>
        <xsl:param name="layout"/>
        <xsl:param name="touch"/>
        <xsl:variable name="name" select="name"/>
        <xsl:variable name="id" select="count(preceding-sibling::objects)"/>
        <xsl:variable name="instance" select="../instances[name=$name][1]"/>
        <xsl:variable name="origin" select="animations[1]/directions[1]/sprites[1]/originPoint"/>
        <xsl:variable name="sheet" select="animations/directions/sprites[2] or /game/properties/custom[name=$name and rotation]"/>
        Image** images = (Image**) ABHashtable_get((void*) ImageCache_getHashtableP((void*) cache), keys-><xsl:value-of select="$key"/>_IMAGE_ARRAY_NAME);
        if (!images) java_throw(java_exception_new("Exception", "<xsl:value-of select="$key"/> image array is missing"));
        AnimationInterfaceFactoryInterface** animations = java_array_new(sizeof(void*), <xsl:value-of select="count(animations)"/>);
<xsl:for-each select="animations">
    <xsl:variable name="index" select="position()-1"/>
        {
            Image* image = images[<xsl:value-of select="$index"/>];
            int32_t width = ((int32_t (*)(Image*)) java_method_of(image, "getWidth"))(image);
            int32_t height = ((int32_t (*)(Image*)) java_method_of(image, "getHeight"))(image);
            AnimationBehaviorFactory* behavior = (void*) IndexedAnimationBehaviorFactory_new(
                <xsl:choose><xsl:when test="directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="directions[1]/timeBetweenFrames"><xsl:value-of select="round(number(directions[1]/timeBetweenFrames)*1000)"/></xsl:when><xsl:otherwise>1000</xsl:otherwise></xsl:choose>);
            BaseImageAnimationFactory* sprite = (void*) <xsl:choose>
                <xsl:when test="$touch">OneRowSpriteIndexedAnimationFactory_createFactory(image, behavior)</xsl:when>
                <xsl:when test="$sheet">OneRowSpriteIndexedAnimationFactory_new(image, PrimitiveIntUtil_getArrayInstance(),
                width / <xsl:value-of select="count(directions[1]/sprites)"/>, height, 0, 0, behavior)</xsl:when>
                <xsl:otherwise>AllBinaryJ2SEImageRotationAnimationFactory_new(image, width, height, 1, behavior, true)</xsl:otherwise>
            </xsl:choose>;
            animations[<xsl:value-of select="$index"/>] = (void*) <xsl:choose>
                <xsl:when test="$name='Background'">backgroundFactory</xsl:when>
                <xsl:otherwise>LazyImageRotationAnimationFactory_new</xsl:otherwise>
            </xsl:choose>(<xsl:value-of select="$layout"/>, <xsl:value-of select="$id"/>, sprite);
        }
</xsl:for-each>        Rectangle* bounds = Rectangle_new(PointFactory_createXY(points, <xsl:choose>
            <xsl:when test="$origin/x and number($origin/x)!=0"><xsl:value-of select="$origin/x"/> * 36 / 25 - <xsl:value-of select="$origin/x"/></xsl:when>
            <xsl:otherwise>0</xsl:otherwise>
        </xsl:choose>, <xsl:choose>
            <xsl:when test="$origin/y and number($origin/y)!=0"><xsl:value-of select="$origin/y"/> * 36 / 25 - <xsl:value-of select="$origin/y"/></xsl:when>
            <xsl:otherwise>0</xsl:otherwise>
        </xsl:choose>),
            <xsl:choose>
                <xsl:when test="$instance/width != 0 and $instance/height != 0"><xsl:value-of select="$instance/width"/>, <xsl:value-of select="$instance/height"/></xsl:when>
                <xsl:when test="$origin/x != 0"><xsl:value-of select="$origin/x"/>, <xsl:value-of select="$origin/y"/></xsl:when>
                <xsl:when test="not($instance) and $touch">0, 0</xsl:when>
                <xsl:otherwise>((int32_t (*)(Image*)) java_method_of(images[0], "<xsl:choose><xsl:when test="$instance">getWidth</xsl:when><xsl:otherwise>getHeight</xsl:otherwise></xsl:choose>"))(images[0]),
            ((int32_t (*)(Image*)) java_method_of(images[0], "getHeight"))(images[0])</xsl:otherwise>
            </xsl:choose>);
    </xsl:template>

    <xsl:template name="mask-c">
        <xsl:param name="key"/>
        <xsl:variable name="name" select="name"/>
        <xsl:variable name="sheet" select="animations/directions/sprites[2] or /game/properties/custom[name=$name and rotation]"/>
        <xsl:variable name="mask" select="animations[1]/directions[1]/sprites[1][hasCustomCollisionMask='true']/customCollisionMask[1]"/>
<xsl:choose>
    <xsl:when test="$mask">        float factor = <xsl:if test="name='Player'">0.125f * </xsl:if>self->scale;
        Rectangle* mask = Rectangle_new(PointFactory_createXY(points,
            (int32_t)(<xsl:value-of select="$mask/array[1]/x"/> * factor), (int32_t)(<xsl:value-of select="$mask/array[1]/y"/> * factor)),
            (int32_t)((<xsl:value-of select="$mask/array[3]/x"/> - <xsl:value-of select="$mask/array[1]/x"/>) * factor),
            (int32_t)((<xsl:value-of select="$mask/array[4]/y"/> - <xsl:value-of select="$mask/array[1]/y"/>) * factor));
</xsl:when>
    <xsl:otherwise>        int32_t w = Rectangle_getWidth(bounds), h = Rectangle_getHeight(bounds);
        Rectangle* mask = Rectangle_new(PointFactory_createXY(points,
            (int32_t)((w * 1.44f - w) * 1.5f), (int32_t)((h * 1.44f - h) * 1.5f)), w * 3, h * 3);
</xsl:otherwise>
</xsl:choose>        Rectangle*** masks = java_array_new(sizeof(void*), <xsl:value-of select="count(animations)"/>);
<xsl:for-each select="animations">
    <xsl:variable name="frames"><xsl:choose><xsl:when test="$sheet"><xsl:value-of select="count(directions[1]/sprites)"/></xsl:when><xsl:otherwise>360</xsl:otherwise></xsl:choose></xsl:variable>
        masks[<xsl:value-of select="position()-1"/>] = java_array_new(sizeof(void*), <xsl:value-of select="$frames"/>);
        for (int i = 0; i &lt; <xsl:value-of select="$frames"/>; i++) masks[<xsl:value-of select="position()-1"/>][i] = mask;
</xsl:for-each>        BASE(addRectangleArrayOfArrays)(base, keys-><xsl:value-of select="$key"/>_ANIMATION_NAME, masks);
    </xsl:template>
</xsl:stylesheet>
