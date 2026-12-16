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
<xsl:template name="image-resources">
        <xsl:param name="layout" select="'Global'" />
        <xsl:param name="touch" select="false()" />
        <xsl:variable name="kind"><xsl:if test="$touch">Touch</xsl:if></xsl:variable>
        <xsl:variable name="class" select="concat('GD', $layout, 'SpecialAnimation', $kind, 'ImageResources')" />
        <xsl:variable name="resources" select="concat('GD', $layout, 'SpecialAnimationResources')" />
        <xsl:variable name="selected" select="objects[contains(name, 'btn_') = $touch]" />
        <xsl:variable name="sprites" select="$selected[type = 'Sprite']" />
        <xsl:variable name="groups" select="objectsGroups[not($touch)]" />
        <xsl:text>#pragma once
#include "allbinary_java.h"
#include "org/allbinary/animation/special/SpecialAnimation.h"
typedef struct Image Image;
typedef struct Rectangle Rectangle;
typedef struct ImageCache ImageCache;
typedef struct ImageCopyUtil ImageCopyUtil;
typedef struct ImageScaleUtil ImageScaleUtil;
typedef struct GDResources GDResources;
typedef struct PlatformAssetManager PlatformAssetManager;
typedef struct BasicArrayList BasicArrayList;
typedef struct </xsl:text><xsl:value-of select="$resources" /><xsl:text> </xsl:text><xsl:value-of select="$resources" /><xsl:text>;
typedef struct </xsl:text><xsl:value-of select="$class" /><xsl:text> </xsl:text><xsl:value-of select="$class" /><xsl:text>;
struct </xsl:text><xsl:value-of select="$class" /><xsl:text> {
    SpecialAnimation base;
    ImageCopyUtil* imageCopyUtil;
    ImageScaleUtil* imageScaleUtil;
    ImageCache* imageCache;
    GDResources* gdResources;
</xsl:text>
        <xsl:if test="not($touch)">
        <xsl:text>    PlatformAssetManager* platformAssetManager;
</xsl:text>
        </xsl:if>
        <xsl:text>    </xsl:text><xsl:value-of select="$resources" /><xsl:text>* animationInterfaceFactoryInterfaceFactory;
</xsl:text>
        <xsl:for-each select="$groups">
        <xsl:text>    BasicArrayList* </xsl:text><xsl:value-of select="name" /><xsl:text>ImageArrayList;
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="$selected">
        <xsl:text>    Rectangle* </xsl:text><xsl:value-of select="name" /><xsl:text>Rectangle;
</xsl:text>
            <xsl:if test="type = 'Sprite'">
        <xsl:text>    Image** </xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray;
    const char** </xsl:text><xsl:value-of select="name" /><xsl:text>ResourceArray;
</xsl:text>
            </xsl:if>
        </xsl:for-each>
        <xsl:text>};
</xsl:text>
        <xsl:call-template name="c-prototypes"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        <xsl:for-each select="$groups[objects]">
        <xsl:text>int32_t </xsl:text><xsl:value-of select="$class" /><xsl:text>_get</xsl:text><xsl:value-of select="name" /><xsl:text>Width(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this, int32_t index);
int32_t </xsl:text><xsl:value-of select="$class" /><xsl:text>_get</xsl:text><xsl:value-of select="name" /><xsl:text>Height(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this, int32_t index);
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="$sprites">
        <xsl:text>int32_t </xsl:text><xsl:value-of select="$class" /><xsl:text>_</xsl:text><xsl:value-of select="name" /><xsl:text>Width(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this, int32_t index);
int32_t </xsl:text><xsl:value-of select="$class" /><xsl:text>_</xsl:text><xsl:value-of select="name" /><xsl:text>Height(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this, int32_t index);
</xsl:text>
        </xsl:for-each>
        <xsl:text>void </xsl:text><xsl:value-of select="$class" /><xsl:text>_validateSprites(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this, const char* name, const char** resourceArray, Image** imageArray);
//@@ABSOURCE@@
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$class" /><xsl:text>.h"
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$resources" /><xsl:text>.h"
#include "javax/microedition/lcdui/Image.h"
#include "org/allbinary/animation/AnimationBehavior.h"
#include "org/allbinary/game/gd/resource/GDResources.h"
#include "org/allbinary/graphics/PointFactory.h"
#include "org/allbinary/graphics/Rectangle.h"
#include "org/allbinary/image/ImageCache.h"
#include "org/allbinary/image/ImageCacheFactory.h"
#include "org/allbinary/logic/system/PlatformAssetManager.h"
#include "org/allbinary/media/image/ImageCopyUtil.h"
#include "org/allbinary/media/image/ImageScaleUtil.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/allbinary/util/ABHashtable.h"

