<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="scene" select="/game/layouts[position()=number($GD_CURRENT_INDEX)+1]"/>
<xsl:template match="/game">
<xsl:text>/*
 *instancesAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.animation.image

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory" for BaseResourceAnimationInterfaceFactoryInterfaceFactory

class GDGameGlobalGameResourcesImageBasedAnima76aceFactory is BaseResourceAnimationInterfaceFactoryInterfaceFactory {
  javaClassName { "org.allbinary.animation.image.GDGameGlobalGameResourcesImageBasedAnima76aceFactory" }

  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }
  specialAnimationResources { _specialAnimationResources }
  specialAnimationResources=(value) { _specialAnimationResources = value }
  scale { _scale }
  scale=(value) { _scale = value }
  NaN { _NaN }
  NaN=(value) { _NaN = value }
  angleIncrement { _angleIncrement }
  angleIncrement=(value) { _angleIncrement = value }
  sequenceArray { _sequenceArray }
  sequenceArray=(value) { _sequenceArray = value }

  initZeroes_GDGameGlobalGameResourcesImageBasedAnima76aceFactory() {
    _pointFactory = null
    _specialAnimationResources = null
    _scale = 0.0
    _NaN = 0
    _angleIncrement = 0
    _sequenceArray = null
  }
  initFields_GDGameGlobalGameResourcesImageBasedAnima76aceFactory() {
        _pointFactory = PointFactory.getInstance()
        _specialAnimationResources = GDGlobalSpecialAnimationResources.getInstance()
        _scale = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        _NaN = 0
        _angleIncrement = 1
        _sequenceArray = [-1]
  }
    
    construct new() {
    initZeroes_GDGameGlobalGameResourcesImageBasedAnima76aceFactory()
        super("Game Image Animations", StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable())
        initFields_GDGameGlobalGameResourcesImageBasedAnima76aceFactory()
    }
    

    init(level) {
        this.init(ImageCacheFactory.getInstance(), level)
    }
    

    init(imageCache, level) {
        if (this.isInitialized()) {
            return
        }
        var jerror0 = Fiber.new {
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
        super.init(level)
    }
    

    isLoadingLevel(level) {
        if ((level == ResourceLoadingLevelFactory.getInstance().LOAD_GAME.getLevel())) {
            return true
        } else {
            return super.isLoadingLevel(level)
        }
    }
    

    isFeature() {
        var features = Features.getInstance()
        if (((features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) &amp;&amp; features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS)) &amp;&amp; !features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL))) {
            return true
        } else {
            return false
        }
    }
    

    addRectangles() {
    }
}

import "../../../../org/allbinary/game/canvas/GDGlobalSpecialAnimationResources" for GDGlobalSpecialAnimationResources
import "../../../../org/allbinary/game/resource/ResourceLoadingLevelFactory" for ResourceLoadingLevelFactory
import "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" for OpenGLFeatureFactory
import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory" for GraphicsFeatureFactory
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/image/ImageCacheFactory" for ImageCacheFactory
import "../../../../org/allbinary/logic/StdUtil" for StdUtil
import "../../../../org/allbinary/game/layout/GDConfig" for GDConfig</xsl:text>
</xsl:template>
</xsl:stylesheet>
