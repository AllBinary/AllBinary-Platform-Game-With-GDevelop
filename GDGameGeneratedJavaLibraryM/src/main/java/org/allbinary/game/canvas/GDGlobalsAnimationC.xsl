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
        <xsl:text>#pragma once
#include "allbinary_java.h"
#include "org/allbinary/game/canvas/GDSpecialAnimation.h"
typedef struct Graphics Graphics;
typedef struct GDGlobalsSpecialAnimation GDGlobalsSpecialAnimation;
struct GDGlobalsSpecialAnimation {
    GDSpecialAnimation base;
    struct NullUtil* nullUtil;
    struct ArrayUtil* arrayUtil;
    struct PointFactory* pointFactory;
    struct GDUtil* gdUtil;
    struct GDGameGlobals* gameGlobals;
    struct GDExtensionGDNodes* gdExtensionGDNodes;
};
</xsl:text>
        <xsl:call-template name="c-prototypes">
            <xsl:with-param name="class" select="'GDGlobalsSpecialAnimation'" />
            <xsl:with-param name="eager" select="true()" />
        </xsl:call-template>
        <xsl:text>void GDGlobalsSpecialAnimation_process(GDGlobalsSpecialAnimation* this, int64_t timeDelta);
void GDGlobalsSpecialAnimation_paint(GDGlobalsSpecialAnimation* this, Graphics* graphics, int32_t x, int32_t y);
//@@ABSOURCE@@
#include "org/allbinary/game/canvas/GDGlobalsSpecialAnimation.h"
</xsl:text>
        <xsl:call-template name="c-animation-includes" />
        <xsl:call-template name="c-construct">
            <xsl:with-param name="class" select="'GDGlobalsSpecialAnimation'" />
            <xsl:with-param name="base" select="'GDSpecialAnimation'" />
            <xsl:with-param name="eager" select="true()" />
            <xsl:with-param name="methods">
        <xsl:text>    java_register_method("GDGlobalsSpecialAnimation", "process(long|)", (void*) GDGlobalsSpecialAnimation_process);
    java_register_method("GDGlobalsSpecialAnimation", "process@2", (void*) GDGlobalsSpecialAnimation_process);
    java_register_method("GDGlobalsSpecialAnimation", "paint", (void*) GDGlobalsSpecialAnimation_paint);
    java_register_method("GDGlobalsSpecialAnimation", "paint(Graphics|int|int|)", (void*) GDGlobalsSpecialAnimation_paint);
</xsl:text>
            </xsl:with-param>
        </xsl:call-template>
        <xsl:text>    GDSpecialAnimation_init(&amp;this->base);
    this->nullUtil = NullUtil_getInstance();
    this->arrayUtil = ArrayUtil_getInstance();
    this->pointFactory = PointFactory_getInstance();
    this->gdUtil = GDUtil_getInstance();
    this->gameGlobals = GDGameGlobals_getInstance();
    this->gdExtensionGDNodes = GDExtensionGDNodes_getInstance();
}

void GDGlobalsSpecialAnimation_process(GDGlobalsSpecialAnimation* this, int64_t timeDelta) {
</xsl:text>
        <xsl:call-template name="c-animation-process"><xsl:with-param name="state" select="'gameGlobals'" /></xsl:call-template>
        <xsl:text>}

void GDGlobalsSpecialAnimation_paint(GDGlobalsSpecialAnimation* this, Graphics* graphics, int32_t x, int32_t y) {
</xsl:text>
        <xsl:call-template name="c-animation-color" />
        <xsl:text>}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