// SWT stores dimensions on the concrete image.
static int32_t imageWidth(Image* image) {
    return ((int32_t (*)(Image*)) java_method_of(image, "getWidth"))(image);
}

static int32_t imageHeight(Image* image) {
    return ((int32_t (*)(Image*)) java_method_of(image, "getHeight"))(image);
}

</xsl:text>
        <xsl:for-each select="$groups[objects]">
        <xsl:text>int32_t </xsl:text><xsl:value-of select="$class" /><xsl:text>_get</xsl:text><xsl:value-of select="name" /><xsl:text>Width(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this, int32_t index) {
</xsl:text>
            <xsl:choose>
                <xsl:when test="objects[1]/name = $sprites/name">
        <xsl:text>    Image** array = BasicArrayList_get(this-></xsl:text><xsl:value-of select="name" /><xsl:text>ImageArrayList, index);
    return imageWidth(array[0]);
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>    return 0;
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        <xsl:text>}
int32_t </xsl:text><xsl:value-of select="$class" /><xsl:text>_get</xsl:text><xsl:value-of select="name" /><xsl:text>Height(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this, int32_t index) {
</xsl:text>
            <xsl:choose>
                <xsl:when test="objects[1]/name = $sprites/name">
        <xsl:text>    Image** array = BasicArrayList_get(this-></xsl:text><xsl:value-of select="name" /><xsl:text>ImageArrayList, index);
    return imageHeight(array[0]);
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>    return 0;
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        <xsl:text>}

</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="$sprites">
        <xsl:text>int32_t </xsl:text><xsl:value-of select="$class" /><xsl:text>_</xsl:text><xsl:value-of select="name" /><xsl:text>Width(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this, int32_t index) {
    return imageWidth(this-></xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray[index]);
}

int32_t </xsl:text><xsl:value-of select="$class" /><xsl:text>_</xsl:text><xsl:value-of select="name" /><xsl:text>Height(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this, int32_t index) {
    return imageHeight(this-></xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray[index]);
}

</xsl:text>
        </xsl:for-each>
        <xsl:text>void </xsl:text><xsl:value-of select="$class" /><xsl:text>_validateSprites(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this, const char* name, const char** resourceArray, Image** imageArray) {
    for (int i = 0; i &lt; java_array_length(imageArray); ++i) {
        int width = imageWidth(imageArray[i]);
        int height = imageHeight(imageArray[i]);
        if (height &lt;= 0 || (width > height &amp;&amp; width % height != 0))
            fprintf(stderr, "Invalid sprite dimensions for %s[%d]: %d x %d\n", name, i, width, height);
    }
}

</xsl:text>
        <xsl:call-template name="c-construct">
            <xsl:with-param name="class" select="$class" />
            <xsl:with-param name="base" select="'SpecialAnimation'" />
            <xsl:with-param name="methods">
        <xsl:text>    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "validateSprites", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_validateSprites);
</xsl:text>
                <xsl:for-each select="$groups[objects]">
        <xsl:text>    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "get</xsl:text><xsl:value-of select="name" /><xsl:text>Width", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_get</xsl:text><xsl:value-of select="name" /><xsl:text>Width);
    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "get</xsl:text><xsl:value-of select="name" /><xsl:text>Height", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_get</xsl:text><xsl:value-of select="name" /><xsl:text>Height);
</xsl:text>
                </xsl:for-each>
                <xsl:for-each select="$sprites">
        <xsl:text>    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "</xsl:text><xsl:value-of select="name" /><xsl:text>Width", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_</xsl:text><xsl:value-of select="name" /><xsl:text>Width);
    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "</xsl:text><xsl:value-of select="name" /><xsl:text>Height", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_</xsl:text><xsl:value-of select="name" /><xsl:text>Height);
</xsl:text>
                </xsl:for-each>
            </xsl:with-param>
        </xsl:call-template>
        <xsl:text>    SpecialAnimation_init(&amp;this->base, AnimationBehavior_getInstance());
    this->imageCopyUtil = ImageCopyUtil_getInstance();
    this->imageScaleUtil = ImageScaleUtil_getInstance();
    this->imageCache = ImageCacheFactory_getInstance();
    this->gdResources = GDResources_getInstance();
