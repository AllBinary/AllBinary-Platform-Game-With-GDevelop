<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="scene" select="/game/layouts[position()=number($GD_CURRENT_INDEX)+1]"/>
<xsl:template match="/game">
<xsl:if test="number($GD_CURRENT_INDEX)=0">
<xsl:variable name="o1" select="$scene/objects[1]/name"/>
<xsl:variable name="o2" select="$scene/objects[2]/name"/>
<xsl:variable name="o3" select="$scene/objects[3]/name"/>
<xsl:variable name="o4" select="$scene/objects[4]/name"/>
<xsl:variable name="o5" select="$scene/objects[5]/name"/>
<xsl:variable name="o6" select="$scene/objects[6]/name"/>
<xsl:variable name="o7" select="$scene/objects[7]/name"/>
<xsl:variable name="o8" select="$scene/objects[8]/name"/>
<xsl:variable name="o9" select="$scene/objects[9]/name"/>
<xsl:variable name="o10" select="$scene/objects[10]/name"/>
<xsl:variable name="o11" select="$scene/objects[11]/name"/>
<xsl:variable name="o12" select="$scene/objects[12]/name"/>
<xsl:variable name="o13" select="$scene/objects[13]/name"/>
<xsl:variable name="o14" select="$scene/objects[14]/name"/>
<xsl:variable name="o15" select="$scene/objects[15]/name"/>
<xsl:variable name="o16" select="$scene/objects[16]/name"/>
<xsl:text>/*
 *instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
 */
// Generated Code Do Not Modify
// package org.allbinary.animation.image

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory" for BaseResourceAnimationInterfaceFactoryInterfaceFactory

class GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnima76aceFactory is BaseResourceAnimationInterfaceFactoryInterfaceFactory {
  javaClassName { "org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnima76aceFactory" }

  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }
  specialAnimationResources { _specialAnimationResources }
  specialAnimationResources=(value) { _specialAnimationResources = value }
  scale { _scale }
  scale=(value) { _scale = value }
  halfScale { _halfScale }
  halfScale=(value) { _halfScale = value }
  scaleTouchButtons { _scaleTouchButtons }
  scaleTouchButtons=(value) { _scaleTouchButtons = value }
  animationScale { _animationScale }
  animationScale=(value) { _animationScale = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnima76aceFactory() {
    _pointFactory = null
    _specialAnimationResources = null
    _scale = 0.0
    _halfScale = 0.0
    _scaleTouchButtons = 0.0
    _animationScale = 0
  }
  initFields_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnima76aceFactory() {
        _pointFactory = PointFactory.getInstance()
        _specialAnimationResources = GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources.getInstance()
        _scale = GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil.getInstance().scale
        _halfScale = ((_scale) / 2)
        _scaleTouchButtons = 1
        _animationScale = 1
  }
    
    construct new(hashtable, rectangleHashtable, rectangleArrayHashtable) {
    initZeroes_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnima76aceFactory()
        super("Game Image Animations", hashtable, rectangleHashtable, rectangleArrayHashtable)
        initFields_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnima76aceFactory()
    }
    

    init(level) {
        this.init(ImageCacheFactory.getInstance(), level)
    }
    

    init(imageCache, level) {
        if (this.isInitialized()) {
            return
        }
        var jerror0 = Fiber.new {
            var NaN = 0
            var angleIncrement = 1
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
        super.init(level)
    }
    

    isLoadingLevel(level) {
        if ((level == 1)) {
            return true
        }
        return false
    }
    

    isFeature() {
        var features = Features.getInstance()
        var graphicsFeatureFactory = GraphicsFeatureFactory.getInstance()
        var openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if ((((features.isFeature(graphicsFeatureFactory.IMAGE_GRAPHICS) &amp;&amp; features.isFeature(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS)) &amp;&amp; features.isDefault(openGLFeatureFactory.OPENGL)) &amp;&amp; ((features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D))))) {
            return true
        } else {
            return false
        }
    }
    

    addRectangles() {
    }
}

import "../../../../org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil" for GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil
import "../../../../org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources" for GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources
import "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" for OpenGLFeatureFactory
import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory" for GraphicsFeatureFactory
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/image/ImageCacheFactory" for ImageCacheFactory</xsl:text>
</xsl:if>
<xsl:if test="number($GD_CURRENT_INDEX)=1">
<xsl:variable name="o1" select="$scene/objects[1]/name"/>
<xsl:variable name="o2" select="$scene/objects[2]/name"/>
<xsl:variable name="o3" select="$scene/objects[3]/name"/>
<xsl:variable name="o4" select="$scene/objects[4]/name"/>
<xsl:variable name="o5" select="$scene/objects[5]/name"/>
<xsl:text>/*
 *instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
 */
// Generated Code Do Not Modify
// package org.allbinary.animation.image

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory" for BaseResourceAnimationInterfaceFactoryInterfaceFactory

class GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnima76aceFactory is BaseResourceAnimationInterfaceFactoryInterfaceFactory {
  javaClassName { "org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnima76aceFactory" }

  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }
  specialAnimationResources { _specialAnimationResources }
  specialAnimationResources=(value) { _specialAnimationResources = value }
  scale { _scale }
  scale=(value) { _scale = value }
  halfScale { _halfScale }
  halfScale=(value) { _halfScale = value }
  scaleTouchButtons { _scaleTouchButtons }
  scaleTouchButtons=(value) { _scaleTouchButtons = value }
  animationScale { _animationScale }
  animationScale=(value) { _animationScale = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnima76aceFactory() {
    _pointFactory = null
    _specialAnimationResources = null
    _scale = 0.0
    _halfScale = 0.0
    _scaleTouchButtons = 0.0
    _animationScale = 0
  }
  initFields_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnima76aceFactory() {
        _pointFactory = PointFactory.getInstance()
        _specialAnimationResources = GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources.getInstance()
        _scale = GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil.getInstance().scale
        _halfScale = ((_scale) / 2)
        _scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        _animationScale = 1
  }
    
    construct new(hashtable, rectangleHashtable, rectangleArrayHashtable) {
    initZeroes_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnima76aceFactory()
        super("Game Image Animations", hashtable, rectangleHashtable, rectangleArrayHashtable)
        initFields_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnima76aceFactory()
    }
    

    init(level) {
        this.init(ImageCacheFactory.getInstance(), level)
    }
    

    init(imageCache, level) {
        if (this.isInitialized()) {
            return
        }
        var jerror0 = Fiber.new {
            var NaN = 0
            var angleIncrement = 1
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
        super.init(level)
    }
    

    isLoadingLevel(level) {
        if ((level == 1)) {
            return true
        }
        return false
    }
    

    isFeature() {
        var features = Features.getInstance()
        var graphicsFeatureFactory = GraphicsFeatureFactory.getInstance()
        var openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if ((((features.isFeature(graphicsFeatureFactory.IMAGE_GRAPHICS) &amp;&amp; features.isFeature(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS)) &amp;&amp; features.isDefault(openGLFeatureFactory.OPENGL)) &amp;&amp; ((features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D))))) {
            return true
        } else {
            return false
        }
    }
    

    addRectangles() {
    }
}

import "../../../../org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil" for GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil
import "../../../../org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources" for GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources
import "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" for OpenGLFeatureFactory
import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory" for GraphicsFeatureFactory
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/image/ImageCacheFactory" for ImageCacheFactory
import "../../../../org/allbinary/game/layout/GDConfig" for GDConfig</xsl:text>
</xsl:if>
</xsl:template>
</xsl:stylesheet>