</xsl:text>
        <xsl:if test="not($touch)">
        <xsl:text>    this->platformAssetManager = PlatformAssetManager_getInstance();
</xsl:text>
        </xsl:if>
        <xsl:text>    this->animationInterfaceFactoryInterfaceFactory = </xsl:text><xsl:value-of select="$resources" /><xsl:text>_getInstance();
</xsl:text>
        <xsl:if test="$selected">
        <xsl:text>    PointFactory* points = PointFactory_getInstance();
</xsl:text>
        </xsl:if>
        <xsl:if test="$sprites">
        <xsl:text>    ABHashtable* table = ImageCache_getHashtableP(&amp;this->imageCache->base);
</xsl:text>
        </xsl:if>
        <xsl:for-each select="$selected">
            <xsl:variable name="object" select="name" />
            <xsl:choose>
                <xsl:when test="type = 'Sprite'">
                    <xsl:variable name="size" select="count(animations) + number(not(animations))" />
        <xsl:text>    this-></xsl:text><xsl:value-of select="name" /><xsl:text>ResourceArray = java_array_new(sizeof(const char*), </xsl:text><xsl:value-of select="$size" /><xsl:text>);
    this-></xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray = java_array_new(sizeof(Image*), </xsl:text><xsl:value-of select="$size" /><xsl:text>);
</xsl:text>
                    <xsl:for-each select="animations">
                        <xsl:variable name="stem" select="substring-before(concat(directions[1]/sprites[1]/image, '.'), '.')" />
                        <xsl:variable name="key">
                            <xsl:choose>
                                <xsl:when test="substring($stem, string-length($stem) - 1) = '_0'"><xsl:value-of select="substring($stem, 1, string-length($stem) - 1)" />1</xsl:when>
                                <xsl:when test="not(string($stem))">BLANK</xsl:when>
                                <xsl:otherwise><xsl:value-of select="$stem" /></xsl:otherwise>
                            </xsl:choose>
                        </xsl:variable>
        <xsl:text>    this-></xsl:text><xsl:value-of select="$object" /><xsl:text>ResourceArray[</xsl:text><xsl:value-of select="position()-1" /><xsl:text>] = this->gdResources-></xsl:text><xsl:value-of select="translate($key, $c-lower, $c-upper)" /><xsl:text>;
</xsl:text>
                    </xsl:for-each>
                    <xsl:if test="not(animations)">
        <xsl:text>    this-></xsl:text><xsl:value-of select="name" /><xsl:text>ResourceArray[0] = this->gdResources->BLANK;
</xsl:text>
                    </xsl:if>
        <xsl:text>    for (int i = 0; i &lt; </xsl:text><xsl:value-of select="$size" /><xsl:text>; ++i)
        this-></xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray[i] = ImageCache_getWithKey(this->imageCache, (void*) this-></xsl:text><xsl:value-of select="name" /><xsl:text>ResourceArray[i]);
    ABHashtable_put(table, (void*) this->animationInterfaceFactoryInterfaceFactory-></xsl:text><xsl:value-of select="translate(name, $c-lower, $c-upper)" /><xsl:text>_IMAGE_ARRAY_NAME, this-></xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray);
    this-></xsl:text><xsl:value-of select="name" /><xsl:text>Rectangle = Rectangle_new(points->ZERO_ZERO, </xsl:text><xsl:value-of select="$class" /><xsl:text>_</xsl:text><xsl:value-of select="name" /><xsl:text>Width(this, 0), </xsl:text><xsl:value-of select="$class" /><xsl:text>_</xsl:text><xsl:value-of select="name" /><xsl:text>Height(this, 0));
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>    this-></xsl:text><xsl:value-of select="name" /><xsl:text>Rectangle = Rectangle_new(points->ZERO_ZERO, 0, 0);
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>
        <xsl:for-each select="$groups">
            <xsl:variable name="group" select="name" />
        <xsl:text>    this-></xsl:text><xsl:value-of select="$group" /><xsl:text>ImageArrayList = (BasicArrayList*) BasicArrayListD_new();
</xsl:text>
            <xsl:for-each select="objects[name = $sprites/name]">
        <xsl:text>    BasicArrayList_add(this-></xsl:text><xsl:value-of select="$group" /><xsl:text>ImageArrayList, this-></xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray);
</xsl:text>
            </xsl:for-each>
        </xsl:for-each>
        <xsl:text>}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
